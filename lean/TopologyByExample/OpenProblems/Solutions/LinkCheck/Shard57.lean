/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Forcing.Bridge.Basic
import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import TopologyByExample.OpenProblems.CompactOpenQuestions
import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.OpenProblems.FrontierMined.Domains
import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
import TopologyByExample.OpenProblems.FrontierMined.Implications
import TopologyByExample.OpenProblems.FrontierMined.NamedDEF
import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
import TopologyByExample.OpenProblems.FrontierMined.NamedRS
import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.RecentProgress3Part1
import TopologyByExample.OpenProblems.Solutions.CantorSpikeSweep
import TopologyByExample.OpenProblems.Solutions.ErdosInversion
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedUniformUltrafilter
import TopologyByExample.OpenProblems.Solutions.ExtendedIncidenceProfiles
import TopologyByExample.OpenProblems.Solutions.OrbitReuse
import TopologyByExample.OpenProblems.Solutions.RigidDispersion
import TopologyByExample.OpenProblems.Solutions.SakaiSplitInterval
import TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact
import TopologyByExample.OpenProblems.Solutions.SigmaGroup.SigmaCases
import TopologyByExample.OpenProblems.Solutions.TbeOp0327
import TopologyByExample.OpenProblems.Solutions.TbeOp0432
import TopologyByExample.OpenProblems.Solutions.TbeOp0464
import TopologyByExample.OpenProblems.Solutions.TbeOp0626
import TopologyByExample.OpenProblems.Solutions.TbeOp0677
import TopologyByExample.OpenProblems.Solutions.TbeOp1173
import TopologyByExample.OpenProblems.Solutions.TbeOp1278
import TopologyByExample.OpenProblems.Solutions.TbeOp2784
import TopologyByExample.OpenProblems.Solutions.TbeOp3049
import TopologyByExample.OpenProblems.Solutions.TbeOp3804
import TopologyByExample.OpenProblems.Solutions.TbeOp4385
import TopologyByExample.OpenProblems.Solutions.TbeOp4921
import TopologyByExample.OpenProblems.Solutions.TbeOp5057
import TopologyByExample.OpenProblems.Solutions.TbeOp5082
import TopologyByExample.OpenProblems.Solutions.TbeOp5137
import TopologyByExample.OpenProblems.Solutions.TbeOp5140
import TopologyByExample.OpenProblems.Solutions.TbeOp5279
import TopologyByExample.OpenProblems.Solutions.TbeOp5341
import TopologyByExample.OpenProblems.Solutions.TbeOp5353
import TopologyByExample.OpenProblems.Solutions.TbeOp5370
import TopologyByExample.OpenProblems.Solutions.TbeOp5387
import TopologyByExample.OpenProblems.Solutions.TbeOp5401
import TopologyByExample.OpenProblems.Solutions.TbeOp5441
import TopologyByExample.OpenProblems.Solutions.TbeOp5591
import TopologyByExample.OpenProblems.Solutions.TbeOp5598
import TopologyByExample.OpenProblems.Solutions.TbeOp5644
import TopologyByExample.OpenProblems.Solutions.TbeOp5660
import TopologyByExample.OpenProblems.Solutions.TbeOp5703
import TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single
import TopologyByExample.OpenProblems.Solutions.TbeOp6663
import TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase
import TopologyByExample.OpenProblems.Solutions.TbeOp6680
import TopologyByExample.OpenProblems.Solutions.TbeOp6680.Powers
import TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded
import TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included
import TopologyByExample.OpenProblems.Solutions.TbeOp6697.Continuum
import TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.LargeFacts
import TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi
import TopologyByExample.OpenProblems.Solutions.TorsionLocalOrbits
import TopologyByExample.OpenProblems.Solutions.TotallySeparatedProfiles
import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.OpenProblems.TopologicalGroups
meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Open-problem solution records against their statements (shard 57)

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

