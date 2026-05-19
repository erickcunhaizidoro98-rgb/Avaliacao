algoritmo "conta_energia_solar 2"
// Função: Calcular o valor da fatura de energia elétrica com sistema solar
// Autor: Seu Nome

var
  consumoKWh, geracaoKWh, saldoKWh, valorFaturado : real
  valorKWh, taxaDisponibilidade, totalConta : real
  tipoLigacao : inteiro

inicio

  valorKWh <- 0.85

  // Taxa de disponibilidade (custo de conexão)
  // Monofásico: R$ 30,00 | Bifásico: R$ 50,00 | Trifásico: R$ 100,00
  escreval("--- Custo de Disponibilidade ---")
  escreval("1 - Monofásico (R$ 30,00)")
  escreval("2 - Bifásico (R$ 50,00)")
  escreval("3 - Trifásico (R$ 100,00)")
  escreva("Digite o tipo de ligação do seu imóvel: ")
  leia(tipoLigacao)

  escolha tipoLigacao
    caso 1
      taxaDisponibilidade <- 30.00
    caso 2
      taxaDisponibilidade <- 50.00
    caso 3
      taxaDisponibilidade <- 100.00
    outrocaso
      taxaDisponibilidade <- 0.00
      escreval("Tipo inválido. Assumindo R$ 0,00 para teste.")
  fimescolha


  escreva("Digite a energia consumida no mês (kWh): ")
  leia(consumoKWh)

  escreva("Digite a energia gerada pelo sistema (kWh): ")
  leia(geracaoKWh)

  // 3. Processamento do cálculo
  saldoKWh <- geracaoKWh - consumoKWh

  // Se gerou mais do que consumiu, paga apenas a taxa de disponibilidade
  se (saldoKWh >= 0) entao
    totalConta <- taxaDisponibilidade
    escreval("Você gerou energia suficiente! Sem consumo excedente a pagar.")
  senao
    // Se consumiu mais do que gerou, calcula a diferença
    valorFaturado <- (consumoKWh - geracaoKWh) * valorKWh

    // Total é o valor faturado mais a taxa mínima (prevalece a maior)
    se (valorFaturado > taxaDisponibilidade) entao
      totalConta <- valorFaturado
    senao
      totalConta <- taxaDisponibilidade
    fimse
  fimse

  // 4. Exibição do resultado
  escreval("------------------------------------")
  escreval("RESUMO DA CONTA DE ENERGIA SOLAR")
  escreval("Energia Consumida : ", consumoKWh:4:1, " kWh")
  escreval("Energia Gerada    : ", geracaoKWh:4:1, " kWh")
  escreval("Valor da Tarifa   : R$ ", valorKWh:4:2)
  escreval("Taxa Mínima (rede): R$ ", taxaDisponibilidade:4:2)
  escreval("TOTAL A PAGAR     : R$ ", totalConta:4:2)
  escreval("------------------------------------")

fimalgoritmo


Inicio



Fimalgoritmo