local __export__ = {}
local clear_command = "cls"

if package.config:sub(1, 1) ~= "\\" then
    clear_command = "clear"
    end


function listar_criaturas(lista_de_criaturas)
    for _, criatura in pairs(lista_de_criaturas) do
        os.execute(clear_command)
        criatura:imprimir_detalhes_da_criatura()
        print(
            string.format(
                "Pressione enter para avançar! (%d/%d)", _, #lista_de_criaturas))
        io.read()
        end

end



__export__.listar_criaturas = listar_criaturas

return __export__