# ----------------------------------------------------------------------------------------------- #
#
export
	ElectromagneticFineStructureConstant,
	MassQuarkDown,
	MassQuarkUp,
	MassQuarkStrange,
	MassQuarkCharm,
	MassQuarkBottom,
	MassQuarkTop,
	MassMuon,
	MassTau,
	MassPhoton,
	MassNeutralBosonWeakInteraction,
	MassChargedBosonWeakInteraction,
	MassHiggsBoson,
	MassNeutralPion,
	MassChargedPion,
	MassDeltaPlus,
	MassElectron,
	MassProton,
	MassNeutron,
	PlanckMass,
	PlanckEnergy,
	PlanckLength,
	PlanckTime,
	FermiCouplingConstant,
	WeinbergAngle,
	StrongFineStructureConstant,
	GravitationalFineStructureConstant


# ----------------------------------------------------------------------------------------------- #
# 
# mass of fundamental particles (must be exported manually)
# quark masses are scheme dependent; the PDG conventions are stated in the descriptions
@createConstantsForMasses(Particle(1), MassQuarkDown, m_qd, "mass of the down quark [MS-bar, μ = 2 GeV]")
@createConstantsForMasses(Particle(2), MassQuarkUp, m_qu, "mass of the up quark [MS-bar, μ = 2 GeV]")
@createConstantsForMasses(Particle(3), MassQuarkStrange, m_qs, "mass of the strange quark [MS-bar, μ = 2 GeV]")
@createConstantsForMasses(Particle(4), MassQuarkCharm, m_qc, "mass of the charm quark [MS-bar, m̄_c at μ = m̄_c]")
@createConstantsForMasses(Particle(5), MassQuarkBottom, m_qb, "mass of the bottom quark [MS-bar, m̄_b at μ = m̄_b]")
@createConstantsForMasses(Particle(6), MassQuarkTop, m_qt, "mass of the top quark [direct measurements]")
@createConstantsForMasses(Particle(13), MassMuon, m_μ, "mass of the muon")
@createConstantsForMasses(Particle(15), MassTau, m_τ, "mass of the tau")
@createConstantsForMasses(Particle(21), MassGluon, m_g, "mass of the gluon")
@createConstantsForMasses(Particle(22), MassPhoton, m_γ, "mass of the photon")
@createConstantsForMasses(Particle(23), MassNeutralBosonWeakInteraction, m_Z⁰, "mass of the neutral bosons of the weak interaction [Z⁰]")
@createConstantsForMasses(Particle(24), MassChargedBosonWeakInteraction, m_W, "mass of the charged bosons of the weak interaction [W⁺ and W⁻]")
@createConstantsForMasses(Particle(25), MassHiggsBoson, m_H, "mass of the Higgs boson")

# mass of some hadrons
@createConstantsForMasses(Particle(111), MassNeutralPion, m_π⁰, "mass of the π⁰")
@createConstantsForMasses(Particle(211), MassChargedPion, m_πᶜ, "mass of the charged pion [π⁺/π⁻]")
@createConstantsForMasses(Particle(2214), MassDeltaPlus, m_Δ⁺, "mass of the Δ⁺ baryon")

# redefinitions for consistency
const MassElectron = ElectronMass
const MassProton = ProtonMass
const MassNeutron = NeutronMass


# ----------------------------------------------------------------------------------------------- #
# 
# Round the high-precision measurements so uncertainties agree exactly across precisions.
# Converting the full measurement preserves correlations with the underlying constants.
@derived_constant(PlanckMass,
	m_Pl,
	"Planck mass",
	convert(Float64, ustrip(sqrt(big(ħc) / big(G)))),
	convert(BigFloat, ustrip(sqrt(big(ħc) / big(G)))),
	u"kg",
	convert(Measurement{Float64}, ustrip(measurement(BigFloat, PlanckMass))) * u"kg",
	sqrt(measurement(BigFloat, ħc) / measurement(BigFloat, G)),
	"definition"
)

@derived_constant(PlanckEnergy,
	E_Pl,
	"Planck energy",
	convert(Float64, ustrip(sqrt(big(ħ) * big(c_0) ^ 5 / big(G)))),
	convert(BigFloat, ustrip(sqrt(big(ħ) * big(c_0) ^ 5 / big(G)))),
	u"J",
	convert(Measurement{Float64}, ustrip(measurement(BigFloat, PlanckEnergy))) * u"J",
	sqrt(measurement(BigFloat, ħ) * measurement(BigFloat, c_0) ^ 5 / measurement(BigFloat, G)),
	"definition"
)

