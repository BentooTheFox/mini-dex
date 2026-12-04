local creature_module = require("creature_mann")
local criaturas = 10

for _ = 1, criaturas do
    creature_module.imprimir_detalhes_da_criatura(
        creature_module.gerar_criatura_aleatoria()
    )
    print("Pressione enter para a próxima >>> ")
    io.read()
    os.execute("cls")
end