-- RetroBox 2.14: load a saved configuration on open and the modern retro finish.
-- Local demonstration values only; no gameplay logic.
local Library=loadstring(game:HttpGet('https://raw.githubusercontent.com/ManoGustavo02/RetroBox/main/dist/bootstrap/v2.lua'))({Channel='stable',MinVersion='2.14.0'})
assert(Library.APIVersion==2,'RetroBox API 2 is required')
local window=Library:CreateWindow({
    Id='autoload-modern-demo',Title='Meu Script',Subtitle='Carregar ao abrir · visual moderno',Theme='Hacker',
    ConfigFolder='RetroBox/AutoLoadDemo',Settings=true,DestroyOnClose=false,
})
local section=window:CreateTab({Title='Funções',Icon='sliders'}):CreateSection({Title='Demonstração',Icon='spark'})
section:AddCallout({Title='Como usar',Kind='Tip',Content='Ajuste os valores, salve em Configurações, selecione o save e ative "Carregar ao abrir". Na próxima execução ele é aplicado sozinho.'})
section:AddToggle({Id='demo-enabled',Title='Modo demonstração',Default=false,Callback=function(value) print('Modo demonstração:',value) end})
section:AddSlider({Id='demo-speed',Title='Velocidade',Min=1,Max=100,Default=16})
section:AddSegmented({Id='demo-mode',Title='Perfil',Options={'Leve','Normal','Intenso'},Default='Normal'})
section:AddButton({Id='demo-status',Title='Ver save aplicado ao abrir',Icon='load',Callback=function()
    window:Notify({Title='Carregar ao abrir',Content=window:GetAutoLoadConfig() or 'Nenhum save selecionado'})
end})
