local creature_module = require("obj.creature_metadata")
local name_generator  = require("tools.name_generator")
local bentoo_random   = require("tools.bentoo_random")

local __export__ = {}


--- # Molda uma cópia da tabela Criatura
---
--- | Parâmetro          | Tipo|   Disponível                         |
--- |    ---             | --- |   ----------                         |
--- | `nome`             | str |   à vontade                          |
--- | `descricao`        | str |   à vontade                          |
--- | `especie`          | str |   à vontade                          |
--- | `idade`            | int |   à vontade                          |
--- | `habitat`          | str |   creature_module.habitat[x]         |
--- | `elemento_magico`  | str |   creature_module.elemento_magico[x] |
--- | `raridade`         | str |   creature_module.raridade[x]        |
--- | `tipo_de_corpo`    | str |   Zoan, Paramecia ou Logia           |
--- 
--- *Veja obj.creature_metadata para entender
--- melhor o que cada parâmetro significa e como usar.*
function __export__.moldar_criatura(
    nome, descricao, especie,
    idade, habitat, elemento_magico,
    raridade, tipo_de_corpo)

    local _criatura           = creature_module.Criatura

    _criatura.idade           = idade or 19
    _criatura.nome            = nome or "Bentoo"
    _criatura.raridade        = raridade or "Comum"
    _criatura.elemento_magico = elemento_magico or "Fogo"
    _criatura.descricao       = descricao or "Sem descrição"
    _criatura.tipo_de_corpo   = tipo_de_corpo or "Paramecia"
    _criatura.especie         = especie or "Raposa Híbrida Humanoide"
    _criatura.habitat         = habitat or creature_module.habitats["Forest"]

    return _criatura

end


function __export__.imprimir_detalhes_da_criatura(criatura)
    local BANNER = [[
--- 👹 CRIATURA MISTERIOSA 🦊 ---
| Nome: %s
| Idade: %d
| Espécie: %s
| Tipo de Corpo: %s
| Elemento Mágico: %s
| Raridade: %s
| Habitat: %s
| Descrição: %s

]]
    print(string.format(
        BANNER,
        criatura.nome,
        criatura.idade,
        criatura.especie,
        criatura.tipo_de_corpo,
        criatura.elemento_magico,
        criatura.raridade,
        criatura.habitat,
        criatura.descricao
    ))
    
end



function __export__.gerar_criatura_aleatoria()

    return __export__.moldar_criatura(
        name_generator.gerar_nickname(),
        nil,
        bentoo_random.choice( {
            "Xenocat", "Luau-Mankee", "Vulpes-Nocturnes",
            "Vulpes Vulpes", "Lobitus Saturnies", "Lobbyus Labialium",
            "Dragão", "Ceratops Kinnekts", "Siamesis Hybrid Cat", "Gato furry comum", "Cão urbano furry comum"}),
            math.random(1, 999999),
            bentoo_random.choice(creature_module.habitats.keys),
            bentoo_random.choice(creature_module.elementos_magicos),
            bentoo_random.choice(creature_module.raridade),
            bentoo_random.choice({"Zoan", "Logia", "Paramecia"})
    )
end










return __export__
