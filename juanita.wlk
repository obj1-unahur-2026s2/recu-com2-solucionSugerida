// Aplicaciones

class Aplicacion {
  const property poderDeRetencion //En minutos por sesión
  var duenio
  var usuariosActivosMensuales
  
  method cambiarDuenio(nuevoDuenio) { duenio = nuevoDuenio; nuevoDuenio.adquirirNuevaApp(self) }
  method esInevitable()
  method poderQueOtorgaADuenio(unDuenio) = unDuenio.rentabilidadDeApps() + if (usuariosActivosMensuales > 1000) 100 else 50
  method impactoEnergetico() = poderDeRetencion * 2
  method usarAPersona(persona) { persona.descontarEnergia(self.impactoEnergetico()) }
  method esAdictiva() = self.impactoEnergetico() < duenio.rentabilidadDeApps() * 5
}

class RedSocial inherits Aplicacion {
  const coeficienteDeAdiccion
  
  override method esInevitable() = self.esAdictiva() and poderDeRetencion > 30
  override method esAdictiva() = coeficienteDeAdiccion > 0
  method esMasiva() = usuariosActivosMensuales > 2000 //millones
  
  override method usarAPersona(persona) { 
    super(persona)
    usuariosActivosMensuales += 1
    persona.liberarDopamina(poderDeRetencion * coeficienteDeAdiccion)
  }
}

class HerramientaDeTrabajo inherits Aplicacion {
  override method esInevitable() = true
  override method poderQueOtorgaADuenio(unDuenio) = super(unDuenio) * 1.1
  override method esAdictiva() = super() and poderDeRetencion >= 30

  method establecerUsuariosMensuales(cantidad) { usuariosActivosMensuales = cantidad }
}

// Dueños

object peterMonthiel {
  var poder = 30

  method adquirirNuevaApp(app) { poder += app.poderQueOtorgaADuenio(self) }
  method rentabilidadDeApps() = poder + 10
}

object larryPagina {
  method adquirirNuevaApp(app) { }
  method rentabilidadDeApps() = 20
}

// Juanita

object juanita {
  var porcentajeDeAdiccion = 10 //porcentaje
  var energia = 200
  const aplicaciones = []
  
  method estaFeliz() = self.puedeLevantarLaCabeza() and porcentajeDeAdiccion <= 20

  method liberarDopamina(cantidad) { porcentajeDeAdiccion = 100.min(porcentajeDeAdiccion + cantidad) }
  method descontarEnergia(cantidad) { energia = 0.max(energia - cantidad) }

  method abrirApp(app) { app.usarAPersona(self) }
  method instalarApps(coleccionDeApps) { aplicaciones.addAll(coleccionDeApps) }
  method serNPCPorUnRato() { aplicaciones.forEach({ app => self.abrirApp(app) }) }
  
  method puedeLevantarLaCabeza() = aplicaciones.all({ app => not app.esInevitable() })
  method listaDeImpactosEnergeticos() = aplicaciones.map({ app => app.impactoEnergetico() })
  method maximoImpactoEnergetico() = self.listaDeImpactosEnergeticos().max()
  method impactoEnergeticoTotal() = self.listaDeImpactosEnergeticos().sum()
  method appsConMasRetencionQueValor(valor) = aplicaciones.filter({ app => app.poderDeRetencion() > valor })

  //Opcional
  method coeficienteDeSaturacion() = aplicaciones.fold(1, { acum, app => acum * app.impactoEnergetico() })
}