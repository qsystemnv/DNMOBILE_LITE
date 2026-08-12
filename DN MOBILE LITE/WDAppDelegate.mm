//
//  WDAppDelegate.mm
//
//  Created by info@qsystem.it on 07/08/2026.
//  Copyright Qsystem di Vivaldini Nevio & C. S.a.s. ©2024. All rights reserved.
//

#import "WDAppDelegate.h"

void InitAppLaunchOptions(NSDictionary *launchOptions);
void InitSceneConnectionOptions(UIScene* scene, UISceneConnectionOptions* connectionOptions);
void InitInstance();
void InitModule(const struct _stMyModuleInfo* pstModule);
void LoadWDLFile(NSString*);
void InitExec();
void TermExec();
void InitInternalLanguage(int);
void ExecDidEnterBackground();
void ExecWillEnterForeground();
void ExecWillResignActive();
void OBJ_InitIOS(UIWindow *pclWindow);
void OBJ_SendApplicationWillResignActive(void);
void OBJ_SendApplicationDidBecomeActive(void);
extern const struct _stMyModuleInfo gstMyModuleInfo1;
extern const struct _stMyModuleInfo gstMyModuleInfo3;
extern const struct _stMyModuleInfo gstMyModuleInfo4;
extern const struct _stMyModuleInfo gstMyModuleInfo5;
extern const struct _stMyModuleInfo gstMyModuleInfo7;
extern const struct _stMyModuleInfo gstMyModuleInfo8;
extern const struct _stMyModuleInfo gstMyModuleInfo9;
extern const struct _stMyModuleInfo gstMyModuleInfo10;
extern const struct _stMyModuleInfo gstMyModuleInfo26;
extern const struct _stMyModuleInfo gstMyModuleInfo28;
extern const struct _stMyModuleInfo gstMyModuleInfo29;
extern const struct _stMyModuleInfo gstMyModuleInfo37;
extern const struct _stMyModuleInfo gstMyModuleInfo42;
extern const struct _stMyModuleInfo gstMyModuleInfo46;
extern const struct _stMyModuleInfo gstMyModuleInfo59;
extern const struct _stMyModuleInfo gstMyModuleInfo60;
extern const struct _stMyModuleInfo gstMyModuleInfo61;
extern const struct _stMyModuleInfo gstMyModuleInfo68;
extern const struct _stMyModuleInfo gstMyModuleInfo69;
extern const struct _stMyModuleInfo gstMyModuleInfo70;


@implementation WDAppDelegate

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions 
{
	InitAppLaunchOptions(launchOptions);
	InitInstance();
	InitInternalLanguage(9);
	InitModule(&gstMyModuleInfo1);
	InitModule(&gstMyModuleInfo3);
	InitModule(&gstMyModuleInfo4);
	InitModule(&gstMyModuleInfo5);
	InitModule(&gstMyModuleInfo7);
	InitModule(&gstMyModuleInfo8);
	InitModule(&gstMyModuleInfo9);
	InitModule(&gstMyModuleInfo10);
	InitModule(&gstMyModuleInfo26);
	InitModule(&gstMyModuleInfo28);
	InitModule(&gstMyModuleInfo29);
	InitModule(&gstMyModuleInfo37);
	InitModule(&gstMyModuleInfo42);
	InitModule(&gstMyModuleInfo46);
	InitModule(&gstMyModuleInfo59);
	InitModule(&gstMyModuleInfo60);
	InitModule(&gstMyModuleInfo61);
	InitModule(&gstMyModuleInfo68);
	InitModule(&gstMyModuleInfo69);
	InitModule(&gstMyModuleInfo70);
	InitExec();
	LoadWDLFile(@"DN MOBILE LITE");


    return YES;
}

- (void)applicationWillTerminate:(UIApplication *)application {
	TermExec();
}


@end

@implementation WDWindowSceneDelegate
- (void)scene:(UIScene *)scene willConnectToSession:(UISceneSession *)session options:(UISceneConnectionOptions *)connectionOptions {
	InitSceneConnectionOptions(scene, connectionOptions);
    UIWindowScene* windowScene = (UIWindowScene*)scene;
    self.window = [ [ UIWindow alloc ] initWithWindowScene: windowScene ];
    OBJ_InitIOS(self.window);
    [self.window makeKeyAndVisible];
  
}

- (void)sceneDidBecomeActive:(UIScene *)scene {
	OBJ_SendApplicationDidBecomeActive();
}

- (void)sceneWillResignActive:(UIScene *)scene {
	OBJ_SendApplicationWillResignActive();
	ExecWillResignActive();
}

- (void)sceneWillEnterForeground:(UIScene *)scene {
	ExecWillEnterForeground();
}

- (void)sceneDidEnterBackground:(UIScene *)scene {
	ExecDidEnterBackground();
}


@end