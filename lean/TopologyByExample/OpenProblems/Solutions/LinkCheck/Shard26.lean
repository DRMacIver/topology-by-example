/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Forcing.Bridge.Basic
import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
import TopologyByExample.OpenProblems.FrontierMined.CWComplexes
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.OpenProblems.FrontierMined.Domains
import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
import TopologyByExample.OpenProblems.FrontierMined.NamedABC
import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ
import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.OpenProblems.RecentProgress3Part2
import TopologyByExample.OpenProblems.Solutions.CWFirstHomology.Wedge
import TopologyByExample.OpenProblems.Solutions.CantorSpikeSweep
import TopologyByExample.OpenProblems.Solutions.ClopenDispersionTreeDimension
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessUltrafilterGroup
import TopologyByExample.OpenProblems.Solutions.LinearlyOrderedDisconnected
import TopologyByExample.OpenProblems.Solutions.PolTypical
import TopologyByExample.OpenProblems.Solutions.RigidDispersion
import TopologyByExample.OpenProblems.Solutions.SequentiallyDiscretePSpace
import TopologyByExample.OpenProblems.Solutions.TbeOp0051
import TopologyByExample.OpenProblems.Solutions.TbeOp0276
import TopologyByExample.OpenProblems.Solutions.TbeOp0306
import TopologyByExample.OpenProblems.Solutions.TbeOp0336
import TopologyByExample.OpenProblems.Solutions.TbeOp0473
import TopologyByExample.OpenProblems.Solutions.TbeOp0648
import TopologyByExample.OpenProblems.Solutions.TbeOp0710
import TopologyByExample.OpenProblems.Solutions.TbeOp0769
import TopologyByExample.OpenProblems.Solutions.TbeOp0928
import TopologyByExample.OpenProblems.Solutions.TbeOp1944
import TopologyByExample.OpenProblems.Solutions.TbeOp2536
import TopologyByExample.OpenProblems.Solutions.TbeOp3784
import TopologyByExample.OpenProblems.Solutions.TbeOp4518
import TopologyByExample.OpenProblems.Solutions.TbeOp4861
import TopologyByExample.OpenProblems.Solutions.TbeOp5023
import TopologyByExample.OpenProblems.Solutions.TbeOp5112
import TopologyByExample.OpenProblems.Solutions.TbeOp5121
import TopologyByExample.OpenProblems.Solutions.TbeOp5162
import TopologyByExample.OpenProblems.Solutions.TbeOp5233
import TopologyByExample.OpenProblems.Solutions.TbeOp5249
import TopologyByExample.OpenProblems.Solutions.TbeOp5378
import TopologyByExample.OpenProblems.Solutions.TbeOp5386
import TopologyByExample.OpenProblems.Solutions.TbeOp5405
import TopologyByExample.OpenProblems.Solutions.TbeOp5534
import TopologyByExample.OpenProblems.Solutions.TbeOp5577
import TopologyByExample.OpenProblems.Solutions.TbeOp5645
import TopologyByExample.OpenProblems.Solutions.TbeOp5693
import TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single
import TopologyByExample.OpenProblems.Solutions.TbeOp6663.PunctureCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup
import TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone
import TopologyByExample.OpenProblems.Solutions.TbeOp6680
import TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded
import TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included
import TopologyByExample.OpenProblems.Solutions.TbeOp6697.Continuum
import TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.LargeFacts
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists
import TopologyByExample.OpenProblems.Solutions.TbeOp6720.Small
import TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star
import TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi
import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.OpenProblems.TkachukCpVol4
import TopologyByExample.OpenProblems.TopologicalGroups
meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Open-problem solution records against their statements (shard 26)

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

-- TBE-OP-0051 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.TopologicalGroups.HartVanMillSingleCountablyCompactGroupNonCCSquare) ∨ (¬ TopologyByExample.OpenProblems.TopologicalGroups.HartVanMillSingleCountablyCompactGroupNonCCSquare) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.TopologicalGroups.HartVanMillSingleCountablyCompactGroupNonCCSquare)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.TopologicalGroups.HartVanMillSingleCountablyCompactGroupNonCCSquare))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0051.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0051.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0051.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0051.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0051.proved

