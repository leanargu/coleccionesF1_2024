object blando{
    method vueltasRecomendadas() = 15
    method rindeEnTemperatura(temperatura) {
      return temperatura < 25
    }
}

object medio{
    method vueltasRecomendadas() = 30
    method rindeEnTemperatura(temperatura) {
      return temperatura >= 25 && temperatura < 40
    }   
}

object duro{
    method vueltasRecomendadas() = 45
    method rindeEnTemperatura(temperatura) {
        return temperatura >= 40
    }
}