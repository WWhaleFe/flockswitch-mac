// AppKit bridges for folder selection, the Trash and combined image/file clipboard items.

#import <AppKit/AppKit.h>
#include <stdbool.h>
#include <stdlib.h>
#include <string.h>

/// Moves the file at `path` (UTF-8) to the Trash of its volume. False when that cannot
/// be done, for example on a volume without a Trash.
bool fs_move_to_trash(const char *path) {
    @autoreleasepool {
        NSString *p = path ? [NSString stringWithUTF8String:path] : nil;
        if (!p) return false;
        NSError *error = nil;
        BOOL ok = [NSFileManager.defaultManager trashItemAtURL:[NSURL fileURLWithPath:p] resultingItemURL:nil error:&error];
        if (!ok) NSLog(@"flockswitch: cannot move %@ to the Trash: %@", p, error);
        return ok;
    }
}

// A single item offers the image to image editors and its file URL to Finder.
// Keeping both representations on one item avoids pasting duplicate attachments.
static NSPasteboardItem *fs_received_image_item(const unsigned char *png, size_t length, const char *path) {
    NSString *name = path ? [NSString stringWithUTF8String:path] : nil;
    NSData *data = [NSData dataWithBytes:png length:length];
    NSImage *image = [[NSImage alloc] initWithData:data];
    if (!name || !image) return nil;
    NSPasteboardItem *item = [[NSPasteboardItem alloc] init];
    if (![item setData:data forType:NSPasteboardTypePNG]) return nil;
    NSData *tiff = image.TIFFRepresentation;
    if (!tiff || ![item setData:tiff forType:NSPasteboardTypeTIFF]) return nil;
    if (![item setString:[NSURL fileURLWithPath:name].absoluteString forType:NSPasteboardTypeFileURL]) return nil;
    return item;
}

bool fs_clipboard_image_and_file(const unsigned char *png, size_t length, const char *path) {
    @autoreleasepool {
        NSPasteboardItem *item = fs_received_image_item(png, length, path);
        if (!item) return false;
        NSPasteboard *board = NSPasteboard.generalPasteboard;
        [board clearContents];
        return [board writeObjects:@[item]];
    }
}

// AppKit panels must run on the main thread, including calls from other adapters.
char *fs_pick_folder(const char *start, const char *message, const char *prompt) {
    if (!NSThread.isMainThread) {
        __block char *result = NULL;
        dispatch_sync(dispatch_get_main_queue(), ^{
            result = fs_pick_folder(start, message, prompt);
        });
        return result;
    }
    @autoreleasepool {
        // A selector check instead of @available, which needs a runtime helper the CI linker does not have.
        if ([NSApp respondsToSelector:@selector(activate)]) {
            [NSApp performSelector:@selector(activate)];
        } else {
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wdeprecated-declarations"
            [NSApp activateIgnoringOtherApps:YES];
#pragma clang diagnostic pop
        }
        NSOpenPanel *panel = NSOpenPanel.openPanel;
        panel.canChooseDirectories = YES;
        panel.canChooseFiles = NO;
        panel.allowsMultipleSelection = NO;
        panel.canCreateDirectories = YES;
        panel.message = message ? [NSString stringWithUTF8String:message] : @"";
        panel.prompt = prompt ? [NSString stringWithUTF8String:prompt] : @"";
        NSString *path = start ? [NSFileManager.defaultManager stringWithFileSystemRepresentation:start length:strlen(start)] : nil;
        if (path && [NSFileManager.defaultManager fileExistsAtPath:path]) {
            panel.directoryURL = [NSURL fileURLWithPath:path];
        }
        if ([panel runModal] != NSModalResponseOK) return NULL;
        const char *selected = panel.URL.fileSystemRepresentation;
        return selected ? strdup(selected) : NULL;
    }
}

void fs_free_string(char *s) {
    free(s);
}