-- TBE-OP-0276 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.BetaNatAndUltrafilters.EveryFinitePosetEmbedsInRkOrder) ∨ (¬ TopologyByExample.OpenProblems.BetaNatAndUltrafilters.EveryFinitePosetEmbedsInRkOrder) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.BetaNatAndUltrafilters.EveryFinitePosetEmbedsInRkOrder)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.BetaNatAndUltrafilters.EveryFinitePosetEmbedsInRkOrder))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0276.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0276.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0276.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0276.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0276.proved

-- TBE-OP-0710 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit2Ch18To37.PrajsPathConnectedHomogeneousUniformlyPathConnected) ∨ (¬ TopologyByExample.OpenProblems.Opit2Ch18To37.PrajsPathConnectedHomogeneousUniformlyPathConnected) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit2Ch18To37.PrajsPathConnectedHomogeneousUniformlyPathConnected)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit2Ch18To37.PrajsPathConnectedHomogeneousUniformlyPathConnected))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0710.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0710.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0710.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0710.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0710.proved

-- TBE-OP-0769 (disproved)
example : ¬ TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.UnionOfTwoProperIdealsGeneratesProperForcing := TopologyByExample.OpenProblems.Solutions.TbeOp0769.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0769.disproved

-- TBE-OP-0851 (proved)
example : TopologyByExample.OpenProblems.TkachukCpVol4.MonotonicallyMonolithicCompactDenseMetrizable := TopologyByExample.OpenProblems.Solutions.TbeOp0648.dense_metrizable_cp
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0648.dense_metrizable_cp

-- TBE-OP-10000 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10000 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessUltrafilterGroup.op10000
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessUltrafilterGroup.op10000

-- TBE-OP-10296 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10296 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Small.op10296
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Small.op10296

-- TBE-OP-1097 (disproved)
example : ¬ TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpCpIrrationalsEmbedsInAnalytic := TopologyByExample.OpenProblems.AnalyticHost.no_iterated_cp_irrationals_host
assert_standard_axioms TopologyByExample.OpenProblems.AnalyticHost.no_iterated_cp_irrationals_host

-- TBE-OP-1507 (disproved)
example : ¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At555ProductOTightnessFormulaGroups := TopologyByExample.OpenProblems.Solutions.TbeOp0473.not_o_tightness_formula
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0473.not_o_tightness_formula

-- TBE-OP-1600 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.HoustonAndNadlerContinua.HeathEveryNonTreeLikeTwoToOneRetractionOrDoubleCover) ∨ (¬ TopologyByExample.OpenProblems.HoustonAndNadlerContinua.HeathEveryNonTreeLikeTwoToOneRetractionOrDoubleCover) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.HoustonAndNadlerContinua.HeathEveryNonTreeLikeTwoToOneRetractionOrDoubleCover)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.HoustonAndNadlerContinua.HeathEveryNonTreeLikeTwoToOneRetractionOrDoubleCover))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0336.not_retraction_or_cover
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0336.not_retraction_or_cover)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0336.not_retraction_or_cover⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0336.not_retraction_or_cover⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0336.not_retraction_or_cover

-- TBE-OP-1655 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis109RogersTreeLikeSubcontinuaHyperspaceFpp) ∨ (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis109RogersTreeLikeSubcontinuaHyperspaceFpp) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis109RogersTreeLikeSubcontinuaHyperspaceFpp)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis109RogersTreeLikeSubcontinuaHyperspaceFpp))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0928.not_lewis
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0928.not_lewis)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0928.not_lewis⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0928.not_lewis⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0928.not_lewis

-- TBE-OP-1944 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.InfiniteAbelianGroupAdmitsPrecompactSequentialTopology) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.InfiniteAbelianGroupAdmitsPrecompactSequentialTopology) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.InfiniteAbelianGroupAdmitsPrecompactSequentialTopology)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.InfiniteAbelianGroupAdmitsPrecompactSequentialTopology))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1944.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1944.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1944.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1944.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1944.proved

