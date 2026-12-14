/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Forcing.Bridge.Basic
import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
import TopologyByExample.OpenProblems.FrontierMined.Implications
import TopologyByExample.OpenProblems.FrontierMined.NamedGHI
import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ
import TopologyByExample.OpenProblems.FrontierMined.NamedRS
import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.OpenProblems.SetTheoreticFlagship
import TopologyByExample.OpenProblems.Solutions.FrontierRemainder
import TopologyByExample.OpenProblems.Solutions.IncidenceProfiles
import TopologyByExample.OpenProblems.Solutions.LargeRealcompact
import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Nonseparable
import TopologyByExample.OpenProblems.Solutions.PerfectNormalCcc
import TopologyByExample.OpenProblems.Solutions.RigidDispersion
import TopologyByExample.OpenProblems.Solutions.ScatteredIntervalProperties
import TopologyByExample.OpenProblems.Solutions.SigmaGroup.SigmaCases
import TopologyByExample.OpenProblems.Solutions.TbeOp0026
import TopologyByExample.OpenProblems.Solutions.TbeOp0223.Consequences
import TopologyByExample.OpenProblems.Solutions.TbeOp0381
import TopologyByExample.OpenProblems.Solutions.TbeOp0722
import TopologyByExample.OpenProblems.Solutions.TbeOp1118
import TopologyByExample.OpenProblems.Solutions.TbeOp1477
import TopologyByExample.OpenProblems.Solutions.TbeOp2295
import TopologyByExample.OpenProblems.Solutions.TbeOp3854
import TopologyByExample.OpenProblems.Solutions.TbeOp3883
import TopologyByExample.OpenProblems.Solutions.TbeOp4243
import TopologyByExample.OpenProblems.Solutions.TbeOp4447
import TopologyByExample.OpenProblems.Solutions.TbeOp4922
import TopologyByExample.OpenProblems.Solutions.TbeOp5066
import TopologyByExample.OpenProblems.Solutions.TbeOp5178
import TopologyByExample.OpenProblems.Solutions.TbeOp5403
import TopologyByExample.OpenProblems.Solutions.TbeOp5420
import TopologyByExample.OpenProblems.Solutions.TbeOp5484
import TopologyByExample.OpenProblems.Solutions.TbeOp5637
import TopologyByExample.OpenProblems.Solutions.TbeOp5642
import TopologyByExample.OpenProblems.Solutions.TbeOp5684
import TopologyByExample.OpenProblems.Solutions.TbeOp5698
import TopologyByExample.OpenProblems.Solutions.TbeOp5741
import TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree
import TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single
import TopologyByExample.OpenProblems.Solutions.TbeOp6663
import TopologyByExample.OpenProblems.Solutions.TbeOp6663.PunctureCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup
import TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational
import TopologyByExample.OpenProblems.Solutions.TbeOp6680.Powers
import TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included
import TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaBouquetFacts
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists
import TopologyByExample.OpenProblems.Solutions.TbeOp6720.Small
import TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star
import TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi
import TopologyByExample.OpenProblems.Solutions.TorsionLocalOrbits
import TopologyByExample.OpenProblems.TkachukCpVol4
meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Open-problem solution records against their statements (shard 05)

GENERATED by `tools/gen_open_problem_solution_check.py` from `data/open-problems/solutions/`
and the open-problems catalogue. Do not edit by hand. Each `example` checks that an award's
`lean_declaration` establishes its side of the catalogue statement in a form that side accepts,
and `assert_standard_axioms` that it depends only on the standard axioms.

The generator was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

-- Generated lines are not wrapped.
set_option linter.style.longLine false
-- This validation-only module intentionally exports no named declarations.
set_option linter.privateModule false

-- TBE-OP-0026 (disproved)
example : ¬ TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CpCantorHomeoCpInterval := TopologyByExample.OpenProblems.Solutions.TbeOp0026.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0026.disproved

-- TBE-OP-0223 (proved)
example : TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CpOmegaOnePlusOneMetacompact := TopologyByExample.OpenProblems.Solutions.TbeOp0223.proved0223
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0223.proved0223

-- TBE-OP-0381 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.SetTheoreticFlagship.TallScreenableNormalNonCwn) ∨ (¬ TopologyByExample.OpenProblems.SetTheoreticFlagship.TallScreenableNormalNonCwn) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.SetTheoreticFlagship.TallScreenableNormalNonCwn)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.SetTheoreticFlagship.TallScreenableNormalNonCwn))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0381.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0381.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0381.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0381.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0381.proved

