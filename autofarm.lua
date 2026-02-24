local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local Window = Rayfield:CreateWindow({Name = "Adopt Me Autofarm", LoadingTitle = "Yükleniyor...", LoadingSubtitle = "by lynxd563", ConfigurationSaving = {Enabled = true, FolderName = "AdoptMeAutofarm", FileName = "Config"}, Icon = 0})
local Main = Window:CreateTab("Ana Sayfa", 0)
local Settings = Window:CreateTab("Ayarlar", 0)
local farming, autoTask, autoPet, autoFeed = false, false, false, false
Main:CreateToggle({Name = "Autofarm", CurrentValue = false, Flag = "Farm", Callback = function(v) farming = v end})
Main:CreateToggle({Name = "Otomatik Görev", CurrentValue = false, Flag = "Task", Callback = function(v) autoTask = v end})
Main:CreateToggle({Name = "Pet Eğit", CurrentValue = false, Flag = "Pet", Callback = function(v) autoPet = v end})
Main:CreateToggle({Name = "Besle", CurrentValue = false, Flag = "Feed", Callback = function(v) autoFeed = v end})
Settings:CreateSlider({Name = "Görev Aralığı", MinValue = 1, MaxValue = 60, DefaultValue = 10, Flag = "TaskInterval"})
Settings:CreateSlider({Name = "Beslenme Aralığı", MinValue = 5, MaxValue = 120, DefaultValue = 30, Flag = "FeedInterval"})
game:GetService("RunService").Heartbeat:Connect(function()
    if farming then
        if autoTask then print("Görev yapılıyor...") end
        if autoFeed then print("Pet besleniyyor...") end
        if autoPet then print("Pet eğitiliyor...") end
    end
end)
Rayfield:Notify({Title = "Adopt Me Autofarm", Content = "Script başarıyla yüklendi!", Duration = 3, Image = 4})