-- TBE-OP-2091 (proved)
example : TopologyByExample.OpenProblems.RecentProgress2.PolTorunczykLightMapTypicalRealFunctionZeroDimFiberImages := TopologyByExample.OpenProblems.Solutions.PolTypical.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.PolTypical.proved

-- TBE-OP-2536 (proved)
example : TopologyByExample.OpenProblems.SpmAndArxivSurveys.CaoWijsmanAlwaysStronglyChoquetImpliesCompletelyMetrizable := TopologyByExample.OpenProblems.Solutions.TbeOp2536.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2536.proved

-- TBE-OP-3784 (proved)
example : TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlA20PlumingDegreeCompactNeighborhoodBase := TopologyByExample.OpenProblems.Solutions.TbeOp3784.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3784.proved

-- TBE-OP-4518 (proved)
example : TopologyByExample.OpenProblems.RecentProgress3Part2.GutevNonseparableMetricBallSelection := TopologyByExample.OpenProblems.Solutions.TbeOp4518.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4518.proved

-- TBE-OP-4861 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropsFrontier07RegularAndNotT35AndSeparable := TopologyByExample.OpenProblems.Solutions.TbeOp4861.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4861.proved

-- TBE-OP-4974 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.CompactConnectedCwComplexesRowMUA2x013NotFiniteFundamentalGroupAndFixedPoH8DCB8F := TopologyByExample.OpenProblems.Solutions.ProjectiveWedge.proved4974
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ProjectiveWedge.proved4974

-- TBE-OP-5023 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA2x010NotFinitelyManyOrbitsAndOpenOrbits := TopologyByExample.OpenProblems.Solutions.TbeOp5023.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5023.proved

-- TBE-OP-5112 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x099NotAbelianHomeomorphismGroupAndAdmitsTopoloHF94D1C := TopologyByExample.OpenProblems.Solutions.TbeOp5112.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5112.proved

-- TBE-OP-5121 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.NonHausdorffDomainTheoryRowMUA4x002NotCSpaceAndLocallyCompactAndNotCompacHA6B520 := TopologyByExample.OpenProblems.Solutions.TbeOp5121.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5121.proved

-- TBE-OP-5162 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA5x015T1AndNotCompletelyNormalAndLocallyPathConnectedHFA0ED8 := TopologyByExample.OpenProblems.Solutions.TbeOp5162.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5162.proved

-- TBE-OP-5233 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA6x105RegularAndCompletelyNormalAndLocallyPathConnectHCEED2C := TopologyByExample.OpenProblems.Solutions.TbeOp5233.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5233.proved

-- TBE-OP-5249 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA6x121NotCompletelyRegularAndCompletelyNormalAndConneHD5F89B := TopologyByExample.OpenProblems.Solutions.TbeOp5249.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5249.proved

-- TBE-OP-5378 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x023PathConnectedAndNotHasCountableDispersionSetAndDimHB83742 := TopologyByExample.OpenProblems.Solutions.TbeOp5378.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5378.proved

-- TBE-OP-5386 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x033ContractibleAndNotFixedPointPropertyAndCompact) ∨ (¬ TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x033ContractibleAndNotFixedPointPropertyAndCompact) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x033ContractibleAndNotFixedPointPropertyAndCompact)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x033ContractibleAndNotFixedPointPropertyAndCompact))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp5386.solution
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp5386.solution)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp5386.solution⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp5386.solution⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5386.solution

-- TBE-OP-5405 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x053NotHasCountableDispersionSetAndNowhereLocallyCompaH5DD7D1 := TopologyByExample.OpenProblems.Solutions.TbeOp5405.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5405.proved

-- TBE-OP-5534 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchBaireMetricCHasStronglyLocallyHomogeneous := TopologyByExample.OpenProblems.Solutions.TbeOp5534.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5534.proved

-- TBE-OP-5554 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.FrontierMined.PartialMatchClopenDispersionTreeHasFiniteDimensional) ∨ (¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchClopenDispersionTreeHasFiniteDimensional) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.PartialMatchClopenDispersionTreeHasFiniteDimensional)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchClopenDispersionTreeHasFiniteDimensional))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.ClopenDispersionTreeDimension.proved_5554
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.ClopenDispersionTreeDimension.proved_5554)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.ClopenDispersionTreeDimension.proved_5554⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.ClopenDispersionTreeDimension.proved_5554⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ClopenDispersionTreeDimension.proved_5554

