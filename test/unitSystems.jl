@testset "Test unit systems" begin

	@testset "unit system dispatch" begin
		@test getUnitSystemModule(UnitlessSystem()) == Unitless
		@test getUnitSystemModule(UnitfullSystem()) == Unitfull
		@test getUnitSystemModule(UnitlessSystem) == Unitless
		@test getUnitSystemModule(UnitfullSystem) == Unitfull
		@test getUnitSystemModule(getUnitSystem(1.)) == Unitless
		@test getUnitSystemModule(getUnitSystem(1. * u"m")) == Unitfull
	end

	@testset "test equivalence between property access and direct module access" begin
		ul = UnitlessSystem()
		uf = UnitfullSystem()

		@test ul.c == Unitless.c
		@test ul.h == Unitless.h
		@test ul.G == Unitless.G
		@test uf.c == Unitfull.c
		@test uf.h == Unitfull.h
		@test uf.G == Unitfull.G
	end

	@testset "unitless values are the stripped S.I. unitfull values" begin
		@test Unitless.c_0 == ustrip(Unitfull.c_0)
		@test Unitless.M☉ == ustrip(Unitfull.M☉)
	end

end