@derived_constant(PlanckLength,
	ℓ_Pl,
	"Planck length",
	convert(Float64, ustrip( sqrt(big(ħ) * big(G) / big(c_0) ^ 3))),
	convert(BigFloat, ustrip( sqrt(big(ħ) * big(G) / big(c_0) ^ 3))),
	u"m",
	convert(Measurement{Float64}, ustrip(measurement(BigFloat, PlanckLength))) * u"m",
	sqrt(measurement(BigFloat, ħ) * measurement(BigFloat, G) / measurement(BigFloat, c_0) ^ 3),
	"definition"
)

@derived_constant(PlanckTime,
	t_Pl,
	"Planck time",
	convert(Float64,
	ustrip(sqrt(big(ħ) * big(G) / big(c_0) ^ 5))),
	convert(BigFloat, ustrip( sqrt( big(ħ) * big(G) / big(c_0) ^ 5))),
	u"s",
	convert(Measurement{Float64}, ustrip(measurement(BigFloat, PlanckTime))) * u"s",
	sqrt(measurement(BigFloat, ħ) * measurement(BigFloat, G) / measurement(BigFloat, c_0) ^ 5),
	"definition"
)


# ----------------------------------------------------------------------------------------------- #
# 
# CODATA quotes G_F / (ħc)³ = 1.1663787(6) × 10⁻⁵ GeV⁻²; converted here to J⁻² (1 GeV = 1.602176634 × 10⁻¹⁰ J, exact).
@constant(ReducedFermiCouplingConstant,
	G_F0,
	"reduced Fermi coupling constant [G_F / ħ³c³]",
	convert(Float64, big"1.1663787e-5" / big"1.602176634e-10" ^ 2),
	big"1.1663787e-5" / big"1.602176634e-10" ^ 2,
	u"J ^ (-2)",
	convert(Float64, big"0.0000006e-5" / big"1.602176634e-10" ^ 2),
	big"0.0000006e-5" / big"1.602176634e-10" ^ 2,
	"CODATA2022"
)

@derived_constant(FermiCouplingConstant,
	G_F,
	"Fermi coupling constant",
	convert(Float64, ustrip(big(G_F0) * big(ħc) ^ 3)),
	convert(BigFloat, ustrip(big(G_F0) * big(ħc) ^ 3)),
	u"J * m ^ 3",
	convert(Measurement{Float64}, ustrip(u"J * m ^ 3", measurement(BigFloat, FermiCouplingConstant))) * u"J * m ^ 3",
	uconvert(u"J * m ^ 3", measurement(BigFloat, G_F0) * measurement(BigFloat, ħc) ^ 3),
	"definition"
)

# ----------------------------------------------------------------------------------------------- #
# 
@constant(SinWeinbergAngleSquared, 
	sinθW², 
	"sine of the Weinberg Angle squared [on-shell scheme, 1 - m_W² / m_Z²]",
	0.22305,
	BigFloat(22305) / BigFloat(100_000),
	Unitful.NoUnits,
	0.00023,
	BigFloat(23) / BigFloat(100_000),
	"CODATA2022"
)

@derived_constant(WeinbergAngle,
	θ_W,
	"Weinberg angle [on-shell scheme]",
	convert(Float64, ustrip(asin(sqrt(big(sinθW²))))),
	convert(BigFloat, ustrip(asin(sqrt(big(sinθW²))))),
	Unitful.NoUnits,
	asin(sqrt(measurement(Float64(value(big(sinθW²))), Float64(uncertainty(big(sinθW²)))))),
	asin(sqrt(measurement(value(big(sinθW²)), uncertainty(big(sinθW²))))),
	"definition"
)


# ----------------------------------------------------------------------------------------------- #
# 
@constant(StrongFineStructureConstant, 
	α_s, 
	"strong force coupling constant at the Z-boson mass scale [α_s at μ = m_Z]",
	0.1183,
	BigFloat(1183) / BigFloat(10_000), 
	Unitful.NoUnits,
	0.0009,
	BigFloat(9) / BigFloat(10_000),
	"ATLAS2024"
)

# defined with the proton mass, α_G = G m_p² / (ħc); its uncertainty is dominated by G
@derived_constant(GravitationalFineStructureConstant,
	α_G,
	"gravitational interaction fine-structure constant [G m_p² / ħc]",
	convert(Float64, ustrip(NoUnits, big(G) * big(ProtonMass) ^ 2 / big(ħc))),
	convert(BigFloat, ustrip(NoUnits, big(G) * big(ProtonMass) ^ 2 / big(ħc))),
	Unitful.NoUnits,
	convert(Measurement{Float64}, uconvert(NoUnits, measurement(BigFloat, GravitationalFineStructureConstant))),
	uconvert(NoUnits, measurement(BigFloat, G) * measurement(BigFloat, ProtonMass) ^ 2 / measurement(BigFloat, ħc)),
	"definition"
)

const ElectromagneticFineStructureConstant = FineStructureConstant
const α_em = FineStructureConstant


# ----------------------------------------------------------------------------------------------- #