-- TBE-OP-5577 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchConvergingSequenceNonHausdorffHasWellFiltered := TopologyByExample.OpenProblems.Solutions.TbeOp5577.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5577.proved

-- TBE-OP-5645 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchKTopologyHasCompactOpenHomeoGroup := TopologyByExample.OpenProblems.Solutions.TbeOp5645.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5645.disproved

-- TBE-OP-5693 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchOscillatoryPunctiformGraphHasLocallyCompact := TopologyByExample.OpenProblems.Solutions.TbeOp5693.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5693.disproved

-- TBE-OP-6699 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6699 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6699
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6699

-- TBE-OP-6730 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6730 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op6730
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op6730

-- TBE-OP-6851 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6851 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6851
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6851

-- TBE-OP-6943 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6943 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op6943
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op6943

-- TBE-OP-6964 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6964 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op6964
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op6964

-- TBE-OP-7046 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7046 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included.op7046
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included.op7046

-- TBE-OP-7102 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7102 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7102
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7102

-- TBE-OP-7118 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7118 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op7118
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op7118

-- TBE-OP-7165 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7165 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7165
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7165

-- TBE-OP-7237 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7237 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7237
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7237

-- TBE-OP-7345 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7345 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op7345
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op7345

-- TBE-OP-7355 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7355 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op7355
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op7355

-- TBE-OP-7403 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7403 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase.op7403
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase.op7403

-- TBE-OP-7520 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7520 := TopologyByExample.OpenProblems.Solutions.TbeOp6680.op7520
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6680.op7520

-- TBE-OP-7533 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7533 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single.op7533
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single.op7533

-- TBE-OP-7729 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7729 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7729
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7729

-- TBE-OP-7738 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7738 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included.op7738
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included.op7738

-- TBE-OP-7746 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7746 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Continuum.op7746
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Continuum.op7746

-- TBE-OP-7767 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7767 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7767
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7767

-- TBE-OP-7854 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7854 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7854
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7854

-- TBE-OP-7859 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7859 := TopologyByExample.OpenProblems.Solutions.TbeOp6663.op7859
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6663.op7859

-- TBE-OP-7950 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7950 := TopologyByExample.OpenProblems.Solutions.SequentiallyDiscretePSpace.disproved7950
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SequentiallyDiscretePSpace.disproved7950

-- TBE-OP-8012 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8012 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.LargeFacts.op8012
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.LargeFacts.op8012

-- TBE-OP-8017 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8017 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op8017
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op8017

-- TBE-OP-8061 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8061 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase.op8061
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase.op8061

-- TBE-OP-8067 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8067 := TopologyByExample.OpenProblems.Solutions.CantorSpikeSweep.op8067
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.CantorSpikeSweep.op8067

-- TBE-OP-8224 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8224 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op8224
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op8224

-- TBE-OP-8245 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8245 := TopologyByExample.OpenProblems.Solutions.TbeOp6663.op8245
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6663.op8245

-- TBE-OP-8260 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8260 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op8260
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op8260

-- TBE-OP-8325 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8325 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8325
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8325

-- TBE-OP-8404 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8404 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op8404
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op8404

-- TBE-OP-8497 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8497 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single.op8497
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single.op8497

-- TBE-OP-8865 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8865 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8865
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8865

-- TBE-OP-9011 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9011 := TopologyByExample.OpenProblems.Solutions.TbeOp6680.op9011
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6680.op9011

-- TBE-OP-9046 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9046 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9046
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9046

-- TBE-OP-9307 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9307 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op9307
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op9307

-- TBE-OP-9751 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9751 := TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op9751
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op9751

-- TBE-OP-9910 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9910 := TopologyByExample.OpenProblems.Solutions.LinearlyOrderedDisconnected.disproved9910
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.LinearlyOrderedDisconnected.disproved9910

-- TBE-OP-9948 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9948 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases.op9948
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases.op9948
