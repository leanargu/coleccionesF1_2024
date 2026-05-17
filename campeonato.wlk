import pilotos.*


object campeonato{
    
    const pilotos = [verstappen, leclerc, sainz, norris, piastri]

    var property primerLugar = verstappen
    var property segundoLugar = leclerc
    var property mejorVuelta = verstappen
    var property temperatura = 24

    method registrar(piloto) {
      pilotos.push(piloto)
    }

    method darDeBaja(piloto) {
        pilotos.remove(piloto)
    }

    method pilotos(){
        return pilotos
    }

    method lider() {
      return pilotos.max({piloto => piloto.puntos()})
    }
    method pilotosDestacados() {
        return pilotos.filter({piloto => piloto.puntos() > 300})
    }
    method hayAlgunPilotoDe(escuderia) {
        return pilotos.any({piloto => piloto.scuderia() == escuderia})
    }
    
    method cuantasEscuderiasHay() {
        return pilotos.map({ piloto => piloto.scuderia() }).asSet().size()
    }
    
    method escuderiaConMasPuntos() {
        const escuderias = pilotos.map({ piloto => piloto.scuderia() }).asSet()
        return escuderias.max({ escuderia => pilotos.filter({ piloto => piloto.scuderia() == escuderia }).map({ piloto => piloto.puntos() }).sum() })
    }

    method mejorPiloto(escuderia) {
        return pilotos.filter({ piloto => piloto.scuderia() == escuderia }).max({ piloto => piloto.puntos() })
    }
    
    method pilotosUsandoCompuestoFueraDeRangoPara(temperatura) {
        return pilotos.filter({ piloto => !piloto.rindeParaTemperaturaCarrera({ temperatura => temperatura }) })
    }
    
    method cubiertasPilotosTienenMasDe5VueltasDisponibles() {
        return pilotos.filter({ piloto => piloto.vueltasRestantesConNEumaticoActual() > 5 })
    }
    
    method deltaCampeonato() {
        return self.puntosLider() - self.puntosUltimo()
    }
    
    method puntosLider() {
        return self.lider().puntos()
    }

    method puntosUltimo() {
        return pilotos.min({ piloto => piloto.puntos() }).puntos()
    }

    method esCompetitivo() {
        return self.deltaCampeonato() < 100
    }
}