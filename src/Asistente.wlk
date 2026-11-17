import src.errores.NoTieneDineroDisponible.NoTieneDineroDisponibleException
import src.Entrada.Entrada
import src.abonos.*


class Asistente {
    const historialEntradas = []
    var property dineroDisponible
    var abono

    method comprarEntrada(entrada) { 
        if(!self.tieneSuficienteDinero()) { 
            throw new NoTieneDineroDisponibleException() 
        } 
        self.pagarEntrada(entrada.precioFinal()) 
        self.asistirA(entrada) 
    }

    method tieneSuficienteDinero() = dineroDisponible > 0 

    method pagarEntrada(precio) {
        dineroDisponible -= abono.aplicarDescuento(precio)
    }

    method asistirA(entrada) {
        historialEntradas.add(entrada)
    } 

    method entradasDelAnio () {
        return historialEntradas.filter( { entrada => entrada.esDelAnioPasado() } )
    }

    method nombreDeBandas () = historialEntradas.map( { entrada => entrada.nombreDeBanda() } ).asSet()

    method gastosHistoricos() {
        return historialEntradas.map( { entrada => entrada.precioFinal() } ).sum()
    }

    method historialEntradas() = historialEntradas

    method bonificarAbono() {
        abono.bonificar()
    }
}