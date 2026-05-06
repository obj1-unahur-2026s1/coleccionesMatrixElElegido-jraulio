object neo {
    var energia = 100

    method saltar() {
      energia = energia * 0.5
    }

    method vitalidad() {
      return energia * 0.1
    }

    method esElegido() {
      return true 
    }

    method subirALaNave() {
      nave.subirA(self)
    }
    
}

object morfeo {
    var vitalidad = 8
    var estaCansado = false

    method saltar() {
      vitalidad = (vitalidad - 1).max(0)
      estaCansado = not estaCansado
    }

    method esElegido() {
      return false
    }

    method vitalidad() {
      return vitalidad
    }

    
    method subirALaNave() {
      nave.subirA(self)
    }
}

object triniti {

    method vitalidad() {
      return 0
    }

    method esElegido() {
      return false
    }

    method saltar() {
        //no hace nada
    }

    
    method subirALaNave() {
      nave.subirA(self)
    }
}

object nave {

  const property pasajeros = [neo, morfeo, triniti] // si es constante es get
  
  method subirA(pasajero) {
    if (self.estaEnLaNave(pasajero)){
        self.error("el pasajero ya esta en la nave")
    }
    pasajeros.add(pasajero)
  }

  method bajarA(pasajero) {
    if(not self.estaEnLaNave(pasajero)){
        self.error("el pasajero no esta en la nave")
    }
    pasajeros.remove(pasajero)
  }

  method estaEnLaNave(pasajero) {
    return pasajeros.contains(pasajero)
  }

  method elDeMayorVitalidad() {
    return pasajeros.max({p => p.vitalidad()})
  }

  method estaElElegido() {
    return pasajeros.any({p => p.esElegido()})
  }

  method cantidadDePasajeros() {
    return pasajeros.size()
  }

  method chocar() {
    pasajeros.forEach({p => p.saltar()})
    pasajeros.clear()
    //pasajeros.forEach({p => self.bajarA(p)})
  }

  method acelerar() {
    //if forEach(p => p.esElegido()){
    //    p.saltar()
    //}
    self.losQueNoSonElElegido().forEach({p => p.saltar()})

  }

  method losQueNoSonElElegido() {
    return pasajeros.filter({p => !p.esElegido()})
  }
}