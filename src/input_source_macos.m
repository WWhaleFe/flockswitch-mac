// Korean/English switching for a Mac that is controlled: select the input source directly
// instead of replaying Caps Lock (macOS times Caps Lock itself and may keep a capital lock).
#import <Foundation/Foundation.h>
#import <Carbon/Carbon.h>
#import <dispatch/dispatch.h>

static BOOL source_is_korean(TISInputSourceRef source) {
    CFArrayRef languages = TISGetInputSourceProperty(source, kTISPropertyInputSourceLanguages);
    if (!languages) return NO;
    for (CFIndex i = 0; i < CFArrayGetCount(languages); i++) {
        CFStringRef language = CFArrayGetValueAtIndex(languages, i);
        if (CFStringHasPrefix(language, CFSTR("ko"))) return YES;
    }
    return NO;
}

// The first enabled Korean keyboard input source, or NULL (the caller releases it).
static TISInputSourceRef find_korean(void) {
    NSDictionary *filter = @{(__bridge NSString *)kTISPropertyInputSourceType: (__bridge NSString *)kTISTypeKeyboardInputMode};
    CFArrayRef modes = TISCreateInputSourceList((__bridge CFDictionaryRef)filter, false);
    NSDictionary *layouts = @{(__bridge NSString *)kTISPropertyInputSourceType: (__bridge NSString *)kTISTypeKeyboardLayout};
    CFArrayRef plain = TISCreateInputSourceList((__bridge CFDictionaryRef)layouts, false);
    TISInputSourceRef found = NULL;
    CFArrayRef lists[2] = {modes, plain};
    for (int k = 0; k < 2 && !found; k++) {
        if (!lists[k]) continue;
        for (CFIndex i = 0; i < CFArrayGetCount(lists[k]); i++) {
            TISInputSourceRef source = (TISInputSourceRef)CFArrayGetValueAtIndex(lists[k], i);
            CFBooleanRef selectable = TISGetInputSourceProperty(source, kTISPropertyInputSourceIsSelectCapable);
            if (selectable && CFBooleanGetValue(selectable) && source_is_korean(source)) {
                found = (TISInputSourceRef)CFRetain(source);
                break;
            }
        }
    }
    if (modes) CFRelease(modes);
    if (plain) CFRelease(plain);
    return found;
}

static TISInputSourceRef previous_latin = NULL;

// The copied block keeps its result alive even if the caller times out.
static int on_main(int (^work)(void)) {
    if ([NSThread isMainThread]) return work();
    dispatch_semaphore_t done = dispatch_semaphore_create(0);
    __block int result = -1;
    dispatch_async(dispatch_get_main_queue(), ^{
        result = work();
        dispatch_semaphore_signal(done);
    });
    if (dispatch_semaphore_wait(done, dispatch_time(DISPATCH_TIME_NOW, 300 * NSEC_PER_MSEC))) return -1;
    return result;
}

static void set_mode(TISInputSourceRef current, BOOL korean) {
    if (source_is_korean(current) == korean) return;
    if (korean) {
        TISInputSourceRef target = find_korean();
        if (target) {
            if (previous_latin) CFRelease(previous_latin);
            previous_latin = (TISInputSourceRef)CFRetain(current);
            TISSelectInputSource(target);
            CFRelease(target);
        }
    } else {
        TISInputSourceRef target = previous_latin ? (TISInputSourceRef)CFRetain(previous_latin) : TISCopyCurrentASCIICapableKeyboardInputSource();
        if (target) {
            TISSelectInputSource(target);
            CFRelease(target);
        }
    }
}

int fs_input_source_is_korean(void) {
    return on_main(^int{
        TISInputSourceRef current = TISCopyCurrentKeyboardInputSource();
        if (!current) return -1;
        int result = source_is_korean(current) ? 1 : 0;
        CFRelease(current);
        return result;
    });
}

void fs_input_source_set(int korean) {
    on_main(^int{
        TISInputSourceRef current = TISCopyCurrentKeyboardInputSource();
        if (current) {
            set_mode(current, korean != 0);
            CFRelease(current);
        }
        return 0;
    });
}

// Gureum switches Korean/English with its own key (Shift+Space unless changed). That key goes
// through the input method in order with the keys typed after it; a source selected with TIS
// takes effect later, so keys typed right after it land in the old mode, and a quick second
// switch reads the old mode and goes the wrong way.
int fs_input_source_is_gureum(void) {
    return on_main(^int{
        TISInputSourceRef current = TISCopyCurrentKeyboardInputSource();
        if (!current) return -1;
        CFStringRef id = TISGetInputSourceProperty(current, kTISPropertyInputSourceID);
        int result = id && CFStringHasPrefix(id, CFSTR("org.youknowone.inputmethod.Gureum")) ? 1 : 0;
        CFRelease(current);
        return result;
    });
}

void fs_input_source_toggle(void) {
    on_main(^int{
        TISInputSourceRef current = TISCopyCurrentKeyboardInputSource();
        if (current) {
            set_mode(current, !source_is_korean(current));
            CFRelease(current);
        }
        return 0;
    });
}
