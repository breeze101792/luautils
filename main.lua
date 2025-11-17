#!/usr/bin/env luajit
-- main.lua

-- Function to display help message
local function show_help()
    print("Usage: lua main.lua [options] [arguments]")
    print("")
    print("Options:")
    print("  --help, -h    Display this help message")
    print("  --name <name> Provide a name to greet")
    print("")
    print("Examples:")
    print("  lua main.lua --name World")
    print("  lua main.lua -h")
end

local function main(args, initial_name)
    local name = initial_name or "Guest"

    -- Parse command-line arguments
    for i = 1, #args do
        local arg = args[i]
        if arg == "--help" or arg == "-h" then
            show_help()
            return
        elseif arg == "--name" then
            if args[i+1] then
                name = args[i+1]
                i = i + 1 -- Skip the next argument as it's the name value
            else
                print("Error: --name option requires a value.")
                show_help()
                return
            end
        else
            print("Unknown argument: " .. arg)
            show_help()
            return
        end
    end

    -- Main program logic
    print("Hello, " .. name .. "!")
end

-- Main sections.
local cmd_args = {...}
main(cmd_args, "Lua-utils Test")