-- TBE-OP-0327 (disproved)
example : ¬ TopologyByExample.OpenProblems.TopologicalGroups.ComfortNonAbelianPseudocompactProperDenseSubgroup := TopologyByExample.OpenProblems.Solutions.TbeOp0327.not_comfortNonAbelianPseudocompactProperDenseSubgroup
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0327.not_comfortNonAbelianPseudocompactProperDenseSubgroup

-- TBE-OP-0432 (disproved)
example : ¬ TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.SorgenfreyLineClosedInLindelofCp := TopologyByExample.OpenProblems.Solutions.TbeOp0432.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0432.disproved

-- TBE-OP-0464 (disproved)
example : ¬ TopologyByExample.OpenProblems.Opit2Ch38To55.PoguntkeEvaluationDenseInChuQuasiDual := TopologyByExample.OpenProblems.Solutions.TbeOp0464.not_poguntkeEvaluationDenseInChuQuasiDual
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0464.not_poguntkeEvaluationDenseInChuQuasiDual

-- TBE-OP-0626 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoCountableCompleteLatticeNonSoberScott) ∨ (¬ TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoCountableCompleteLatticeNonSoberScott) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoCountableCompleteLatticeNonSoberScott)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoCountableCompleteLatticeNonSoberScott))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0626.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0626.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0626.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0626.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0626.proved

-- TBE-OP-0677 (disproved)
example : ¬ TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlL08CountablyCompactGroupTightnessSquare := TopologyByExample.OpenProblems.Solutions.TbeOp0677.not_group_tightness_square
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0677.not_group_tightness_square

-- TBE-OP-10079 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10079 := TopologyByExample.OpenProblems.Solutions.ForkPowerExamples.op10079
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ForkPowerExamples.op10079

-- TBE-OP-10103 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10103 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases.op10103
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases.op10103

-- TBE-OP-1173 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.RecentProgress3Part1.SolvableTotallyMinimalGroupIsPrecompact) ∨ (¬ TopologyByExample.OpenProblems.RecentProgress3Part1.SolvableTotallyMinimalGroupIsPrecompact) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.RecentProgress3Part1.SolvableTotallyMinimalGroupIsPrecompact)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.RecentProgress3Part1.SolvableTotallyMinimalGroupIsPrecompact))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1173.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1173.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1173.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1173.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1173.disproved

-- TBE-OP-1278 (proved)
example : TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlClassic7SubmetrizablePseudonormalNonCmZfc := TopologyByExample.OpenProblems.Solutions.TbeOp1278.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1278.proved

-- TBE-OP-2784 (disproved)
example : ¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At524KappaNarrowHausdorffQuasiPseudocharCardBound := TopologyByExample.OpenProblems.Solutions.TbeOp2784.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2784.disproved

-- TBE-OP-3049 (proved)
example : TopologyByExample.OpenProblems.RecentProgress3Part1.HomogeneousTychonoffCosetOfLeftTopologicalGroup := TopologyByExample.OpenProblems.LeftCosetRepresentation.homogeneousTychonoffCosetOfLeftTopologicalGroup
assert_standard_axioms TopologyByExample.OpenProblems.LeftCosetRepresentation.homogeneousTychonoffCosetOfLeftTopologicalGroup

-- TBE-OP-3804 (disproved)
example : ¬ TopologyByExample.OpenProblems.QagtPartQ3.ChatyrkoKarassevSorgenfreyPlusIrrationalsPowerCdh := TopologyByExample.OpenProblems.Solutions.TbeOp3804.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3804.disproved

-- TBE-OP-4141 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CountableTightnessClosedInCountablyTightCp) ∨ (¬ TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CountableTightnessClosedInCountablyTightCp) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CountableTightnessClosedInCountablyTightCp)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CountableTightnessClosedInCountablyTightCp))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.SakaiSplitInterval.disproved_closed_tight
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.SakaiSplitInterval.disproved_closed_tight)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.SakaiSplitInterval.disproved_closed_tight⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.SakaiSplitInterval.disproved_closed_tight⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SakaiSplitInterval.disproved_closed_tight

