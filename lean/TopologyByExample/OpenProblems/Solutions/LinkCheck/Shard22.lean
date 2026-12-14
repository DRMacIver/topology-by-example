/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Forcing.Bridge.Basic
import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
import TopologyByExample.OpenProblems.FrontierMined.CWComplexes
import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.OpenProblems.FrontierMined.Domains
import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
import TopologyByExample.OpenProblems.FrontierMined.Implications
import TopologyByExample.OpenProblems.FrontierMined.NamedABC
import TopologyByExample.OpenProblems.FrontierMined.NamedDEF
import TopologyByExample.OpenProblems.FrontierMined.NamedRS
import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.SelectionAndReals
import TopologyByExample.OpenProblems.Solutions.BingConeSolutions
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessContinuumSequentialFan
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval
import TopologyByExample.OpenProblems.Solutions.FewerThanContinuumDisconnected
import TopologyByExample.OpenProblems.Solutions.FrontierRemainder
import TopologyByExample.OpenProblems.Solutions.IncidenceSums
import TopologyByExample.OpenProblems.Solutions.OrderedRigidity
import TopologyByExample.OpenProblems.Solutions.RationalPowerdomain
import TopologyByExample.OpenProblems.Solutions.RealcompactBetaBouquet
import TopologyByExample.OpenProblems.Solutions.RigidDispersion
import TopologyByExample.OpenProblems.Solutions.SigmaGroup.SigmaCases
import TopologyByExample.OpenProblems.Solutions.TbeOp0155
import TopologyByExample.OpenProblems.Solutions.TbeOp0326
import TopologyByExample.OpenProblems.Solutions.TbeOp0596
import TopologyByExample.OpenProblems.Solutions.TbeOp0843
import TopologyByExample.OpenProblems.Solutions.TbeOp0864
import TopologyByExample.OpenProblems.Solutions.TbeOp3028
import TopologyByExample.OpenProblems.Solutions.TbeOp3817
import TopologyByExample.OpenProblems.Solutions.TbeOp4624
import TopologyByExample.OpenProblems.Solutions.TbeOp4796
import TopologyByExample.OpenProblems.Solutions.TbeOp4919
import TopologyByExample.OpenProblems.Solutions.TbeOp4983
import TopologyByExample.OpenProblems.Solutions.TbeOp4994
import TopologyByExample.OpenProblems.Solutions.TbeOp5064.Grid
import TopologyByExample.OpenProblems.Solutions.TbeOp5164
import TopologyByExample.OpenProblems.Solutions.TbeOp5300
import TopologyByExample.OpenProblems.Solutions.TbeOp5317
import TopologyByExample.OpenProblems.Solutions.TbeOp5417
import TopologyByExample.OpenProblems.Solutions.TbeOp5431
import TopologyByExample.OpenProblems.Solutions.TbeOp5477
import TopologyByExample.OpenProblems.Solutions.TbeOp5503
import TopologyByExample.OpenProblems.Solutions.TbeOp5584
import TopologyByExample.OpenProblems.Solutions.TbeOp5599
import TopologyByExample.OpenProblems.Solutions.TbeOp5720
import TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree
import TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Crowded
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Obstructions
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single
import TopologyByExample.OpenProblems.Solutions.TbeOp6663.PunctureCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational
import TopologyByExample.OpenProblems.Solutions.TbeOp6680
import TopologyByExample.OpenProblems.Solutions.TbeOp6680.Integers
import TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant
import TopologyByExample.OpenProblems.Solutions.TbeOp6698.Cells
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists
import TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star
import TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi
import TopologyByExample.OpenProblems.Solutions.UncountableIncidence
import TopologyByExample.OpenProblems.TkachukCpOpenProblems
meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Open-problem solution records against their statements (shard 22)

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

-- TBE-OP-0155 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CompactIteratedCpLindelofImpliesCorson) ∨ (¬ TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CompactIteratedCpLindelofImpliesCorson) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CompactIteratedCpLindelofImpliesCorson)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CompactIteratedCpLindelofImpliesCorson))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0155.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0155.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0155.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0155.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0155.disproved

-- TBE-OP-0596 (disproved)
example : ¬ TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlH06InfiniteHomogCompactZeroDimHomeoFPP := TopologyByExample.OpenProblems.Solutions.TbeOp0596.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0596.disproved

-- TBE-OP-0843 (proved)
example : TopologyByExample.OpenProblems.TkachukCpOpenProblems.DoubleCpHomeoPreservesCountability := TopologyByExample.OpenProblems.Solutions.TbeOp0843.countability
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0843.countability

-- TBE-OP-0864 (disproved)
example : ¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.CountablyCompactTychonoffClosedInCountablyCompactGroup := TopologyByExample.OpenProblems.Solutions.TbeOp0864.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0864.disproved

