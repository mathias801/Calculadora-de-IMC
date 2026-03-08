-----------------------------------------------------------------------------------------
--
-- main.lua
--
-----------------------------------------------------------------------------------------

display.setDefault("background", 1, 0, 1)

local titulo = display.newText({
    text = "Calculadora de IMC",
    x= display.contentCenterX,
    y = 40,
    font = native.systemFontBold,
    fontSize = 28

})
titulo:setFillColor(1)

local peso = native.newTextField(display.contentCenterX, 100, 220, 40)
peso.placeholder = "peso (kg)"
peso.inputType = "decimal"

local altura = native.newTextField(display.contentCenterX, 160, 220, 40)
altura.placeholder = "Altura (m)"
altura.inputType ="decimal"

local resultado = display.newText({
    text = "IMC: --",
    x = display.contentCenterX,
    y = 230,
    font = native.systemFont,
    fontSize = 22
})
resultado:setFillColor(1)

local function calcularIMC()
    local p = tonumber (peso.text)
    local h = tonumber (altura.text)

    if peso.text == "" or altura.text == "" then
        resultado.text = "Completa todos los campos"
        return
    end

    if not p or not h then
        resultado.text = "Usa solo números"
        return
    end

    if h <= 0 then
        resultado.text = "Altura invalida"
        return
    end

    local imc = p / (h * h)
    imc = math.floor(imc * 10) / 10

    local categoria = ""
    if imc < 18.5 then
        categoria = "Bajo peso"
    elseif imc < 25 then
        categoria = "Peso normal"
    elseif imc < 30 then
        categoria = "Sobrepeso"
    else
        categoria = "Obesidad"
    end

    resultado.text = "IMC: ".. imc .. "(".. categoria ..")"
end

local function Limpiar()
    peso.text = ""
    altura.text = ""
    resultado.text = "IMC: --"
    
end
local btnCalcular = display.newText({
    text = "Calcular IMC",
    x = display.contentCenterX,
    y = 290,
    font = native.systemFontBold,
    fontSize = 24
})
btnCalcular:setFillColor(0, 1, 0)
btnCalcular:addEventListener("tap", calcularIMC)

local btnLimpiar = display.newText({
    text = "Limpiar",
    x = display.contentCenterX,
    y = 340,
    font = native.systemFontBold,
    fontSize = 22
})
btnLimpiar:setFillColor(1, 1, 0)
btnLimpiar:addEventListener("tap", Limpiar)
