import src.Bandas.Banda.Banda

class BandaTrap inherits Banda {
    var tieneHielo

    override method canon() = super() * self.popularidad()
    override method gastoExtra() = 0
    override method popularidad(){
        var popularidad = 0
        if(tieneHielo) popularidad = 1000
        return popularidad
    }
}