-- TBE-OP-10133 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10133 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op10133
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op10133

-- TBE-OP-10238 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10238 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op10238
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op10238

-- TBE-OP-10251 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10251 := TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op10251
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op10251

-- TBE-OP-10297 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10297 := TopologyByExample.OpenProblems.Solutions.RealcompactBetaBouquet.op10297
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RealcompactBetaBouquet.op10297

-- TBE-OP-10405 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10405 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Obstructions.op10405
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Obstructions.op10405

-- TBE-OP-10698 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10698 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op10698
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op10698

-- TBE-OP-10762 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10762 := TopologyByExample.OpenProblems.Solutions.TbeOp6663.op10762
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6663.op10762

-- TBE-OP-11048 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11048 := TopologyByExample.OpenProblems.Solutions.BingCone.op11048
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.BingCone.op11048

-- TBE-OP-11057 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11057 := TopologyByExample.OpenProblems.Solutions.TbeOp6663.op11057
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6663.op11057

-- TBE-OP-1930 (proved)
example : TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At528ZfcParaCountablyTightNonCountablyTightSquare := TopologyByExample.OpenProblems.Solutions.TbeOp0326.paratopological
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0326.paratopological

-- TBE-OP-2828 (disproved)
example : ¬ TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.ComfortVanMillFreeCountablyCompactAbelianGroupClosed := TopologyByExample.OpenProblems.Solutions.TbeOp0864.not_freeClosed
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0864.not_freeClosed

-- TBE-OP-3028 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.SelectionAndReals.CHImpliesGammaSubgroupOfIntPowNatOfCardC) ∨ (¬ TopologyByExample.OpenProblems.SelectionAndReals.CHImpliesGammaSubgroupOfIntPowNatOfCardC) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.SelectionAndReals.CHImpliesGammaSubgroupOfIntPowNatOfCardC)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.SelectionAndReals.CHImpliesGammaSubgroupOfIntPowNatOfCardC))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3028.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3028.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp3028.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp3028.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3028.proved

-- TBE-OP-3817 (disproved)
example : ¬ TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.LawsonMisloveCompactCoreCompactSameLDomainClass := TopologyByExample.OpenProblems.Solutions.TbeOp3817.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3817.disproved

-- TBE-OP-4624 (disproved)
example : ¬ TopologyByExample.OpenProblems.QagtPartQ1.FedorchukCountableGameRankImpliesSMCSpace := TopologyByExample.OpenProblems.Solutions.TbeOp4624.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4624.disproved

-- TBE-OP-4796 (proved)
example : TopologyByExample.OpenProblems.QagtPartQ2.GeorgiouConvergentSequenceCompactOpenDiffers := TopologyByExample.OpenProblems.Solutions.TbeOp4796.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4796.proved

-- TBE-OP-4919 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.SharpnessPolishLocallyCompactNonCompactNotFppNoLc := TopologyByExample.OpenProblems.Solutions.TbeOp4919.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4919.disproved

-- TBE-OP-4983 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.CompactConnectedCwComplexesRowMUA3x022NotAsphericalAndNotHomogeneousAndNoH52F309 := TopologyByExample.OpenProblems.Solutions.TbeOp4983.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4983.proved

-- TBE-OP-4994 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.CompactConnectedCwComplexesRowMUA3x033NotTorsionFreeFundamentalGroupAndNoHFD997C := TopologyByExample.OpenProblems.Solutions.TbeOp4994.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4994.proved

-- TBE-OP-5009 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA4x014CountableChainConditionAndFirstCountableAndNotH8570DF := TopologyByExample.OpenProblems.Solutions.FrontierRemainder.op5009
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.FrontierRemainder.op5009

-- TBE-OP-5064 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA4x051CompactOpenHomeoGroupAndStronglyLocallyHomoHC5FB9C := TopologyByExample.OpenProblems.Solutions.TbeOp5064.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5064.proved

-- TBE-OP-5129 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.NonHausdorffDomainTheoryRowMUA4x010WellFilteredAndScottAndNotCoreCompactAHAA8FCF := TopologyByExample.OpenProblems.Solutions.RationalPowerdomain.op5129
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RationalPowerdomain.op5129

-- TBE-OP-5164 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x019PerfectlyNormalAndNotSeparableAndLindelofAndNotCompact := TopologyByExample.OpenProblems.Solutions.TbeOp5164.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5164.proved

-- TBE-OP-5300 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA9x179CompletelyRegularAndNotCompletelyNormalAndPathCH8A822F := TopologyByExample.OpenProblems.Solutions.TbeOp5300.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5300.proved

-- TBE-OP-5317 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA8x203T0AndCompletelyNormalAndNotConnectedAndLocallyCHE1A354 := TopologyByExample.OpenProblems.Solutions.TbeOp5317.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5317.proved

