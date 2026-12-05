// AppKit bridges for the Trash and combined image/file clipboard items.

#import <AppKit/AppKit.h>
#include <stdbool.h>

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
