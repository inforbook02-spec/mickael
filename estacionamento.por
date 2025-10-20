programa {
  funcao inicio() {
    inteiro vagas = 5, opcao, i, vagaescolhida
    cadeia placa[5]
    logico ocupado[5]

    // Inicializa as vagas como desocupadas
    para (i = 0; i < vagas; i = i + 1) {
      ocupado[i] = falso
      placa[i] = ""
    }

    enquanto (verdadeiro) {
      escreva("\n=== ESTACIONAMENTO ===\n")
      escreva("1 - Mostrar vagas\n")
      escreva("2 - Estacionar\n")
      escreva("3 - Retirar carro\n")
      escreva("0 - Sair\n")
      escreva("Escolha uma opção: ")
      leia(opcao)


      se (opcao == 1) {
        escreva("\n-- Vagas --\n")
        para (i = 0; i < vagas; i = i + 1) {
          se (ocupado[i]) {
            escreva("Vaga ", i + 1, ": OCUPADA - Placa: ", placa[i], "\n")
          } senao {
            escreva("Vaga ", i + 1, ": LIVRE\n")
          }
        }
      }

      
      senao se (opcao == 2) {
        escreva("\nDigite o número da vaga (1 a ", vagas, "): ")
        leia(vagaescolhida)
        vagaescolhida = vagaescolhida - 1

        se (vagaescolhida >= 0 e vagaescolhida < vagas) {
          se (ocupado[vagaescolhida] == falso) {
            escreva("Digite a placa do carro: ")
            leia(placa[vagaescolhida])
            ocupado[vagaescolhida] = verdadeiro
            escreva("Carro estacionado com sucesso!\n")
          } senao {
            escreva("Essa vaga já está ocupada!\n")
          }
        } senao {
          escreva("Número de vaga inválido!\n")
        }
      }

      
      senao se (opcao == 3) {
        escreva("\nDigite o número da vaga para liberar (1 a ", vagas, "): ")
        leia(vagaescolhida)
        vagaescolhida = vagaescolhida - 1

        se (vagaescolhida >= 0 e vagaescolhida < vagas) {
          se (ocupado[vagaescolhida]) {
            escreva("Carro com placa ", placa[vagaescolhida], " removido.\n")
            ocupado[vagaescolhida] = falso
            placa[vagaescolhida] = ""
          } senao {
            escreva("Essa vaga já está livre!\n")
          }
        } senao {
          escreva("Número de vaga inválido!\n")
        }
      }

      
      senao se (opcao == 0) {
        escreva("\nEncerrando o programa...\n")
        pare
      }

      senao {
        escreva("Opção inválida. Tente novamente.\n")
      }
    }
  }
}
