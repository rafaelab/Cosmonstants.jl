@testset "Physics regression" begin

	G = measurement(NewtonianConstantOfGravitation)
	relG = uncertainty(ustrip(G)) / value(ustrip(G))
	relUnc(x) = (m = ustrip(measurement(x)); uncertainty(m) / value(m))

	@testset "Fermi coupling constant" begin
		@test dimension(ReducedFermiCouplingConstant) == dimension(u"J^-2")
		@test dimension(FermiCouplingConstant) == dimension(u"J * m^3")
		@test dimension(measurement(FermiCouplingConstant)) == dimension(u"J * m^3")

		# CODATA 2022: G_F / (ħc)³ = 1.1663787(6) × 10⁻⁵ GeV⁻²
		gf0 = ustrip(u"GeV^-2", measurement(ReducedFermiCouplingConstant))
		@test value(gf0) ≈ 1.1663787e-5 rtol = 1e-12
		@test uncertainty(gf0) ≈ 0.0000006e-5 rtol = 1e-9

		gf = measurement(FermiCouplingConstant) / measurement(DiracConstantTimesSpeedOfLight) ^ 3
		@test ustrip(u"GeV^-2", value(gf)) ≈ 1.1663787e-5 rtol = 1e-12
	end

	@testset "electroweak and strong couplings" begin
		@test float(SinWeinbergAngleSquared) == 0.22305
		@test sin(float(WeinbergAngle)) ^ 2 ≈ 0.22305 rtol = 1e-12
	end

	@testset "gravitational fine-structure constant" begin
		expected = ustrip(NoUnits, NewtonianConstantOfGravitation * ProtonMass ^ 2 / DiracConstantTimesSpeedOfLight)
		@test float(GravitationalFineStructureConstant) ≈ expected rtol = 1e-12
		@test relUnc(GravitationalFineStructureConstant) ≈ relG rtol = 1e-3
	end

	@testset "astrophysical constants" begin
		@test float(SolarRadius) == 6.957e8u"m"
		@test float(EarthRadius) == 6.3781e6u"m"

		@test ustrip(u"kg", float(SolarMass)) ≈ 1.98841e30 rtol = 1e-5
		@test ustrip(u"kg", float(EarthMass)) ≈ 5.97217e24 rtol = 1e-5
		@test relUnc(SolarMass) ≈ relG rtol = 1e-6
		@test relUnc(EarthMass) ≈ relG rtol = 1e-6
		@test float(NewtonianConstantOfGravitation * SolarMass) ≈ float(NominalSolarMassParameter) rtol = 1e-14

		# u = a T⁴ with T = 2.7255(6) K, relative uncertainty 4 δT / T
		@test ustrip(u"J/m^3", float(EnergyDensityCMB)) ≈ 4.1748e-14 rtol = 1e-4
		@test relUnc(EnergyDensityCMB) ≈ 4 * 0.0006 / 2.7255 rtol = 1e-6
	end

	@testset "new derived constants" begin
		@test ustrip(u"K", float(PlanckTemperature)) ≈ 1.416784e32 rtol = 1e-5
		@test relUnc(PlanckTemperature) ≈ relG / 2 rtol = 1e-3

		@test ustrip(u"T", float(SchwingerMagneticField)) ≈ 4.414005e9 rtol = 1e-6
		@test ustrip(u"V/m", float(SchwingerElectricField)) ≈ 1.323285e18 rtol = 1e-6
		@test float(SchwingerElectricField) ≈ float(SchwingerMagneticField * SpeedOfLightInVacuum) rtol = 1e-14

		# CODATA 2022 recommended values
		re = ustrip(u"m", measurement(ClassicalElectronRadius))
		@test value(re) ≈ 2.8179403205e-15 rtol = 1e-10
		@test uncertainty(re) ≈ 0.0000000013e-15 rtol = 0.05
		λC = ustrip(u"m", measurement(ComptonWavelength))
		@test value(λC) ≈ 2.42631023538e-12 rtol = 1e-11
		@test uncertainty(λC) ≈ 0.00000000076e-12 rtol = 0.05

		@test float(ClassicalElectronRadius) ≈ float(FineStructureConstant * ReducedPlanckConstant / (ElectronMass * SpeedOfLightInVacuum)) rtol = 1e-9

		@test ustrip(u"W", float(EddingtonLuminosity)) ≈ 1.25707e31 rtol = 1e-5
		@test relUnc(EddingtonLuminosity) < 1e-8

		@test float(NeutronLifeTime) == 878.4u"s"
	end

	@testset "consistency between precisions" begin
		for constant ∈ (SolarMass, EarthMass, EnergyDensityCMB)
			m64 = ustrip(measurement(constant))
			mBig = ustrip(measurement(BigFloat, constant))
			@test value(m64) == Float64(value(mBig))
			@test uncertainty(m64) == Float64(uncertainty(mBig))
		end
	end

	@testset "references resolve" begin
		@test fullReference(Cosmonstants.pdgReferenceKey()) != "unknown reference"
		@test occursin("iau.org", fullReference("IAU1976"))
		@test occursin("ptac097", fullReference("PDG2022"))
		@test occursin("2031 edition", fullReference("PDG2031"))
		@test fullReference("PDG20311") == "unknown reference"
	end

	# PhysicalConstants.jl inlines the Float64 value into `Base.float`; a computed value would be
	# re-evaluated in BigFloat on every operation. Upstream CODATA constants (e.g. ħ) are excluded.
	@testset "arithmetic does not allocate" begin
		function allocations(constant)
			f = x -> x * constant
			f(1.0)
			return @allocated f(1.0)
		end
		definedHere(constant) = which(Cosmonstants.PhysicalConstants.reference, Tuple{typeof(constant)}).module === Cosmonstants.Constants
		for name ∈ unique(getListOfConstants())
			constant = getfield(Cosmonstants, name)
			definedHere(constant) || continue
			@test allocations(constant) == 0
		end
	end

end
