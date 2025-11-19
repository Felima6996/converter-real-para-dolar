.data
  escreva00: .asciiz "Digite o valor inteiro em reais: "
  escreva01: .asciiz "A conversao para o dolar eh: "
.text
.globl main
main:
  # imprimir prompt para reais
  li   $v0, 4
  la   $a0, escreva00
  syscall

  # ler inteiro (em reais)
  li   $v0, 5
  syscall
  move $t0, $v0        # $t0 ? valor em reais

  # converter para dólares: valor_reais / 5,322
  li   $t1, 5322       # armazenamos 5322 (correspondente a 5,322 *1000)
  mul  $t2, $t0, 1000  # $t2 ? valor_reais * 1000
  div  $t2, $t1        # divide: $t2 / 5322
  mflo $t3             # $t3 ? quociente (dólares*1000 truncado)
  # se quiser mostrar com parte decimal, podemos tratar os últimos 3 dígitos como decimais

  # imprimir mensagem para conversão
  li   $v0, 4
  la   $a0, escreva01
  syscall

  # imprimir valor convertido (apenas a parte inteira de dólares)
  move $a0, $t3
  li   $v0, 1
  syscall

  # terminar o programa
  li   $v0, 10
  syscall
