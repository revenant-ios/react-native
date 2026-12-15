local react_native = path.absolute(path.join(os.scriptdir(), ".."))

function lines(root)
    return {
        string.format('add_repositories("revenant %s")', root),
        string.format('add_repositories("react-native %s")', react_native),
        'set_config("apple_minimum", "6.0")',
        string.format("includes(%q)", path.join(root, "pin.lua")),
    }
end
