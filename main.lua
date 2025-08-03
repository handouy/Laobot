-- 启动时编译MoonScript
require('./utils/moonscript_compiler').compile_all()

-- 正常启动流程
local log = require('./core/log')
local server = require('./core/ws-server')
local dispatcher = require('./core/dispatcher')
local config = require('config')

local port = config.bot_config.port -- OneBot 客户端连接的端口

dispatcher.load_plugins()
server.start(port)

log.info("✨ OneBot-Luvit · Laobot 引擎点火，星河就绪")