-- TBE-OP-0722 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.PearlTopologyProceedings2.PrajsPropertyOfKelleyProductInterval) ∨ (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings2.PrajsPropertyOfKelleyProductInterval) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.PearlTopologyProceedings2.PrajsPropertyOfKelleyProductInterval)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings2.PrajsPropertyOfKelleyProductInterval))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0722.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0722.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0722.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0722.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0722.disproved

-- TBE-OP-10062 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10062 := TopologyByExample.OpenProblems.Solutions.ForkPowerExamples.op10062
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ForkPowerExamples.op10062

-- TBE-OP-10127 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10127 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op10127
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op10127

-- TBE-OP-10257 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10257 := TopologyByExample.OpenProblems.Solutions.TbeOp6663.op10257
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6663.op10257

-- TBE-OP-10260 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10260 := TopologyByExample.OpenProblems.Solutions.TbeOp6663.op10260
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6663.op10260

-- TBE-OP-10651 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10651 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op10651
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op10651

-- TBE-OP-10691 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10691) ∨ (¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10691) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10691)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10691))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.LargeRealcompact.op10691
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.LargeRealcompact.op10691)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.LargeRealcompact.op10691⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.LargeRealcompact.op10691⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.LargeRealcompact.op10691

-- TBE-OP-1118 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At245LocallyPseudocompactParaIsGroup) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At245LocallyPseudocompactParaIsGroup) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At245LocallyPseudocompactParaIsGroup)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At245LocallyPseudocompactParaIsGroup))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1118.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1118.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1118.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1118.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1118.proved

-- TBE-OP-1479 (disproved)
example : ¬ TopologyByExample.OpenProblems.TkachukCpVol4.CpSurjectionMonotoneSpread := TopologyByExample.OpenProblems.Solutions.TbeOp1479.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1479.disproved

-- TBE-OP-2295 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.QagtPartQ2.TkachukSokolovRealcompactIsLindelof) ∨ (¬ TopologyByExample.OpenProblems.QagtPartQ2.TkachukSokolovRealcompactIsLindelof) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.QagtPartQ2.TkachukSokolovRealcompactIsLindelof)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.QagtPartQ2.TkachukSokolovRealcompactIsLindelof))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2295.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2295.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp2295.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp2295.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2295.disproved

-- TBE-OP-3854 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.RecentProgress2.MartinReedScottDomainGDeltaMaximalNoMeasurement) ∨ (¬ TopologyByExample.OpenProblems.RecentProgress2.MartinReedScottDomainGDeltaMaximalNoMeasurement) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.RecentProgress2.MartinReedScottDomainGDeltaMaximalNoMeasurement)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.RecentProgress2.MartinReedScottDomainGDeltaMaximalNoMeasurement))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3854.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3854.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp3854.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp3854.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3854.proved

-- TBE-OP-3883 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.QagtPartQ2.TkachukHereditarilyMonotonicallyRetractableCosmic) ∨ (¬ TopologyByExample.OpenProblems.QagtPartQ2.TkachukHereditarilyMonotonicallyRetractableCosmic) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.QagtPartQ2.TkachukHereditarilyMonotonicallyRetractableCosmic)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.QagtPartQ2.TkachukHereditarilyMonotonicallyRetractableCosmic))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3883.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3883.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp3883.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp3883.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3883.proved

-- TBE-OP-4243 (proved)
example : TopologyByExample.OpenProblems.QagtPartQ2.MegaritisIliadisKWeaklyNDimSpace := TopologyByExample.OpenProblems.Solutions.TbeOp4243.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4243.proved

-- TBE-OP-4447 (disproved)
example : ¬ TopologyByExample.OpenProblems.HoustonAndNadlerContinua.WardFinitePosetFppImpliesUnicoherent := TopologyByExample.OpenProblems.Solutions.TbeOp4447.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4447.disproved

-- TBE-OP-4922 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.ImplicationPolishDispersionPointDimAtMostOne := TopologyByExample.OpenProblems.Solutions.TbeOp4922.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4922.disproved

-- TBE-OP-5008 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA4x013SeparableAndFirstCountableAndNotPerfectlyNormaHE3E3D4 := TopologyByExample.OpenProblems.Solutions.FrontierRemainder.op5008
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.FrontierRemainder.op5008

-- TBE-OP-5066 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x053HomeomorphismFixedPointPropertyAndStronglyLH10B532 := TopologyByExample.OpenProblems.Solutions.TbeOp5066.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5066.proved

-- TBE-OP-5178 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA6x037NormalAndConnectedAndNotPathConnectedAndLocallyH5D0F06 := TopologyByExample.OpenProblems.Solutions.TbeOp5178.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5178.proved

-- TBE-OP-5403 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x051NotLocallyCompactAndSigmaCompactAndRigid := TopologyByExample.OpenProblems.Solutions.TbeOp5403.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5403.proved

