Algoritmo "sistema de lojas"
// Disciplina   : [Tecnica de linguagem de programação]
// Professor   : José Romário da Conceição Sebastião "Ekuikui" 
// Descrição   : sistema de loja
// Autor(a)    : Grupo nº 4 turma E
// Data atual  : 5/19/2026
Var
   // Vetores para armazenar os produtos
   nome: vetor[1..5] de caractere
   preco: vetor[1..5] de real
   qtd: vetor[1..5] de inteiro

   // Variáveis auxiliares
   opcao, i, cod, qtd_venda: inteiro
   total_venda: real
   continuar: caractere

Inicio
   // Inicializa tudo com zero/vazio
   Para i <- 1 ate 5 faca
      nome[i] <- ""
      preco[i] <- 0
      qtd[i] <- 0
   Fimpara

   Repita
      Limpatela
      Escreval("================ SISTEMA DE LOJA ================")
      Escreval("1 - Cadastrar 10 Produtos")
      Escreval("2 - Listar Produtos")
      Escreval("3 - Consultar Estoque")
      Escreval("4 - Realizar Venda")
      Escreval("5 - Sair")
      Escreval("================================================")
      Escreva("Escolha uma opção: ")
      Leia(opcao)

      Escolha opcao
      Caso 1
         // Ler 5 produtos
         Limpatela
         Escreval("--- CADASTRO DE PRODUTOS ---")
         Para i <- 1 ate 5 faca
            Escreval("Produto ", i)
            Escreva("Nome: ")
            Leia(nome[i])
            Escreva("Preço: R$ ")
            Leia(preco[i])
            Escreva("Quantidade em estoque: ")
            Leia(qtd[i])
            Escreval("")
         Fimpara
         Escreval("Cadastro concluído! Pressione Enter para voltar.")
         Leia(continuar)

      Caso 2
         // Listar produtos
         Limpatela
         Escreval("--- LISTA DE PRODUTOS ---")
         Escreval("Cod | Produto | Preço | Qtd")
         Escreval("----------------------------------------")
         Para i <- 1 ate 5 faca
            Se nome[i] <> "" entao
               Escreval(i, " | ", nome[i], " | R$ ", preco[i]:8:2, " | ", qtd[i])
            Senao
               Escreval(i, " | Vazio")
            Fimse
         Fimpara
         Escreval("Pressione Enter para voltar.")
         Leia(continuar)

      Caso 3
         // Consultar estoque de um produto
         Limpatela
         Escreval("--- CONSULTAR ESTOQUE ---")
         Escreva("Digite o código do produto [1-10]: ")
         Leia(cod)

         Se (cod >= 1) e (cod <= 5) entao
            Se nome[cod] <> "" entao
               Escreval("Produto: ", nome[cod])
               Escreval("Preço: R$ ", preco[cod]:8:2)
               Escreval("Quantidade em estoque: ", qtd[cod])
            Senao
               Escreval("Produto não cadastrado!")
            Fimse
         Senao
            Escreval("Código inválido!")
         Fimse
         Escreval("Pressione Enter para voltar.")
         Leia(continuar)

      Caso 4
         // Realizar venda
         Limpatela
         Escreval("--- REALIZAR VENDA ---")
         Escreva("Digite o código do produto [1-10]: ")
         Leia(cod)

         Se (cod >= 1) e (cod <= 5) entao
            Se nome[cod] <> "" entao
               Escreval("Produto: ", nome[cod])
               Escreval("Estoque disponível: ", qtd[cod])
               Escreva("Quantidade para vender: ")
               Leia(qtd_venda)

               Se qtd_venda <= qtd[cod] entao
                  total_venda <- qtd_venda * preco[cod]
                  qtd[cod] <- qtd[cod] - qtd_venda
                  Escreval("")
                  Escreval("VENDA REALIZADA!")
                  Escreval("Produto: ", nome[cod])
                  Escreval("Quantidade: ", qtd_venda)
                  Escreval("Total: R$ ", total_venda:8:2)
                  Escreval("Estoque restante: ", qtd[cod])
               Senao
                  Escreval("Estoque insuficiente!")
               Fimse
            Senao
               Escreval("Produto não cadastrado!")
            Fimse
         Senao
            Escreval("Código inválido!")
         Fimse
         Escreval("Pressione Enter para voltar.")
         Leia(continuar)

      Caso 5
         Escreval("Saindo do sistema...")

      Outrocaso
         Escreval("Opção inválida!")
         Escreval("Pressione Enter para voltar.")
         Leia(continuar)
      Fimescolha

   Ate opcao = 5

Fimalgoritmo