-- TBE-OP-4385 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlH08OnePointCompactDiscreteFunctionFactor) ∨ (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlH08OnePointCompactDiscreteFunctionFactor) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlH08OnePointCompactDiscreteFunctionFactor)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlH08OnePointCompactDiscreteFunctionFactor))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4385.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4385.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp4385.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp4385.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4385.disproved

-- TBE-OP-4921 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.SharpnessSigmaCompactSecondCountableT2CdhLocallyCompactNoBaire := TopologyByExample.OpenProblems.Solutions.TbeOp4921.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4921.proved

-- TBE-OP-5057 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x044RigidAndNotBihomogeneousAndCountableDenseHoHF05ED2 := TopologyByExample.OpenProblems.Solutions.TbeOp5057.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5057.proved

-- TBE-OP-5058 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x045NotCompactOpenHomeoGroupAndNotOpenOrbitsAndHC30900 := TopologyByExample.OpenProblems.Solutions.OrbitReuse.op5058
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.OrbitReuse.op5058

-- TBE-OP-5082 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA4x069NotCountableHomeomorphismGroupAndNotFinitelH8EA109 := TopologyByExample.OpenProblems.Solutions.TbeOp5082.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5082.proved

-- TBE-OP-5137 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.NonHausdorffDomainTheoryRowMUA4x019WellFilteredAndScottAndNotLocallyCompaH5762F4 := TopologyByExample.OpenProblems.Solutions.TbeOp5137.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5137.proved

-- TBE-OP-5140 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.NonHausdorffDomainTheoryRowMUA4x022ScottAndLocallyCompactAndCountableAndNHCBE7AB := TopologyByExample.OpenProblems.Solutions.TbeOp5140.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5140.disproved

-- TBE-OP-5279 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA8x157RegularAndNotCompletelyNormalAndPathConnectedAnHF54334 := TopologyByExample.OpenProblems.Solutions.TbeOp5279.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5279.proved

-- TBE-OP-5341 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA9x227T0AndNotT2AndNormalAndPathConnectedAndNotLocallHA3CA25 := TopologyByExample.OpenProblems.Solutions.TbeOp5341.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5341.proved

-- TBE-OP-5353 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA8x242T2AndNotUrysohnAndConnectedAndNotPathConnectedAH6EA13B := TopologyByExample.OpenProblems.Solutions.TbeOp5353.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5353.proved

-- TBE-OP-5370 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x015LocallyConnectedAndNotSigmaCompactAndFiniteDimensional := TopologyByExample.OpenProblems.Solutions.TbeOp5370.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5370.proved

-- TBE-OP-5387 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x034PathConnectedAndHasCountableDispersionSetAndNotLocHC7D2E9 := TopologyByExample.OpenProblems.Solutions.TbeOp5387.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5387.proved

-- TBE-OP-5401 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA4x049ConnectedAndNotBiconnectedAndTotallyPathDisconnectH7E5E79 := TopologyByExample.OpenProblems.Solutions.TbeOp5401.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5401.proved

-- TBE-OP-5441 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x089LocallyConnectedAndNotLocallyCompactAndDimAtMostOne := TopologyByExample.OpenProblems.Solutions.TbeOp5441.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5441.proved

-- TBE-OP-5591 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchDiscreteNaturalsTimesOpcDiscreteNaturalsHasOpenOrbits := TopologyByExample.OpenProblems.Solutions.TbeOp5591.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5591.disproved

-- TBE-OP-5598 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchEitherOrHasCompactOpenHomeoGroup := TopologyByExample.OpenProblems.Solutions.TbeOp5598.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5598.proved

-- TBE-OP-5644 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchKTopologyHasAbelianHomeomorphismGroup := TopologyByExample.OpenProblems.Solutions.TbeOp5644.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5644.disproved

-- TBE-OP-5660 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchMisraE0HasAbelianHomeomorphismGroup := TopologyByExample.OpenProblems.Solutions.TbeOp5660.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5660.disproved

