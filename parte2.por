
    programa {
    funcao inicio() {
        inteiro opcao
        real saldo, valor
        inteiro senha, senhaDigitada, tentativas

        senha = 1234
        saldo = 1000.0
        tentativas = 0
        

        escreva("=== Bem-vindo ao Caixa Eletrônico ===\n")

        enquanto (tentativas < 3) {
            escreva("Digite sua senha: ")
            leia(senhaDigitada)

            se (senhaDigitada == senha) {
                escreva("Acesso permitido!\n")
                enquanto (opcao != 0){
                  escreva("\n=== menu ===\n")
                  escreva("1 - consultar saido\n")
                  escreva("2 - depositar\n")
                  escreva("3 - sacar\n")
                  escreva("0 - sair\n")
                  escreva("escolha uma opcao: ")
                  leia(opcao)
                }
            }
            senao  {
              escreva("Acesso negado,  senha incorreta!\n")
      }
    }
  }
}
