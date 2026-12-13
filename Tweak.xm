
#import <UIKit/UIKit.h>
#import <objc/runtime.h>

static BOOL hasChanged = NO;

static void ChangeMenuTitle(void) {
    if (hasChanged) return;

    UIWindow *window = nil;

    for (UIScene *scene in UIApplication.sharedApplication.connectedScenes) {
        if (![scene isKindOfClass:UIWindowScene.class]) continue;

        for (UIWindow *w in ((UIWindowScene *)scene).windows) {
            if (w.isKeyWindow) {
                window = w;
                break;
            }
        }
        if (window) break;
    }

    if (!window) return;

    NSMutableArray *views = [NSMutableArray arrayWithObject:window];

    while (views.count) {
        UIView *view = views.lastObject;
        [views removeLastObject];

        if ([view isKindOfClass:UILabel.class]) {
            UILabel *label = (UILabel *)view;

            if ([label.text containsString:@"Đức Thái AOV"]) {
                label.text = @"@shopbanAOV";
                hasChanged = YES;
                return;
            }
        }

        [views addObjectsFromArray:view.subviews];
    }
}

%ctor {
    dispatch_async(dispatch_get_main_queue(), ^{
        ChangeMenuTitle();
    });
}
