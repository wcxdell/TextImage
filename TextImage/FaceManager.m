//
//  FaceManager.m
//  TextImage
//
//  Created by 王长旭 on 15/11/5.
//  Copyright © 2015年 王长旭. All rights reserved.
//

#import "FaceManager.h"

@interface FaceManager ()
@property (nonatomic, copy) NSDictionary *facesByName;
@property (nonatomic, copy) NSDictionary *namesByID;


@end

@implementation FaceManager

- (instancetype)init{
    if (self = [super init]) {
        _emojiFaceArrays = [NSMutableArray array];
        
        NSArray *faceArray = [NSArray arrayWithContentsOfFile:[FaceManager defaultEmojiFacePath]];
        [_emojiFaceArrays addObjectsFromArray:faceArray ?: @[]];
        NSMutableDictionary *names = [NSMutableDictionary dictionary], *ids = [NSMutableDictionary dictionary];
        for (NSDictionary *face in _emojiFaceArrays) {
            NSString *name = face[faceName], *identifier = face[@"face_id"];
            if (![name isKindOfClass:[NSString class]] || ![identifier isKindOfClass:[NSString class]]) continue;
            names[name] = face; ids[identifier] = name;
        }
        self.facesByName = names; self.namesByID = ids;
    }
    return self;
}

+ (NSString *)defaultEmojiFacePath{
    return [[NSBundle mainBundle] pathForResource:@"faceList" ofType:@"plist"];
}

#pragma mark - Class Methods

+ (instancetype)shareInstance{
    static dispatch_once_t onceToken;
    static id shareInstance;
    dispatch_once(&onceToken, ^{
        shareInstance = [[self alloc] init];
    });
    return shareInstance;
}

+ (NSMutableAttributedString *)replaceStrWithEmotion:(NSString *)message {
    message = message ?: @"";
    NSMutableAttributedString *result = [[NSMutableAttributedString alloc] initWithString:message];
    static NSRegularExpression *regex; static dispatch_once_t once;
    dispatch_once(&once, ^{ regex = [NSRegularExpression regularExpressionWithPattern:@"\\[--[0-9]+\\]" options:0 error:nil]; });
    NSArray *matches = [regex matchesInString:message options:0 range:NSMakeRange(0,message.length)];
    for (NSTextCheckingResult *match in [matches reverseObjectEnumerator]) {
        NSString *name = [message substringWithRange:match.range];
        if (![FaceManager shareInstance].facesByName[name]) continue;
        UIImage *image = [UIImage imageNamed:name]; if (!image) continue;
        NSTextAttachment *attachment = [[NSTextAttachment alloc] init]; attachment.image = image;
        attachment.bounds = CGRectMake(0,-8,image.size.width,image.size.height);
        [result replaceCharactersInRange:match.range withAttributedString:[NSAttributedString attributedStringWithAttachment:attachment]];
    }
    return result;
}
+ (NSString *)faceImageNameWithFaceID:(NSString *)faceId {
    if ([faceId isEqualToString:@"100"]) return @"[--100]";
    return [FaceManager shareInstance].namesByID[faceId] ?: @"";
}

@end
