# ----------------------------------------------------------------------------------------------- #
#
# The dispatch layer (`UnitlessSystem`, `UnitfullSystem`, `getUnitSystem`, …) is provided by UnitToggler.jl.
# Here we only define the namespaces of constants for each unit system and connect them to it.
#
include("unitSystems/Unitfull.jl")
include("unitSystems/Unitless.jl")


# ----------------------------------------------------------------------------------------------- #
#
@inline getUnitSystemModule(::Type{UnitlessSystem}) = Unitless
@inline getUnitSystemModule(::Type{UnitfullSystem}) = Unitfull
@inline getUnitSystemModule(::UnitlessSystem) = Unitless
@inline getUnitSystemModule(::UnitfullSystem) = Unitfull


# forward property access to the corresponding namespace (e.g., `getUnitSystem(x).c_0`)
Base.getproperty(::UnitlessSystem, s::Symbol) = getproperty(Unitless, s)
Base.getproperty(::UnitfullSystem, s::Symbol) = getproperty(Unitfull, s)


# ----------------------------------------------------------------------------------------------- #