-- TBE-OP-5420 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA5x068LocallyConnectedAndLocallyCompactAndNotHasIsolatedH3C675B := TopologyByExample.OpenProblems.Solutions.TbeOp5420.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5420.proved

-- TBE-OP-5484 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA4x133LocallyConnectedAndCompactAndNotFiniteDimensionalAH0DE195 := TopologyByExample.OpenProblems.Solutions.TbeOp5484.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5484.proved

-- TBE-OP-5640 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchIrrationalCoordinatePlaneHasHomogeneous := TopologyByExample.OpenProblems.Solutions.IrrationalPlaneSymmetry.homogeneous
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IrrationalPlaneSymmetry.homogeneous

-- TBE-OP-5642 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchKModifiedHewittCorkscrewHasSecondCountable := TopologyByExample.OpenProblems.Solutions.TbeOp5642.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5642.disproved

-- TBE-OP-5684 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchOmegaOneTailCombHasSeparable := TopologyByExample.OpenProblems.Solutions.TbeOp5684.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5684.proved

-- TBE-OP-5698 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchPseudoArcHasStrongly2Homogeneous := TopologyByExample.OpenProblems.Solutions.TbeOp5698.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5698.disproved

-- TBE-OP-5741 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchRudinDowkerSpaceHasRigid := TopologyByExample.OpenProblems.Solutions.TbeOp5741.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5741.disproved

-- TBE-OP-5743 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchScatteredOmegaOneIntervalHasSequentiallyCompact := TopologyByExample.OpenProblems.Solutions.ScatteredIntervalProperties.sequentially_compact
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ScatteredIntervalProperties.sequentially_compact

-- TBE-OP-6263 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00111110011100001001000 := TopologyByExample.OpenProblems.Solutions.IncidenceProfiles.op6263
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IncidenceProfiles.op6263

-- TBE-OP-6576 (disproved)
example : ¬ TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00001000000111001100000 := TopologyByExample.OpenProblems.Solutions.TorsionLocalOrbits.op6576
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TorsionLocalOrbits.op6576

-- TBE-OP-6694 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6694 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6694
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6694

-- TBE-OP-6732 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6732 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included.op6732
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included.op6732

-- TBE-OP-6874 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6874 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6874
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6874

-- TBE-OP-6883 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6883 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op6883
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op6883

-- TBE-OP-6995 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6995 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op6995
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op6995

-- TBE-OP-7338 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7338 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op7338
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op7338

-- TBE-OP-7390 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7390 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7390
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7390

-- TBE-OP-7424 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7424 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op7424
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op7424

-- TBE-OP-7431 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7431 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7431
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7431

-- TBE-OP-7512 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7512 := TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op7512
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op7512

-- TBE-OP-7582 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7582 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7582
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7582

-- TBE-OP-7604 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7604 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op7604
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op7604

-- TBE-OP-7740 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7740 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op7740
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op7740

-- TBE-OP-7820 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7820 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7820
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7820

-- TBE-OP-7852 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7852)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7852))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.PerfectNormalCcc.op7852⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.PerfectNormalCcc.op7852⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.PerfectNormalCcc.op7852
example : True := (fun _ ↦ trivial) @TopologyByExample.OpenProblems.Solutions.PerfectNormal.models4829

-- TBE-OP-8128 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8128 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op8128
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op8128

-- TBE-OP-8203 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8203 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases.op8203
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases.op8203

-- TBE-OP-8238 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8238 := TopologyByExample.OpenProblems.Solutions.KnasterBetaBouquetExamples.op8238
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.KnasterBetaBouquetExamples.op8238

-- TBE-OP-8395 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8395 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8395
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8395

-- TBE-OP-8496 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8496 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single.op8496
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single.op8496

-- TBE-OP-9024 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9024 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op9024
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op9024

-- TBE-OP-9112 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9112 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op9112
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op9112

-- TBE-OP-9123 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9123 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Small.op9123
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Small.op9123

-- TBE-OP-9138 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9138 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op9138
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op9138

-- TBE-OP-9285 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9285 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op9285
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op9285

-- TBE-OP-9303 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9303 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases.op9303
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases.op9303

-- TBE-OP-9306 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9306 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op9306
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op9306

-- TBE-OP-9316 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9316 := TopologyByExample.OpenProblems.Solutions.SigmaGroup.op9316
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SigmaGroup.op9316

-- TBE-OP-9605 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9605 := TopologyByExample.OpenProblems.Solutions.TbeOp6663.op9605
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6663.op9605

-- TBE-OP-9730 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9730 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9730
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9730
