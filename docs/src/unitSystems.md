# Unit systems

Cosmonstants.jl ships two parallel views of the same constants:

- `Cosmonstants.Unitfull` keeps the `Unitful.jl` units attached.
- `Cosmonstants.Unitless` strips those units and keeps the numerical S.I. values.

Both modules expose the constants under their short aliases (`c_0`, `ħ`, `M☉`, …), plus a few extra shorthands such as `c`, `mₑc²` or `ħcˆ³`.

```julia-repl
julia> Cosmonstants.Unitfull.c_0
SpeedOfLightInVacuum (c_0)
Value                         = 2.99792458e8 m s^-1
Standard uncertainty          = 0.0 m s^-1
Reference                     = CODATA2022

julia> Cosmonstants.Unitless.c_0
2.99792458e8
```


## Switching between them

The dispatch layer (`UnitlessSystem`, `UnitfullSystem`, `getUnitSystem`) comes from [UnitToggler.jl](https://github.com/rafaelab/UnitToggler.jl), which Cosmonstants.jl re-exports; see its [documentation](https://rafaelab.github.io/UnitToggler.jl/) for the details.
Cosmonstants.jl plugs its two modules into it:

- `getUnitSystemModule` returns `Unitless` for `UnitlessSystem` and `Unitfull` for `UnitfullSystem`.
- Properties of a unit system are forwarded to the corresponding module, so `system.c_0` is either `Unitless.c_0` or `Unitfull.c_0`.

```julia-repl
julia> getUnitSystemModule(getUnitSystem(1.0u"K"))
Cosmonstants.Unitfull

julia> getUnitSystem(1.0).c_0
2.99792458e8
```

This lets one method work both with plain numbers and with `Unitful` quantities:

```julia
restEnergy(mass) = mass * getUnitSystem(mass).c^2
```

```julia-repl
julia> restEnergy(1.0)
8.987551787368176e16

julia> restEnergy(1.0u"kg")
8.987551787368176e16 kg m² s⁻²
```
