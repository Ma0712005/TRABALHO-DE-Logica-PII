algoritmo "Controle de Estoque"
// TP 3.2 - Gestão de Negócios
// Funcionalidades: incluir, alterar, excluir, listar, buscar, relatório de estoque baixo
// Capacidade: 100 produtos

var
   codigo : vetor[1..100] de inteiro
   descricao : vetor[1..100] de caractere
   quantidade : vetor[1..100] de inteiro
   preco : vetor[1..100] de real
   totalProdutos : inteiro
   opcao : inteiro

procedimento incluir()
var
   cod, qtd : inteiro
   desc : caractere
   prec : real
   i : inteiro
   existe : logico
inicio
   se totalProdutos = 100 entao
      escreval("ERRO: Capacidade máxima de 100 produtos atingida!")
   senao
      escreval("--- INCLUIR PRODUTO ---")
      escreva("Código: ")
      leia(cod)

      // Verifica se código já existe
      existe := falso
      para i de 1 ate totalProdutos faca
         se codigo[i] = cod entao
            existe := verdadeiro
         fimse
      fimpara

      se existe entao
         escreval("ERRO: Já existe um produto com este código!")
      senao
         escreva("Descrição: ")
         leia(desc)
         escreva("Quantidade: ")
         leia(qtd)
         se qtd < 0 entao
            escreval("ERRO: Quantidade não pode ser negativa!")
            retorne
         fimse
         escreva("Preço unitário: Kz ")
         leia(prec)
         se prec < 0 entao
            escreval("ERRO: Preço não pode ser negativo!")
            retorne
         fimse

         totalProdutos := totalProdutos + 1
         codigo[totalProdutos] := cod
         descricao[totalProdutos] := desc
         quantidade[totalProdutos] := qtd
         preco[totalProdutos] := prec
         escreval("Produto incluído com sucesso!")
      fimse
   fimse
fimprocedimento

procedimento alterar()
var
   cod, idx, novaQtd : inteiro
   novaDesc : caractere
   novoPreco : real
   i : inteiro
   encontrado : logico
   resp : caractere
inicio
   se totalProdutos = 0 entao
      escreval("Nenhum produto cadastrado.")
      retorne
   fimse

   escreval("--- ALTERAR PRODUTO ---")
   escreva("Código do produto a alterar: ")
   leia(cod)

   encontrado := falso
   idx := 1
   para i de 1 ate totalProdutos faca
      se codigo[i] = cod entao
         encontrado := verdadeiro
         idx := i
      fimse
   fimpara

   se nao encontrado entao
      escreval("Produto não encontrado!")
      retorne
   fimse

   escreval("Produto atual: ", descricao[idx])
   escreval("Quantidade: ", quantidade[idx], " | Preço: Kz ", preco[idx]:2:2)
   escreval("Deixe em branco para manter o valor atual.")

   escreva("Nova descrição (", descricao[idx], "): ")
   leia(novaDesc)
   se novaDesc <> "" entao
      descricao[idx] := novaDesc
   fimse

   escreva("Nova quantidade (", quantidade[idx], "): ")
   leia(resp)  // lê como caractere para permitir vazio
   se resp <> "" entao
      novaQtd := inteiro(resp)
      se novaQtd >= 0 entao
         quantidade[idx] := novaQtd
      senao
         escreval("Quantidade negativa ignorada.")
      fimse
   fimse

   escreva("Novo preço (R$ ", preco[idx]:2:2, "): ")
   leia(resp)
   se resp <> "" entao
      novoPreco := real(resp)
      se novoPreco >= 0 entao
         preco[idx] := novoPreco
      senao
         escreval("Preço negativo ignorado.")
      fimse
   fimse

   escreval("Produto alterado com sucesso!")
fimprocedimento

procedimento excluir()
var
   cod, i, pos : inteiro
   encontrado : logico
   confirmacao : caractere
inicio
   se totalProdutos = 0 entao
      escreval("Nenhum produto cadastrado.")
      retorne
   fimse

   escreval("--- EXCLUIR PRODUTO ---")
   escreva("Código do produto a excluir: ")
   leia(cod)

   encontrado := falso
   pos := 1
   para i de 1 ate totalProdutos faca
      se codigo[i] = cod entao
         encontrado := verdadeiro
         pos := i
      fimse
   fimpara

   se nao encontrado entao
      escreval("Produto não encontrado!")
      retorne
   fimse

   escreval("Produto: ", descricao[pos], " (código ", codigo[pos], ")")
   escreva("Confirma exclusão? (S/N): ")
   leia(confirmacao)
   se (confirmacao <> "S") e (confirmacao <> "s") entao
      escreval("Exclusão cancelada.")
      retorne
   fimse

   // Substitui pelo último produto (para não deixar buraco)
   se pos <> totalProdutos entao
      codigo[pos] := codigo[totalProdutos]
      descricao[pos] := descricao[totalProdutos]
      quantidade[pos] := quantidade[totalProdutos]
      preco[pos] := preco[totalProdutos]
   fimse
   totalProdutos := totalProdutos - 1
   escreval("Produto excluído com sucesso!")