-- TBE-OP-5417 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x065PathConnectedAndNowhereLocallyCompactAndNotBihomogeneous := TopologyByExample.OpenProblems.Solutions.TbeOp5417.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5417.proved

-- TBE-OP-5431 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x079NotPathConnectedAndBiconnectedAndFixedPointProperty := TopologyByExample.OpenProblems.Solutions.TbeOp5431.solution
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5431.solution

-- TBE-OP-5477 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x126NotHasIsolatedPointAndNotLinearlyOrderableAndEmbedH3BEF3F := TopologyByExample.OpenProblems.Solutions.TbeOp5477.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5477.proved

-- TBE-OP-5503 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA5x152NotLocallyConnectedAndNotTotallyPathDisconnectedAnH7EB9B5 := TopologyByExample.OpenProblems.Solutions.TbeOp5503.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5503.proved

-- TBE-OP-5584 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchCountablePowerCofiniteNaturalsHasCompactOpenHomeoGroup := TopologyByExample.OpenProblems.Solutions.TbeOp5584.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5584.proved

-- TBE-OP-5599 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchEitherOrHasCountableHomeomorphismGroup := TopologyByExample.OpenProblems.Solutions.TbeOp5599.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5599.disproved

-- TBE-OP-5720 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchRealsContinuumPowerHasAbelianHomeomorphismGroup := TopologyByExample.OpenProblems.Solutions.TbeOp5720.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5720.disproved

-- TBE-OP-6210 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00010110011100101011000 := TopologyByExample.OpenProblems.Solutions.UncountableIncidence.op6210
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.UncountableIncidence.op6210

-- TBE-OP-6645 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00011100001100101000000 := TopologyByExample.OpenProblems.Solutions.IncidenceSums.op6645
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IncidenceSums.op6645

-- TBE-OP-6737 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6737 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6737
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6737

-- TBE-OP-6740 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6740 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6740
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6740

-- TBE-OP-6773 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6773 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op6773
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op6773

-- TBE-OP-6848 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6848 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6848
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6848

-- TBE-OP-6881 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6881 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op6881
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op6881

-- TBE-OP-7008 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7008 := TopologyByExample.OpenProblems.Solutions.TbeOp6698.Cells.op7008
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6698.Cells.op7008

-- TBE-OP-7254 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7254 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7254
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7254

-- TBE-OP-7257 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7257 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7257
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7257

-- TBE-OP-7371 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7371 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7371
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7371

-- TBE-OP-7415 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7415 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7415
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7415

-- TBE-OP-7523 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7523 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7523
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7523

-- TBE-OP-7629 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7629 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op7629
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op7629

-- TBE-OP-7779 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7779 := TopologyByExample.OpenProblems.Solutions.SigmaGroup.op7779
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SigmaGroup.op7779

-- TBE-OP-7934 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7934 := TopologyByExample.OpenProblems.Solutions.TbeOp6680.op7934
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6680.op7934

-- TBE-OP-8046 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8046 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single.op8046
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single.op8046

-- TBE-OP-8226 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8226 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single.op8226
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single.op8226

-- TBE-OP-8351 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8351 := TopologyByExample.OpenProblems.Solutions.SigmaGroup.op8351
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SigmaGroup.op8351

-- TBE-OP-8384 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8384 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval.op8384
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval.op8384

-- TBE-OP-8391 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8391 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op8391
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op8391

-- TBE-OP-8648 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8648 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8648
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8648

-- TBE-OP-8680 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8680 := TopologyByExample.OpenProblems.Solutions.FewerThanContinuumDisconnected.disproved8680
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.FewerThanContinuumDisconnected.disproved8680

-- TBE-OP-8728 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8728 := TopologyByExample.OpenProblems.Solutions.OrderedRigidity.op8728
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.OrderedRigidity.op8728

-- TBE-OP-8786 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8786 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8786
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8786

-- TBE-OP-8814 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8814 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8814
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8814

-- TBE-OP-8846 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8846 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8846
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8846

-- TBE-OP-9059 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9059 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases.op9059
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases.op9059

-- TBE-OP-9107 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9107 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9107
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9107

-- TBE-OP-9150 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9150 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op9150
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op9150

-- TBE-OP-9297 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9297 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessContinuumSequentialFan.op9297
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessContinuumSequentialFan.op9297

-- TBE-OP-9326 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9326 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases.op9326
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases.op9326

-- TBE-OP-9777 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9777 := TopologyByExample.OpenProblems.Solutions.IntegerGroupExamples.op9777
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IntegerGroupExamples.op9777

-- TBE-OP-9830 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9830 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Crowded.op9830
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Crowded.op9830
