local Criatura = {}
Criatura.__index = Criatura

HABITATS = {
    "Matas fechadas e bosques.",                   -- ["Forest"]        =
    "Oceanos e águas profundas.",                  -- ["Sea"]           =
    "Cidades, prédios e usinas.",                  -- ["Urban"]         =
    "Interior de cavernas e túneis.",              -- ["Cave"]          =
    "Rios, lagos, praias e pântanos.",             -- ["Water's-edge"]  =
    "Planícies e campos abertos de grama.",        -- ["Grassland"]     =
    "Terrenos elevados e encostas rochosas.",      -- ["Mountain"]      =
    "Regiões áridas, desérticas ou irregulares.",  -- ["Rough-terrain"] =
    "Locais desconhecidos ou extremamente raros.", -- ["Rare"]          =
}

RARIDADE = {
    "Comum",
    "Raro",
    "Épico",
    "Mítico",
    "Lendário"
}

ELEMENTOS = {
    "Luz",
    "Ar",
    "Fogo",
    "Água",
    "Terra",
    "Escuridão",
    "Normal",
    "Desconhecido/Misto"
}

TIPOS_DE_CORPOS = { "Zoan", "Paramecia", "Logia" }

__padroes__ = {
    nome = "Bentoo",
    especie = "Cosmo Vulpes Ranger",
    habitat = HABITATS[9],
    raridade = RARIDADE[5],
    descricao = "Sem Descrição",
    tipo_de_corpo = "Paramecia",
    elemento_magico = ELEMENTOS[8],
}


function Criatura.new(caracteristicas)
    local self = setmetatable({}, Criatura)
    -- chave = atributo_necessario_para_formar_o_bicho
    if not caracteristicas then
        caracteristicas = {}
        end

    for chave, valor_padrao in pairs(__padroes__) do
        self[chave] = caracteristicas[chave] or valor_padrao
        end

    return self
end

function Criatura:imprimir_detalhes_da_criatura()
    local BANNER = [[
--- 👹 CRIATURA MISTERIOSA 🦊 ---
| Nome: %s
| Espécie: %s
| Tipo de Corpo: %s
| Elemento Mágico: %s
| Raridade: %s
| Habitat: %s
| Descrição: %s

]]
    print(string.format(
        BANNER,
        self.nome,
        self.especie,
        self.tipo_de_corpo,
        self.elemento_magico,
        self.raridade,
        self.habitat,
        self.descricao
    ))
end

function Criatura.criar_manualmente()
    print("-- Se quiser que algum atributo seja o PADRÃO, deixe em branco. --")
    local __criatura_do_mano__ = {}

    local atributos_limitados = {
        habitat = HABITATS,
        raridade = RARIDADE,
        elemento_magico = ELEMENTOS,
        tipo_de_corpo   = TIPOS_DE_CORPOS
    }

    ::__init_creation_process__::
    for chave, _ in pairs(__padroes__) do
        local limite_de_opcoes = false
        local usr;

        ::usr_start::
        os.execute("cls")

        if atributos_limitados[chave] ~= nil then
            print("--- Possibilidades:")
            limite_de_opcoes = true
            for guigaz, o_goat in pairs(atributos_limitados[chave]) do
                print(string.format("| %s", guigaz), o_goat)
                end
            print()

        else
            limite_de_opcoes = false
            end

        io.write(string.format("Me diga o(a) %q da sua Criatura: ", chave))
        usr = io.read()

        if limite_de_opcoes then

            usr = atributos_limitados[chave][tonumber(usr)]

            if usr == nil or usr == "" then
                print("Resposta inválida, bro. Selecione um número dali e apenas dali.")
                io.read()
                goto usr_start
                end    

            end

        if usr == "" or usr == nil then
            usr = __padroes__[chave]
            end

        __criatura_do_mano__[chave] = usr

    end

    __criatura_do_mano__ = Criatura.new(__criatura_do_mano__)

    Criatura.imprimir_detalhes_da_criatura(
        __criatura_do_mano__
    )
    
    print("\nSua criação te agrada, jovem?");
    usr = io.read() or "y"

    for _, k in pairs({"sim","","s","yes","y"}) do
        if usr == k then usr = true end
    end
    if usr == true then return __criatura_do_mano__
    else goto __init_creation_process__ end

end

return Criatura
