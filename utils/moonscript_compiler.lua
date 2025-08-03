local fs = require('fs')
local os = require('os')

local compiler = {}

local function ensure_dir(dir_path) 
    pcall(fs.mkdirSync, dir_path) 
end

local function compile_directory(moon_dir, lua_dir)
    local ok, files = pcall(fs.readdirSync, moon_dir)
    if not ok then return end

    ensure_dir(lua_dir)

    for _, file in ipairs(files) do
        local moon_path = moon_dir .. "/" .. file
        local stat = fs.statSync(moon_path)

        if stat.type == "file" and file:match("%.moon$") then
            local lua_file = file:gsub("%.moon$", ".lua")
            local lua_path = lua_dir .. "/" .. lua_file
            local moon_stat = stat
            local lua_stat = pcall(fs.statSync, lua_path) and fs.statSync(lua_path) or nil

            if not lua_stat or moon_stat.mtime.sec > lua_stat.mtime.sec then
                local compile_result = os.execute("moonc " .. moon_path)
                if compile_result == true then
                    local temp_lua = moon_dir .. "/" .. lua_file
                    pcall(fs.renameSync, temp_lua, lua_path)
                end
            end
        elseif stat.type == "directory" then
            compile_directory(moon_path, lua_dir .. "/" .. file)
        end
    end
end

function compiler.compile_all()
    local moon_ok, moon_dirs = pcall(fs.readdirSync, "moon")
    if moon_ok then
        for _, dir in ipairs(moon_dirs) do
            local moon_subdir = "moon/" .. dir
            local stat_ok, stat = pcall(fs.statSync, moon_subdir)
            if stat_ok and stat.type == "directory" then
                compile_directory(moon_subdir, dir)
            end
        end
    end
end

return compiler