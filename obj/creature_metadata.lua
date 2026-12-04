local __export__ = {}

--- # Criatura
--- Objeto representando uma criatura da mini dex
---
--- ---
--- - `nome`: str -> Nome do bicho/Apelido
---
--- - `descricao`: str -> Descrição mais detalhada da criatura
---
--- - `especie`: str -> Nome cientifico/Nome original
---
--- - `idade`: int -> Idade do bicho
---
--- - `habitat`: str -> Habitat natural/Local de vivência
---
--- - `elemento_magico`: str -> Poder do bicho
---
--- - `raridade` : str -> Nível de raridade
---
--- - `tipo_de_corpo` : str -> Comportamento do corpo do bicho:
---
---     _Logia_: o corpo da criatura pode se tranformar no material do seu elemento mágico, sendo totalmente imune a ataques do mesmo tipo que seu elemento mágico.
---
---     _Zoan_: a criatura possui uma transformação monstruosa dentro de si. Corpo normal, mas com características que remetem à forma final da criatura.
---
---     _Paramecia_: o corpo da criatura é normal e é apenas parcialmente imune a ataques do mesmo tipo que seu elemento mágico.
---
__export__.Criatura = { -- RPG + One Piece??? kkkkkkkkkkkk wtf!?!?
    nome = "",
    descricao = "",
    especie = "",
    idade = 0,
    habitat = "",
    elemento_magico = "",
    raridade = "",
    tipo_de_corpo = ""
}



--- # Habitats
---
--- Tabela representando um dicionário
--- contendo os 9 habitats
__export__.habitats = { -- Pokémon FR kkkkkkkk
    ["Grassland"]     = "Planícies e campos abertos de grama.",
    ["Forest"]        = "Matas fechadas e bosques.",
    ["Water's-edge"]  = "Rios, lagos, praias e pântanos.",
    ["Sea"]           = "Oceanos e águas profundas.",
    ["Cave"]          = "Interior de cavernas e túneis.",
    ["Mountain"]      = "Terrenos elevados e encostas rochosas.",
    ["Rough-terrain"] = "Regiões áridas, desérticas ou irregulares.",
    ["Urban"]         = "Cidades, prédios e usinas.",
    ["Rare"]          = "Locais desconhecidos ou extremamente raros."
}


--- # Raridade
---
--- `COMUM` --> Facilmente encontrado em quase todo lugar nas redondezas do próprio habitat.
---
--- `RARO` --> Medianamente facil encontrado, mas em determinados lugares.
---
--- `EPICO` --> Força fora do comum, difícil de ser encontrado fora de seus próprios habitats.
---
--- `MÍTICO` --> Muitas vezes parecem quase irreais ou difíceis de acreditar mesmo para quem os vê, com poucos registros no mundo.
---
--- `LENDÁRIO` --> Entidades ancestrais de força extraordinária e difícil captura.
---
--- -------
--- **Mítico vs. Lendário**
--- _Lendários_ costumam fazer parte da história principal ou
--- de áreas exploráveis do jogo, enquanto _Míticos_ dependem de eventos ou
--- condições especiais.
---
__export__.raridade = { -- Clash Royale + Pokémon
    "Comum",            -- Facilmente encontrado em quase todo lugar nas redondezas do próprio habitat.",
    "Raro",             -- Medianamente facil encontrado, mas em determinados lugares.",
    "Épico",            -- Força fora do comum, difícil de ser encontrado fora de seus próprios habitats.",
    "Mítico",           -- Muitas vezes parecem quase irreais ou difíceis de acreditar mesmo para quem os vê, com poucos registros no mundo.",
    "Lendário"          -- Entidades ancestrais de força extraordinária e difícil captura."
}

__export__.elementos_magicos = { "Ar", "Fogo", "Terra", "Luz", "Escuridão", "Água" } -- Magic Rampage kkkkkkkk




return __export__
