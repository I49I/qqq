local HttpService = game:GetService("HttpService")

local ConfigManager = {} do
    -- Carpeta y archivo donde se guardarán las configuraciones
    ConfigManager.Folder = "FluentSettings"
    ConfigManager.File = "options.json"

    -- Configuraciones por defecto
    ConfigManager.Settings = {
        Theme = "Dark",
        Acrylic = true,
        Transparency = true,
        MenuKeybind = "LeftControl"
    }

    -- Crear carpetas si no existen
    function ConfigManager:BuildFolderTree()
        if not isfolder(self.Folder) then
            makefolder(self.Folder)
        end
    end

    -- Guardar configuraciones en JSON
    function ConfigManager:SaveSettings()
        self:BuildFolderTree()
        writefile(self.Folder .. "/" .. self.File, HttpService:JSONEncode(self.Settings))
    end

    -- Cargar configuraciones desde JSON
    function ConfigManager:LoadSettings()
        local path = self.Folder .. "/" .. self.File
        if isfile(path) then
            local data = readfile(path)
            local success, decoded = pcall(HttpService.JSONDecode, HttpService, data)
            if success then
                for k, v in pairs(decoded) do
                    self.Settings[k] = v
                end
            end
        end
    end
end

return ConfigManager
