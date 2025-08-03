# OneBot-Luvit · Laobot

基于 Luvit 的 OneBot 机器人框架，支持 MoonScript 插件开发。

## 特点

- **极致轻量** - 核心仅几十 KB，无多余依赖
- **即开即用** - 单文件部署，MoonScript 优雅语法
- **标准协议** - 完整支持 OneBot

### 安装依赖

```bash
lit install b42nk/websocket
```

### 启动项目

```bash
luvit main.lua
```

配置 `config.lua`：

```lua
local M = {}
M.bot_config = { port = 33894 }
return M
```

插件开发 `moon/plugins/hello.moon`：

```moonscript
matcher = require "../core/matcher"
matcher.on_command "hello", (bot, event) ->
  bot\send_group_msg event.group_id, "Hello!"
```

## 许可证

MIT
