import escuderias.*
import campeonato.*
import neumaticos.*

object verstappen {

 var puntos = 437
 var property vueltasHechasConElMismoNeumatico = 0
 var compuestoRuedas = blando

 method scuderia() = redbull 
 method presupuestoAnual() = 415000000

 method puntos(){
    return puntos
 }

  method ganarCarrera(campeonato) {
    puntos = puntos + 25
  }
  
  method hacerVueltaRapida() {
    if (puntos > 200) {
      puntos = puntos + 1
    }
  }
  
  method hacerVuelta() {
    vueltasHechasConElMismoNeumatico = vueltasHechasConElMismoNeumatico + 1
  }

  method vueltasRestantesConNEumaticoActual() {
    return compuestoRuedas.vueltasRecomendadas() - vueltasHechasConElMismoNeumatico
  }
  
  method rindeParaTemperaturaCarrera(campeonato) {
    return compuestoRuedas.rindeEnTemperatura(campeonato.temperatura())
  }
  
  method irAPits(nuevoCompuesto) {
    compuestoRuedas = nuevoCompuesto
    vueltasHechasConElMismoNeumatico = 0
  }

}

object norris {
  var puntos = 374
  var property vueltasHechasConElMismoNeumatico = 0
  var compuestoRuedas = blando
  
  method scuderia() = mclaren
  method presupuestoAnual() = 285000000

  method puntos(){
    return puntos
 }

  method ganarCarrera(campeonato) {
    puntos = puntos + 25
    const segundoPiloto = campeonato.segundoLugar()
    if (segundoPiloto.scuderia() == self.scuderia()) { 
      segundoPiloto.puntos(segundoPiloto.puntos() + 3)
    }
  }

  method hacerVueltaRapida() {
    if (puntos > 200) {
      puntos = puntos + 1
    }
  }

  method hacerVuelta() {
    vueltasHechasConElMismoNeumatico = vueltasHechasConElMismoNeumatico + 1
  }    

  method vueltasRestantesConNEumaticoActual() {
    return compuestoRuedas.vueltasRecomendadas() - vueltasHechasConElMismoNeumatico
  }

  method rindeParaTemperaturaCarrera(campeonato) {
    return compuestoRuedas.rindeEnTemperatura(campeonato.temperatura())
  }
  
  method irAPits(nuevoCompuesto) {
    compuestoRuedas = nuevoCompuesto    
    vueltasHechasConElMismoNeumatico = 0
  }


}

object sainz {
  var puntos = 241
  var property vueltasHechasConElMismoNeumatico = 0
  var compuestoRuedas = blando
  var property ganoCarreraAnterior = false

  method scuderia() = ferrari
  method presupuestoAnual() = 320000000

  method puntos(){
    return puntos
 }

  method ganarCarrera(campeonato) {
    puntos = puntos + 25
    if (self.ganoCarreraAnterior()) {
      puntos = puntos + 10
    }
    self.ganoCarreraAnterior(true)
  }
  method hacerVueltaRapida() {}

  method hacerVuelta() {
    vueltasHechasConElMismoNeumatico = vueltasHechasConElMismoNeumatico + 1
  }

  method rindeParaTemperaturaCarrera(campeonato) {
    return compuestoRuedas.rindeEnTemperatura(campeonato.temperatura())
  }

  method irAPits(nuevoCompuesto) {
    compuestoRuedas = nuevoCompuesto
    vueltasHechasConElMismoNeumatico = 0
  }  


}

object leclerc {
  var puntos = 356
  var property vueltasHechasConElMismoNeumatico = 0
  var compuestoRuedas = blando
  
  method scuderia() = ferrari
  method presupuestoAnual() = 320000000

  method puntos(){
    return puntos
 }
  
  method ganarCarrera(campeonato) {
    puntos = puntos + 25
    const segundoPiloto = campeonato.segundoLugar()
    segundoPiloto.puntos(segundoPiloto.puntos() - 3)
  }

  method hacerVueltaRapida() {
    puntos += 2
  }

  method hacerVuelta() {
    vueltasHechasConElMismoNeumatico = vueltasHechasConElMismoNeumatico + 1
  }

  method rindeParaTemperaturaCarrera(campeonato) { 
    return compuestoRuedas.rindeEnTemperatura(campeonato.temperatura())
  }

  method irAPits(nuevoCompuesto) {
    compuestoRuedas = nuevoCompuesto
    vueltasHechasConElMismoNeumatico = 0
  }
   
}

object piastri {
  var puntos = 292
  var property vueltasHechasConElMismoNeumatico = 0
  var compuestoRuedas = blando
  method scuderia() = mclaren
  method presupuestoAnual() = 285000000

  method puntos(){
    return puntos
 }

  method puntos(nuevosPuntos) {
    puntos = nuevosPuntos
  }

  method ganarCarrera(campeonato) {
    puntos = puntos + 25
  } 
  
  method hacerVueltaRapida() {}
    
  method hacerVuelta() {
    vueltasHechasConElMismoNeumatico = vueltasHechasConElMismoNeumatico + 1
  }
  
  method rindeParaTemperaturaCarrera(campeonato) {
    return compuestoRuedas.rindeEnTemperatura(campeonato.temperatura())
  }
  
  method irAPits(nuevoCompuesto) {
    compuestoRuedas = nuevoCompuesto
    vueltasHechasConElMismoNeumatico = 0
  }

}