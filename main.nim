{.compile: "point.cpp".}


type
  Point* {.header: "point.hpp",importcpp: "Point".} =  object 
    x : cfloat 
    y : cfloat 

proc newPoint*(x, y: cfloat): Point {.importcpp: "Point(@)", header: "point.hpp" , constructor.}
proc `=destroy`(foo: var Point) {.importcpp: "#.~Point()", header: "point.hpp".}
# proc length*(self:    Point): cfloat {.importcpp: "#->length()", header: "point.hpp".}

when isMainModule:
  var p   = new Point
  p.x = 3.0 
  p.y = 4.0
#   echo p.length()


