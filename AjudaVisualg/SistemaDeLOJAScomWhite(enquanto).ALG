Algoritmo "sistema de lojas"
// Disciplina   : [Tecnica de linguagem de programação]
// Professor   : José Romário da Conceição Sebastião "Ekuikui" 
// Descrição   : sistema de loja
// Autor(a)    : Grupo nº 4 turma E
// Data atual  : 5/19/2026
Var
    // Vetores para armazenar os dados (suporta até 50 produtos)
    nomes: vetor [1..50] de caractere
    precos: vetor [1..50] de real
    quantidades: vetor [1..50] de inteiro

    // Variáveis de controle e auxiliares
    opcao_menu, opcao_produto, i, qtd_produtos_cadastrados, qtd_venda: inteiro
    total_pagar: real
    encontrado: logico

Inicio
    // Inicialização das variáveis
    qtd_produtos_cadastrados <- 0
    opcao_menu <- 0

    // Loop principal do menu
    Enquanto (opcao_menu <> 6) faca
        LimpaTela
        Escreval("========================================")
        Escreval("       SISTEMA DE GERENCIAMENTO DE LOJA")
        Escreval("========================================")
        Escreval("1 - Cadastrar Produto")
        Escreval("2 - Listar Produtos Cadastrados")
        Escreval("3 - Realizar Venda")
        Escreval("4 - Consultar Estoque (Detalhado)")
        Escreval("5 - Resumo do Estoque")
        Escreval("6 - Sair")
        Escreval("----------------------------------------")
        Escreva("Escolha uma opção: ")
        Leia(opcao_menu)

        Escolha (opcao_menu)
            Caso 1
                // --- CADASTRAR PRODUTO ---
                Se (qtd_produtos_cadastrados < 50) entao
                    qtd_produtos_cadastrados <- qtd_produtos_cadastrados + 1
                    i <- qtd_produtos_cadastrados

                    Escreval("--- Novo Cadastro ---")
                    Escreva("Nome do Produto: ")
                    Leia(nomes[i])

                    Escreva("Preço Unitário: ")
                    Leia(precos[i])

                    Escreva("Quantidade em Estoque: ")
                    Leia(quantidades[i])

                    Escreval("Produto cadastrado com sucesso!")
                Senao
                    Escreval("Erro: Capacidade máxima de produtos atingida (50).")
                FimSe
                Escreval("")
                Escreva("Pressione Enter para continuar...")
                Leia(i) // Pausa simples lendo uma variável qualquer

            Caso 2
                // --- LISTAR PRODUTOS ---
                LimpaTela
                Escreval("--- Lista de Produtos ---")
                Se (qtd_produtos_cadastrados = 0) entao
                    Escreval("Nenhum produto cadastrado.")
                Senao
                    Para i de 1 ate qtd_produtos_cadastrados faca
                        Escreval(i, ". ", nomes[i], " | Preço: R$", precos[i]:5:2, " | Qtd: ", quantidades[i])
                    FimPara
                FimSe
                Escreval("")
                Escreva("Pressione Enter para voltar ao menu...")
                Leia(i)

            Caso 3
                // --- REALIZAR VENDA ---
                LimpaTela
                Se (qtd_produtos_cadastrados = 0) entao
                    Escreval("Não há produtos para vender. Cadastre primeiro.")
                Senao
                    Escreval("--- Realizar Venda ---")
                    Escreval("Produtos disponíveis:")
                    Para i de 1 ate qtd_produtos_cadastrados faca
                        Escreval(i, ". ", nomes[i], " (Estoque: ", quantidades[i], ")")
                    FimPara

                    Escreval("--------------------------------")
                    Escreva("Digite o número do produto para vender: ")
                    Leia(opcao_produto)

                    Se (opcao_produto >= 1) e (opcao_produto <= qtd_produtos_cadastrados) entao
                        Escreva("Digite a quantidade desejada: ")
                        Leia(qtd_venda)

                        Se (qtd_venda > 0) e (qtd_venda <= quantidades[opcao_produto]) entao
                            // Cálculo do total
                            total_pagar <- qtd_venda * precos[opcao_produto]

                            // Baixa no estoque
                            quantidades[opcao_produto] <- quantidades[opcao_produto] - qtd_venda

                            Escreval("--------------------------------")
                            Escreval("VENDA CONFIRMADA!")
                            Escreval("Produto: ", nomes[opcao_produto])
                            Escreval("Quantidade: ", qtd_venda)
                            Escreval("Total a Pagar: R$", total_pagar:5:2)
                            Escreval("--------------------------------")
                        Senao
                            Escreval("Erro: Quantidade inválida ou insuficiente em estoque.")
                        FimSe
                    Senao
                        Escreval("Erro: Código de produto inválido.")
                    FimSe
                FimSe
                Escreval("")
                Escreva("Pressione Enter para voltar ao menu...")
                Leia(i)

            Caso 4
                // --- CONSULTAR ESTOQUE DETALHADO ---
                LimpaTela
                Escreval("--- Consulta de Estoque ---")
                Se (qtd_produtos_cadastrados = 0) entao
                    Escreval("Estoque vazio.")
                Senao
                    Para i de 1 ate qtd_produtos_cadastrados faca
                        Escreval("Produto: ", nomes[i])
                        Escreval("  Preço Unit.: R$", precos[i]:5:2)
                        Escreval("  Em Estoque: ", quantidades[i])
                        Escreval("  Valor Total em Estoque: R$", (precos[i] * quantidades[i]):5:2)
                        Escreval("--------------------------------")
                    FimPara
                FimSe
                Escreval("")
                Escreva("Pressione Enter para voltar ao menu...")
                Leia(i)

            Caso 5
                 // --- RESUMO DO ESTOQUE ---
                 LimpaTela
                 Escreval("--- Resumo Geral ---")
                 Se (qtd_produtos_cadastrados = 0) entao
                    Escreval("Nenhum dado para exibir.")
                 Senao
                    Para i de 1 ate qtd_produtos_cadastrados faca
                         Escreval(nomes[i], ": ", quantidades[i], " un.")
                    FimPara
                 FimSe
                 Escreval("")
                 Escreva("Pressione Enter para voltar ao menu...")
                 Leia(i)

            Caso 6
                Escreval("Saindo do sistema... Obrigado!")

            OutroCaso
                Escreval("Opção inválida! Tente novamente.")
                Escreval("")
                Escreva("Pressione Enter para continuar...")
                Leia(i)
        FimEscolha
    FimEnquanto
Fimalgoritmo