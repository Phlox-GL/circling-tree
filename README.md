
Circling Tree(WIP)
----

> Rendering tree patterns

### Calcit 0.61.0 使用者影响

请配对正式 Calcit 和 `@calcit/procs` 0.61.0，重新安装依赖并构建；界面及交互保持不变。

### Calcit 0.60.1 使用者影响

请配对正式 Calcit 和 `@calcit/procs` 0.60.1，重新安装依赖并构建；源码、界面及交互保持不变。

### Calcit 0.58.2 使用者影响

请配对正式 Calcit 和 `@calcit/procs` 0.58.2，重新安装依赖并构建。Phlox 更新至 0.13.5、Touch Control 0.0.51、JS-FFI 0.2.31；场景及热更新 HUD 保持。嵌套状态游标仍使用 Phlox 的异构 Map 合同，上游类型改进见 [Phlox #142](https://github.com/Phlox-GL/phlox/issues/142)。既有文字可见性问题见 [Phlox #71](https://github.com/Phlox-GL/phlox/issues/71)。

### Calcit 0.45.1 升级

配对正式 Calcit 和 @calcit/procs 0.45.1，重新安装依赖并构建。当前正式依赖为 Phlox 0.12.2、Touch Control 0.0.45 和 JS-FFI 0.2.24。旋转、太阳和卫星场景的路径使用明确的 PathOp 类型，绘图参数及随机调用顺序保持。地心参数联合类型已声明为 `UnionDef`，卫星场景使用无参数的 `end-fill` 写法。圆整开关状态需为 Bool，非法旧状态会报错；页面主体、图形交互和原 HUD 保持。

### Calcit 0.40.0 升级

请配套升级 CLI 和 `@calcit/procs`，重新安装并构建。页面启动仍显示 Sun，
切换场景时保留本次访问中的控制参数，刷新回到默认场景。

应用用具名 `Store` 保存状态，当前标签使用 `Option Tag` 表达是否已选择。
Phlox 的组件游标使用 `CursorKey` union，允许 Tag、String 和 Number 混用。HUD 展示和发布路径沿用现有配置。

### 0.1.3：Calcit 0.37.0

CLI / `@calcit/procs` 配对正式 0.37.0，依赖为 Phlox 0.9.3、Touch Control 0.0.39、JS-FFI 0.2.13（Phlox 间接使用 Pointed Prompt 0.0.27）。源码无需改动，只升级依赖图并重新生成 JS。

### 历史 0.32.1 迁移候选：使用者影响

CLI/runtime 配对正式 `0.32.1`，依赖声明对齐 Phlox `0.8.0`、Touch Control
`0.0.35`、js-ffi `0.2.9`。Phlox 间接使用 Pointed Prompt `0.0.24`。这些库
均已发布正式标签；本候选从正式 tag 全新严格安装四模块依赖图，未使用本地候选或 hash 替代模块版本。远端 CI 仍需本次 PR 验收。
升级需要整图同步、重新生成 JS 并重启开发服务。

此前官方格式工具转换 27 处旧类型表达式；本轮0321补丁配对不改Snapshot，102个项目定义的代码、schema和原附带元数据保持不变。
绘图公式、随机调用、状态边界、HUD、Pixi 版本和部署路径不变。全定义检查、
完整 strict（无诊断）、315个全定义、102 个公共定义、不可变安装及 Vite 构建通过。
正式发布图构建的全部三个dist文件与本轮Phlox消费者实际验收产物逐字节一致；
该产物已验证Sun/Circle/Bezier场景切换、Bezier控制点拖动重绘和刷新，控制台
没有warning/error；不扩大为所有场景或移动平台验收。原项目没有附着测试，
不新增空测试门禁。

### 历史：0.31.0 Usage

WIP

本候选升级到正式 Calcit/procs 0.31.0，Node.js 24 与 Yarn 4.18.0 保持。依赖图同步为 Phlox 0.8.0-alpha.3、Touch Control 0.0.34、js-ffi 0.2.7（Phlox 间接使用 Pointed Prompt 0.0.23）。消费者应整图更新、重新生成 JS 并重启开发服务；本候选已通过真实发布 tags 的严格 Caps 安装，不使用本地候选或提交 hash 代替发布依赖。绘图公式、状态合同及已有 `hud!` 热更新提示保持不变；全屏边界复用 JS-FFI 的真实 DOM 校验及 Unit 适配器，删除本地重复 trait 和最后一处 unsafe。仅维护 `calcit.cirru` / `deps.cirru`，CI 禁止旧 `compact.cirru` / `package.cirru` 回流。

此前迁移把源码85处 `option:unwrap-or` 与30处 `option:unwrap` 改为公开
`.unwrap-or` / `.unwrap`，并将9处已声明或解码为List的 `count` 改为公开 `.len`。
仅替换调用头，不改参数、默认值、随机调用或求值顺序。
完整核对104个定义及附着元数据；原项目没有附着测试或examples，不把空测试当验收。
严格消费者需整图更新并重新生成JS，不混装旧模块。Pointed Prompt 正常输入提交不变，
异常宿主 value 不再静默回落为空串。既有 IAB 静态标题可见性问题仍按 Phlox #71 跟踪，
不因为依赖升级宣称已修复，也不添加 renderer 缓存绕过。

Pixi 保持 7.x，固定正式 7.4.3：旧 7.2.4 的 assets 包要求 umbrella 包未提供的 utils peer，7.4.3 已修正该声明。复用上游正式修复，不加 packageExtensions、重复 utils 依赖或忽略 peer 警告；升级后的实际图形须在本次精确发布依赖图下单独验收。

```bash
caps --strict --ci
yarn install --immutable
caps verify --toolchain
calcit calcit.cirru --check-only --all-defs
calcit calcit.cirru fix --workflow strict --verify
VITE_BASE_URL=https://cos-sh.tiye.me/Phlox-GL/circling-tree/ yarn build
```

`yarn build` 包含一次编译；`yarn dev` 先生成初始 JS 再启动 Vite，修改 Calcit 时在另一终端运行 `yarn watch`，无需 concurrently。PR 资源按 `pr/<编号>/<run>/<attempt>/` 隔离，生产路径不变。COS Action 使用正式 v1.2.0；生产部署排队且不取消，发布前检查当前 main，过期构建同时跳过 COS 与原服务器同步。

本地不设置 `VITE_BASE_URL` 时仍使用相对路径。上传与公开访问校验仅使用 COS Action 内置 verify，不添加额外 CDN 校验脚本。CI 保留全定义、公共定义、完整 strict 和原构建，不重复迁移预览/债务报告，也不新建测试框架。原项目没有附带单元测试；浏览器交互仍须单独验收，不能用编译成功代替。共享字体、图标、生产 COS/CDN 与服务器部署路径不变。

组件和绘图 helper 返回真实 `phlox.schema/PhloxElement`，操作使用已有 nominal `app.schema/Op`，store 与业务 data 仍为 `Map<Tag, Dynamic>`。状态树的 key 混合 Tag 元数据、数字索引及字符串分支，因此其边界如实声明 `Map<Dynamic, Dynamic>`；`child-states` 直接调用 Phlox `>>`，不再伪造 Fn，也不转换 key 类型。Number、坐标和宿主标量使用实际值检查，全屏输入在真实 DOM 边界校验，应用源码 unsafe 为零，不宣称零 Dynamic。默认值、刷新 Nil、随机调用参数/顺序（包括零参数 rand 的 0–100 区间）及绘图公式保持；不新增 compiler 特例或放宽门禁。

本轮 Snapshot 与 alpha.7 main 完全相同，真实发布图的完整 strict、全部/公共定义、不可变安装和构建均通过；实际页面确认场景切换、Bezier 控制点拖动重绘及刷新启动，无捕获到的 console error。不把这组验收扩大为所有场景、移动平台或零动态边界承诺。

### Inspired by...

* https://twitter.com/Sladix/status/1226103884516601856
* https://twitter.com/MAKIO135/status/1227474413362110464

### Workflow

Workflow https://github.com/mvc-works/phlox-workflow

### License

MIT
