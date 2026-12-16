local Criatura = require("obj.creature_metadata")
local name_generator = require("tools.scripts.name_generator")
local listar_criaturas = require("tools.scripts.listar_criaturas")

local criaturas_aleatorias = {}
local mapa = {}
local Tela = {
    CADASTRAR    = "Cadastrar criatura",
    PESQUISAR    = "Pesquisar criatura",
    LISTAR       = "Listar criaturas",
    REMOVER      = "Remover registro de criatura",
}
local SAIR = "Sair"
local PRINCIPAL = "Tela principal"


do -- "Carregar" criaturas. TODO: ler bichos de arquivos (persistência)
    local QNTD_DE_CRIATURAS = 5

    function sortear(tabela)
        if #tabela <= 1 then return "???" end
        return tabela[math.random(1, #tabela)]
    end

    for _ = 0, QNTD_DE_CRIATURAS do
    local nome_gerado = name_generator.gerar_nickname()
    criaturas_aleatorias[nome_gerado] = Criatura.new(
        {
            especie = "???",
            descricao = nil,
            nome = nome_gerado,
            habitat = sortear(HABITATS),
            raridade = sortear(RARIDADE),
            elemento_magico = sortear(ELEMENTOS),
            tipo_de_corpo = sortear(TIPOS_DE_CORPOS),
        }
    )
    end



end


-- Estado principal
PRINCIPAL = function()
    print("Bem-vindo ao menu principal da Bicho-Déx!")
    print(string.rep("+", 41))
    print("Escolha uma opção:")

    local __mapa_de_telas = {}
    do
        local i = 1
        for _, estado in pairs(Tela) do
            table.insert(__mapa_de_telas, estado)
            print(i, estado)
            i = i + 1
        end
    end

    io.write("Opção: ")
    local opcao = io.read()

    return __mapa_de_telas[tonumber(opcao)]
end


--TODO
mapa[Tela.CADASTRAR] = function()
    Criatura.criar_manualmente()
    io.read()
end

--TODO
mapa[Tela.LISTAR] = function()
    print("Você está no Estado 2.")
    print("Escolha uma opção:")
    print("1 - Voltar ao menu principal")
    print("2 - Sair")
    io.write("Opção: ")
    local opcao = io.read()

    if opcao == "1" then
        return PRINCIPAL
    elseif opcao == "2" then
        return Tela.SAIR
    else
        print("Opção inválida. Tente novamente.")
        return Tela.ESTADO2
    end
end

--TODO
mapa[Tela.PESQUISAR] = function()
    print("Nothing")
    io.read()
    return PRINCIPAL
end

--TODO
mapa[Tela.REMOVER] = function()
    print("Quanto mais, melhor.")
    io.read()
    return PRINCIPAL
end

-- Loop principal da FSM
local ESTADO = PRINCIPAL

while ESTADO ~= SAIR do
    os.execute("cls")
    local funcao = mapa[ESTADO] or PRINCIPAL
    if funcao then
        ESTADO = funcao()
    else
        print("Erro: estado inválido.")
        ESTADO = PRINCIPAL
    end
end

print("Até logo!")