-- TBE-OP-5703 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchRationalIntervalsUpperSetSpaceHasHomeomorphismFixedPointProperty := TopologyByExample.OpenProblems.Solutions.TbeOp5703.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5703.disproved

-- TBE-OP-5974 (disproved)
example : ¬ TopologyByExample.OpenProblems.CompactOpenQuestions.CompactOpenGroupErdosSpace := TopologyByExample.OpenProblems.Solutions.ErdosInversion.op5974
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ErdosInversion.op5974

-- TBE-OP-6313 (disproved)
example : ¬ TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00001111101100001100100 := TopologyByExample.OpenProblems.Solutions.TotallySeparatedProfiles.op6313
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TotallySeparatedProfiles.op6313

-- TBE-OP-6462 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00111100001010001001000 := TopologyByExample.OpenProblems.Solutions.ExtendedIncidenceProfiles.op6462
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExtendedIncidenceProfiles.op6462

-- TBE-OP-6570 (disproved)
example : ¬ TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00001000000101101100000 := TopologyByExample.OpenProblems.Solutions.TorsionLocalOrbits.op6570
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TorsionLocalOrbits.op6570

-- TBE-OP-6735 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6735 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op6735
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op6735

-- TBE-OP-6754 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6754 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6754
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6754

-- TBE-OP-6777 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6777 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase.op6777
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase.op6777

-- TBE-OP-6850 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6850 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included.op6850
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included.op6850

-- TBE-OP-6924 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6924 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6924
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6924

-- TBE-OP-6963 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6963 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.LargeFacts.op6963
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.LargeFacts.op6963

-- TBE-OP-7038 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7038 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7038
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7038

-- TBE-OP-7231 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7231 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7231
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7231

-- TBE-OP-7419 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7419 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7419
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7419

-- TBE-OP-7437 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7437 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7437
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7437

-- TBE-OP-7482 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7482 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7482
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7482

-- TBE-OP-7531 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7531 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7531
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7531

-- TBE-OP-7561 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7561 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts.op7561
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts.op7561

-- TBE-OP-7643 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7643 := TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op7643
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op7643

-- TBE-OP-7733 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7733 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.LargeFacts.op7733
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.LargeFacts.op7733

-- TBE-OP-7790 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7790 := TopologyByExample.OpenProblems.Solutions.SigmaGroup.op7790
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SigmaGroup.op7790

-- TBE-OP-7873 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7873 := TopologyByExample.OpenProblems.Solutions.CantorSpikeSweep.op7873
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.CantorSpikeSweep.op7873

-- TBE-OP-7875 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7875 := TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact.disproved7875
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact.disproved7875

-- TBE-OP-7930 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7930 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7930
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7930

-- TBE-OP-7938 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7938 := TopologyByExample.OpenProblems.Solutions.TbeOp6680.op7938
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6680.op7938

-- TBE-OP-7949 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7949 := TopologyByExample.OpenProblems.Solutions.TbeOp6663.op7949
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6663.op7949

-- TBE-OP-8059 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8059 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8059
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8059

-- TBE-OP-8401 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8401 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8401
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8401

-- TBE-OP-8775 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8775 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8775
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8775

-- TBE-OP-8904 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8904 := TopologyByExample.OpenProblems.Solutions.SigmaGroup.op8904
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SigmaGroup.op8904

-- TBE-OP-9182 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9182 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single.op9182
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single.op9182

-- TBE-OP-9305 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9305 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op9305
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op9305

-- TBE-OP-9430 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9430 := TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact.disproved9430
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact.disproved9430

-- TBE-OP-9436 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9436 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9436
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9436

-- TBE-OP-9500 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9500 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase.op9500
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase.op9500

-- TBE-OP-9582 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9582 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op9582
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op9582

-- TBE-OP-9642 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9642 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedUniformUltrafilter.op9642
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedUniformUltrafilter.op9642

-- TBE-OP-9686 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9686 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op9686
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op9686

-- TBE-OP-9901 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9901 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Continuum.op9901
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Continuum.op9901
