local listar_criaturas = require("tools.scripts.listar_criaturas")
local Criatura = require("obj.creature_metadata")
local name_generator = require("tools.name_generator")
local criaturas_aleatorias = {}

-- #region "Carregar" criaturas.
do
    local QNTD_DE_CRIATURAS = 5

    function sortear(tabela)
        if #tabela <= 1 then
            return "???"
        end
        local sorteado = tabela[math.random(1, #tabela)]
        return sorteado
    end

    for _ = 0, QNTD_DE_CRIATURAS do
        print(sortear(HABITATS))
        criaturas_aleatorias[_] = Criatura.new(
            {
                especie         =  "???",
                descricao       =  nil,
                habitat         =  sortear(HABITATS),
                raridade        =  sortear(RARIDADE),
                elemento_magico =  sortear(ELEMENTOS),
                tipo_de_corpo   =  sortear(TIPOS_DE_CORPOS),
                nome            =  name_generator.gerar_nickname(),
            }
        )
    end
    
end
-- #endregion




-- os.execute("chcp 65001")
--[[
    
Funcionalidades iniciais:
1. Cadastrar uma criatura. (OK)
2. Listar todas as criaturas (OK)
3. Consultar uma criatura pelo nome.
4. Remover uma criatura.
5. Salvar os registros em arquivo para persistirem entre execuções.
]]

local ctr = Criatura.criar_manualmente()

Criatura.imprimir_detalhes_da_criatura(ctr)