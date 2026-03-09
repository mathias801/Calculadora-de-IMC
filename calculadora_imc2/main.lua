-----------------------------------------------------------------------------------------
--
-- main.lua
--
-----------------------------------------------------------------------------------------

display.setDefault("background" , 225, 0 , 0)

local titulo = display.newText({
    text = "Calculadora de IMC",
    x = display.contentCenterX,
    y = 90,
    font = native.systemFontBold,
    fontSize = 80
})
titulo:setFillColor (1)

local circulo = display.newCircle(display.contentCenterX, 350, 130)
circulo:setFillColor(0.9,0.9,0.9)
circulo.strokeWidth = 8
circulo:setStrokeColor(0.2,0.6,1)

local textoIMC = display.newText({
    text = "--",
    x = display.contentCenterX,
    y = 350,
    font = native.systemFontBold,
    fontSize = 36
})
textoIMC:setFillColor(0,0.3,0.6)

local peso = native.newTextField(display.contentCenterX, 700, 340, 90)
peso.placeholder = "Peso (kg)"
peso.inputType = "decimal"

local altura = native.newTextField(display.contentCenterX, 600 , 340, 90)
altura.placeholder = "Altura (m)"
altura.inputType = "decimal"

local resultado = display.newText({
    text = "IMC: --",
    x =display.contentCenterX,
    y = 1100,
    font = native.systemFont,
    fontSize = 50
})
resultado:setFillColor(1)

local historial = display.newText({
    text = "Ultima Operacion: --",
    x = display.contentCenterX,
    y = 1200,
    font = native.contentCenterX,
    fontSize = 45
})
historial:setFillColor(1)

local function calcularIMC()
    local p = tonumber(peso.text)
    local h = tonumber(altura.text)

    if peso.text == "" or altura.text == "" then
        resultado.text = "Completa Todos los Campos"
        return
    end

    if not p or not h then
        resultado.text = "Usa Solo Numeros "
        return
    end

    if h <= 0 then
        resultado.text = "Altura Invalida"
        return
    end

    local imc = p / (h * h)
    imc = math.floor(imc * 10) / 10
    
    local categoria = ""

    if imc < 18.5 then
        categoria = "Bajo Peso"
        circulo:setFillColor(0.6,0.8,1)
    elseif imc < 25 then
        categoria = "Peso Normal"
        circulo:setFillColor(0.6,1,0.6)
    elseif imc < 30 then
        categoria = "Sobrepeso"
        circulo:setFillColor(1,0.8,0.4)
    else
        categoria = "Obesidad"
        circulo:setFillColor(1,0.4,0.4)
    end

    textoIMC.text = imc
    resultado.text = "IMC: " .. imc .. " (" .. categoria ..")"
    historial.text = "Ultima Operacion: " .. imc .."(" .. categoria .. ")"

end

local function Limpiar()
    peso.text = ""
    altura.text = ""
    resultado.text = "IMC: --"
    
end
local btnCalcular = display.newText({
    text = "Calcular IMC",
    x = display.contentCenterX,
    y = 850,
    font = native.systemFontBold,
    fontSize = 50
})
btnCalcular:setFillColor(1, 1, 1)
btnCalcular:addEventListener("tap", calcularIMC)

local btnLimpiar = display.newText({
    text = "Limpiar",
    x = display.contentCenterX,
    y = 950,
    font = native.systemFontBold,
    fontSize = 50
})
btnLimpiar:setFillColor(1, 1, 1)
btnLimpiar:addEventListener("tap", Limpiar)
