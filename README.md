# TextImage

本地表情与文字混排聊天界面示例。

## 功能与定位

展示表情选择面板、长按预览和聊天消息中的图片附件。通过 faceList.plist 将 [--数字] 文本标记映射为图片。

## 获取与运行

```sh
git clone https://github.com/wcxdell/TextImage.git
cd TextImage
open TextImage.xcodeproj
```

需要 macOS、Xcode 和 iOS UIKit 环境。带演示工程的仓库可选择模拟器运行；真机需要配置自己的签名团队。工程保留历史 SDK 设置，现代 Xcode 可能要求调整部署版本、签名和第三方依赖。仓库未发布可直接承诺兼容的 Swift Package 或 CocoaPods 安装版本。

## 接入示例

```objc
NSMutableAttributedString *content = [FaceManager replaceStrWithEmotion:@"你好 [--1]"];
// 表情编号须在 faceList.plist 中存在，并有同名图片。
label.attributedText = content;
```
查看 ListViewController、ChatBar 与 FaceView 的示例接线，发送行为通过代理交给宿主。

## 代码结构

FaceManager 管理表情目录、名称和 ID 索引以及富文本转换；FaceView 管理分页、点击和预览；ChatBar 提供输入交互；TextImageCell 展示消息。仓库附带 Masonry 和 UITableView-FDTemplateLayoutCell 历史源码，需保留相应声明。

## 本轮维护

正则表达式只编译一次；表情按名称和 ID 建立索引，替代匹配时逐项扫描；从后向前替换文本范围；缺失图片保留原文本；空输入和缺失表情目录安全处理；预览命中使用坐标转换并清理取消状态。

## 使用边界

这不是即时通信客户端，没有服务器、账号或离线消息同步。表情索引在初始化时建立；不要直接修改公开的 emojiFaceArrays，否则索引不会同步更新。界面仍有历史 frame 布局与固定尺寸，现代设备适配待完善。

UIKit 操作应在主线程执行。本轮按维护要求没有运行测试、构建或运行验证，因此未声明对当前 Xcode/iOS 的兼容性验收结果。

## 贡献与授权

欢迎通过 Issue 提交操作步骤、系统版本、期望与实际表现，通过 Pull Request 提交改进。请保留源文件及第三方组件的原有版权声明。公开仓库不自动授予任意使用授权；对外分发或商用前应确认仓库和依赖的适用许可证。