fimprocedimento

procedimento listar()
var
   i : inteiro
inicio
   se totalProdutos = 0 entao
      escreval("Nenhum produto cadastrado.")
      retorne
   fimse

   escreval("--- LISTA DE PRODUTOS ---")
   escreval("Código | Descrição                     | Quantidade | Preço Unitário")
   escreval("----------------------------------------------------------------------")
   para i de 1 ate totalProdutos faca
      escreval(codigo[i]:6, " | ", copia(descricao[i] + "                         ", 1, 30), " | ", quantidade[i]:10, " | R$ ", preco[i]:8:2)
   fimpara
   escreval("Total de produtos: ", totalProdutos)
fimprocedimento

procedimento buscar()
var
   cod, i : inteiro
   encontrado : logico
inicio
   se totalProdutos = 0 entao
      escreval("Nenhum produto cadastrado.")
      retorne
   fimse

   escreval("--- BUSCAR PRODUTO POR CÓDIGO ---")
   escreva("Código: ")
   leia(cod)

   encontrado := falso
   para i de 1 ate totalProdutos faca
      se codigo[i] = cod entao
         encontrado := verdadeiro
         escreval("PRODUTO ENCONTRADO:")
         escreval("Código      : ", codigo[i])
         escreval("Descrição   : ", descricao[i])
         escreval("Quantidade  : ", quantidade[i])
         escreval("Preço unitário: Kz ", preco[i]:2:2)
         escreval("Valor total em estoque: Kz ", quantidade[i] * preco[i]:2:2)
      fimse
   fimpara

   se nao encontrado entao
      escreval("Produto não encontrado!")
   fimse
fimprocedimento

procedimento relatorioEstoqueBaixo()
var
   limite, i : inteiro
   encontrados : inteiro
inicio
   se totalProdutos = 0 entao
      escreval("Nenhum produto cadastrado.")
      retorne
   fimse

   escreval("--- RELATÓRIO DE ESTOQUE BAIXO ---")
   escreva("Informe a quantidade mínima (estoque baixo se <= este valor): ")
   leia(limite)
   se limite < 0 entao
      escreval("Limite não pode ser negativo.")
      retorne
   fimse

   encontrados := 0
   escreval("Código | Descrição                     | Quantidade | Preço Unitário")
   escreval("----------------------------------------------------------------------")
   para i de 1 ate totalProdutos faca
      se quantidade[i] <= limite entao
         escreval(codigo[i]:6, " | ", copia(descricao[i] + "                         ", 1, 30), " | ", quantidade[i]:10, " | R$ ", preco[i]:8:2)
         encontrados := encontrados + 1
      fimse
   fimpara

   se encontrados = 0 entao
      escreval("Nenhum produto com quantidade <= ", limite)
   senao
      escreval("Produtos com estoque baixo: ", encontrados)
   fimse
fimprocedimento

inicio
   totalProdutos := 0
   opcao := -1

   enquanto opcao <> 0 faca
      escreval("")
      escreval("==================================================")
      escreval("              CONTROLE DE ESTOQUE")
      escreval("==================================================")
      escreval("1 - Incluir produto")
      escreval("2 - Alterar produto")
      escreval("3 - Excluir produto")
      escreval("4 - Listar todos os produtos")
      escreval("5 - Buscar produto por código")
      escreval("6 - Relatório de estoque baixo")
      escreval("0 - Sair")
      escreval("==================================================")
      escreva("Escolha uma opção: ")
      leia(opcao)

      escolha opcao
         caso 1
            incluir()
         caso 2
            alterar()
         caso 3
            excluir()
         caso 4
            listar()
         caso 5
            buscar()
         caso 6
            relatorioEstoqueBaixo()
         caso 0
            escreval("Encerrando o sistema...")
         outrocaso
            escreval("Opção inválida! Tente novamente.")
      fimescolha
   fimenquanto
fimalgoritmo