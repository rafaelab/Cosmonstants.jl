# ----------------------------------------------------------------------------------------------- #
#
# Mass parameters GM are known far more precisely than G itself.
# The IAU 2015 Resolution B3 nominal values are exact by definition.
@constant(NominalSolarMassParameter,
	GM☉,
	"nominal solar mass parameter",
	1.3271244e20,
	big"1.3271244e20",
	u"m ^ 3 / s ^ 2",
	0.,
	BigFloat(0),
	"IAU2015"
)

@constant(NominalEarthMassParameter,
	GM🜨,
	"nominal terrestrial mass parameter",
	3.986004e14,
	big"3.986004e14",
	u"m ^ 3 / s ^ 2",
	0.,
	BigFloat(0),
	"IAU2015"
)

# Masses follow from M = (GM) / G, so their uncertainty is that of G.
# Rounding the high-precision measurements makes uncertainties agree exactly across precisions.
@eval @derived_constant(SolarMass,
	M☉,
	"mass of the Sun [GM☉ / G]",
	$(convert(Float64, ustrip(u"kg", big(GM☉) / big(G)))),
	convert(BigFloat, ustrip(u"kg", big(GM☉) / big(G))),
	u"kg",
	convert(Measurement{Float64}, ustrip(u"kg", measurement(BigFloat, SolarMass))) * u"kg",
	uconvert(u"kg", measurement(BigFloat, GM☉) / measurement(BigFloat, G)),
	"definition"
)

@eval @derived_constant(EarthMass,
	M🜨,
	"mass of the Earth [GM🜨 / G]",
	$(convert(Float64, ustrip(u"kg", big(GM🜨) / big(G)))),
	convert(BigFloat, ustrip(u"kg", big(GM🜨) / big(G))),
	u"kg",
	convert(Measurement{Float64}, ustrip(u"kg", measurement(BigFloat, EarthMass))) * u"kg",
	uconvert(u"kg", measurement(BigFloat, GM🜨) / measurement(BigFloat, G)),
	"definition"
)

# Eddington luminosity of fully ionised hydrogen, L = 4π G M m_p c / σ_T, for M = M☉.
# Using GM☉ directly avoids the large uncertainty of G; scale linearly with mass.
@eval @derived_constant(EddingtonLuminosity,
	L_Edd,
	"Eddington luminosity for one solar mass [4π GM☉ m_p c / σ_T]",
	$(convert(Float64, ustrip(u"W", 4 * big(π) * big(GM☉) * big(ProtonMass) * big(c_0) / big(ThomsonCrossSection)))),
	convert(BigFloat, ustrip(u"W", 4 * big(π) * big(GM☉) * big(ProtonMass) * big(c_0) / big(ThomsonCrossSection))),
	u"W",
	convert(Measurement{Float64}, ustrip(u"W", measurement(BigFloat, EddingtonLuminosity))) * u"W",
	uconvert(u"W", 4 * big(π) * measurement(BigFloat, GM☉) * measurement(BigFloat, ProtonMass) * measurement(BigFloat, c_0) / measurement(BigFloat, ThomsonCrossSection)),
	"definition"
)


# ----------------------------------------------------------------------------------------------- #
#
# IAU 2015 Resolution B3 nominal radii (exact by definition).
@constant(SolarRadius,
	R☉,
	"nominal solar radius",
	6.957e8,
	big"6.957e8",
	u"m",
	0.,
	BigFloat(0),
	"IAU2015"
)

@constant(EarthRadius,
	R🜨,
	"nominal equatorial radius of the Earth",
	6.3781e6,
	big"6.3781e6",
	u"m",
	0.,
	BigFloat(0),
	"IAU2015"
)


# ----------------------------------------------------------------------------------------------- #
#
@constant(TemperatureCMB,
	T_CMB,
	"temperature of the Cosmic Microwave Background today",
	2.7255,
	big"2.7255",
	u"K",
	0.0006,
	big"0.0006",
	"PDG2022"
)

# blackbody energy density u = a T⁴, with radiation constant a = 4σ / c
@eval @derived_constant(EnergyDensityCMB,
	u_CMB,
	"energy density of the Cosmic Microwave Background today [a T_CMB⁴]",
	$(convert(Float64, ustrip(u"J / m ^ 3", 4 * big(StefanBoltzmannConstant) / big(c_0) * big(T_CMB) ^ 4))),
	convert(BigFloat, ustrip(u"J / m ^ 3", 4 * big(StefanBoltzmannConstant) / big(c_0) * big(T_CMB) ^ 4)),
	u"J / m ^ 3",
	convert(Measurement{Float64}, ustrip(u"J / m ^ 3", measurement(BigFloat, EnergyDensityCMB))) * u"J / m ^ 3",
	uconvert(u"J / m ^ 3", 4 * measurement(BigFloat, StefanBoltzmannConstant) / measurement(BigFloat, c_0) * measurement(BigFloat, T_CMB) ^ 4),
	"definition"
)


# ----------------------------------------------------------------------------------------------- #
