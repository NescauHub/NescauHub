local Rayfield = loadstring(game:HttpGet("https://sirius.menu/rayfield"))()

local Window = Rayfield:CreateWindow({
   Name = "🥛 Nescau Hub | 99 Nights",
   LoadingTitle = "Nescau Hub",
   LoadingSubtitle = "by dilanzx",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "NescauHub",
      FileName = "Config"
   },
   Discord = {
      Enabled = false
   },
   KeySystem = false
})

Rayfield:Notify({
   Title = "Nescau Hub",
   Content = "Bem-vindo ao Nescau Hub 😎",
   Duration = 6
})

-- ABA MAIN
local MainTab = Window:CreateTab("🏠 Main", 4483362458)

MainTab:CreateParagraph({
   Title = "Nescau Hub",
   Content = "Hub feito para 99 Nights\nMobile + Delta\nCriado por dilanzx"
})
