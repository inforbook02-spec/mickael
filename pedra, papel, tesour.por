programa { inclua biblioteca Util --> u

  funcao inicio() {
    inteiro jogador, pc
    escreva("1-pedra, 2-papel, 3-tesoura: ")
    leia(jogador)

    pc = (u.sorteia(1, 1000) % 3) + 1

    escreva("computador escolheu: ", pc, "\n")

    se (jogador == pc) {
    escreva("empate!")
    } senao se ((jogador == 1 e pc == 3) ou (jogador == 2 e pc == 1) ou (jogador == 3 e pc == 2)) {
      escreva("voce venceu!")
    } senao {
      escreva("computador venceu!")
    }

    }
    
    }
  }
}
