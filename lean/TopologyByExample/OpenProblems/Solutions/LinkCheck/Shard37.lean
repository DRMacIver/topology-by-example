/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Axioms.Independence.CH
import TopologyByExample.Forcing.Bridge.Basic
import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
import TopologyByExample.OpenProblems.FrontierMined.NamedDEF
import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ
import TopologyByExample.OpenProblems.FrontierMined.NamedRS
import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.OpenProblems.Opit2Ch57To70
import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.OpenProblems.RecentProgress3Part2
import TopologyByExample.OpenProblems.Solutions.AlexManifolds
import TopologyByExample.OpenProblems.Solutions.CantorSpikeSweep
import TopologyByExample.OpenProblems.Solutions.DimWeakStep
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessLongLine
import TopologyByExample.OpenProblems.Solutions.IndependentSpaceCells
import TopologyByExample.OpenProblems.Solutions.LargeRealcompact
import TopologyByExample.OpenProblems.Solutions.OrbitReuse
import TopologyByExample.OpenProblems.Solutions.OrderedRigidity
import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Nonseparable
import TopologyByExample.OpenProblems.Solutions.RigidDispersion
import TopologyByExample.OpenProblems.Solutions.SigmaGroup.SigmaCases
import TopologyByExample.OpenProblems.Solutions.TbeOp0894
import TopologyByExample.OpenProblems.Solutions.TbeOp1134
import TopologyByExample.OpenProblems.Solutions.TbeOp1920
import TopologyByExample.OpenProblems.Solutions.TbeOp2656.Profiles
import TopologyByExample.OpenProblems.Solutions.TbeOp2787
import TopologyByExample.OpenProblems.Solutions.TbeOp2851
import TopologyByExample.OpenProblems.Solutions.TbeOp3385
import TopologyByExample.OpenProblems.Solutions.TbeOp3664
import TopologyByExample.OpenProblems.Solutions.TbeOp3738
import TopologyByExample.OpenProblems.Solutions.TbeOp4304
import TopologyByExample.OpenProblems.Solutions.TbeOp4669
import TopologyByExample.OpenProblems.Solutions.TbeOp5067
import TopologyByExample.OpenProblems.Solutions.TbeOp5074
import TopologyByExample.OpenProblems.Solutions.TbeOp5119
import TopologyByExample.OpenProblems.Solutions.TbeOp5163
import TopologyByExample.OpenProblems.Solutions.TbeOp5217
import TopologyByExample.OpenProblems.Solutions.TbeOp5342
import TopologyByExample.OpenProblems.Solutions.TbeOp5350
import TopologyByExample.OpenProblems.Solutions.TbeOp5355
import TopologyByExample.OpenProblems.Solutions.TbeOp5356
import TopologyByExample.OpenProblems.Solutions.TbeOp5419
import TopologyByExample.OpenProblems.Solutions.TbeOp5444
import TopologyByExample.OpenProblems.Solutions.TbeOp5602
import TopologyByExample.OpenProblems.Solutions.TbeOp5700
import TopologyByExample.OpenProblems.Solutions.TbeOp5750
import TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree
import TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Paths
import TopologyByExample.OpenProblems.Solutions.TbeOp6663
import TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric
import TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup
import TopologyByExample.OpenProblems.Solutions.TbeOp6664.RadialCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone
import TopologyByExample.OpenProblems.Solutions.TbeOp6674.Punctures
import TopologyByExample.OpenProblems.Solutions.TbeOp6680
import TopologyByExample.OpenProblems.Solutions.TbeOp6683
import TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded
import TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included
import TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant
import TopologyByExample.OpenProblems.Solutions.TbeOp6698.Component
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.LargeFacts
import TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi
import TopologyByExample.OpenProblems.Solutions.TotallySeparatedProfiles
import TopologyByExample.OpenProblems.SpmAndArxivSurveys
meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Open-problem solution records against their statements (shard 37)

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

-- TBE-OP-0894 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.RecentProgress2.TkachenkoSeparableGroupRFactorizable) ∨ (¬ TopologyByExample.OpenProblems.RecentProgress2.TkachenkoSeparableGroupRFactorizable) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.RecentProgress2.TkachenkoSeparableGroupRFactorizable)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.RecentProgress2.TkachenkoSeparableGroupRFactorizable))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0894.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0894.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0894.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0894.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0894.disproved

-- TBE-OP-10070 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10070 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric.op10070
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric.op10070

-- TBE-OP-10142 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10142 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op10142
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op10142

-- TBE-OP-10241 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10241) ∨ (¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10241) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10241)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10241))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.LargeRealcompact.op10241
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.LargeRealcompact.op10241)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.LargeRealcompact.op10241⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.LargeRealcompact.op10241⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.LargeRealcompact.op10241

-- TBE-OP-10846 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10846 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op10846
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op10846

-- TBE-OP-10957 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10957 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op10957
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op10957

-- TBE-OP-1134 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.CaliberAlephOneGroupRFactorizable) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.CaliberAlephOneGroupRFactorizable) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.CaliberAlephOneGroupRFactorizable)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.CaliberAlephOneGroupRFactorizable))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1134.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1134.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1134.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1134.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1134.disproved

-- TBE-OP-1920 (disproved)
example : ¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At416CompactGDeltaSubsetHausdorffSemiDyadic := TopologyByExample.OpenProblems.Solutions.TbeOp1920.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1920.disproved

-- TBE-OP-2787 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At535CompactGeneratedSubsemigroupRegularParaCcc) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At535CompactGeneratedSubsemigroupRegularParaCcc) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At535CompactGeneratedSubsemigroupRegularParaCcc)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At535CompactGeneratedSubsemigroupRegularParaCcc))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2787.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2787.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp2787.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp2787.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2787.disproved

-- TBE-OP-2851 (proved)
example : TopologyByExample.OpenProblems.RecentProgress2.ArhangelskiiCompactGDeltaInParatopologicalGroupDyadic := TopologyByExample.OpenProblems.Solutions.TbeOp2851.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2851.proved

-- TBE-OP-3380 (disproved)
example : ¬ TopologyByExample.OpenProblems.QagtPartQ1.TodorovValovHomogeneousMetricContinuumIsAlexandroffCManifold := TopologyByExample.OpenProblems.Solutions.AlexManifolds.not_3380
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.AlexManifolds.not_3380

-- TBE-OP-3385 (disproved)
example : ¬ TopologyByExample.OpenProblems.SpmAndArxivSurveys.CaoVietorisBaireImpliesWijsmanAlwaysBaire := TopologyByExample.OpenProblems.Solutions.TbeOp3385.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3385.disproved

-- TBE-OP-3664 (proved)
example : TopologyByExample.OpenProblems.QagtPartQ3.ChatyrkoT0SpaceStrictIndMHierarchy := TopologyByExample.OpenProblems.Solutions.TbeOp3664.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3664.proved

-- TBE-OP-3738 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.LatticeCompactificationsImpliesCompactNonLocallyCompactResidue) ∨ (¬ TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.LatticeCompactificationsImpliesCompactNonLocallyCompactResidue) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.LatticeCompactificationsImpliesCompactNonLocallyCompactResidue)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.LatticeCompactificationsImpliesCompactNonLocallyCompactResidue))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3738.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3738.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp3738.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp3738.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3738.disproved

-- TBE-OP-4023 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit2Ch57To70.FedorchukCompactMetricWeakMCStability) ∨ (¬ TopologyByExample.OpenProblems.Opit2Ch57To70.FedorchukCompactMetricWeakMCStability) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit2Ch57To70.FedorchukCompactMetricWeakMCStability)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit2Ch57To70.FedorchukCompactMetricWeakMCStability))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.CoverTests.tbe_op_4023
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.CoverTests.tbe_op_4023)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.CoverTests.tbe_op_4023⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.CoverTests.tbe_op_4023⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.CoverTests.tbe_op_4023

-- TBE-OP-4304 (disproved)
example : ¬ TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlH18GeneratingSequenceFixedPointLastDerived := TopologyByExample.OpenProblems.Solutions.TbeOp4304.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4304.disproved

-- TBE-OP-4669 (disproved)
example : ¬ TopologyByExample.OpenProblems.RecentProgress3Part2.BanakhMeagerT1ParatopGroupIsShiftMeager := TopologyByExample.OpenProblems.Solutions.TbeOp4669.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4669.disproved

-- TBE-OP-4826 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.OtherPropsFrontier14T6AndNotSeparableAndSigmaCompact)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.OtherPropsFrontier14T6AndNotSeparableAndSigmaCompact))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.PerfectNormal.independent4826⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.PerfectNormal.independent4826⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.PerfectNormal.independent4826
example : True := (fun _ ↦ trivial) @TopologyByExample.OpenProblems.Solutions.PerfectNormal.models4829

-- TBE-OP-5056 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x043NotCompactOpenHomeoGroupAndHomeomorphismFixHAC9257 := TopologyByExample.OpenProblems.Solutions.OrbitReuse.op5056
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.OrbitReuse.op5056

-- TBE-OP-5067 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA4x054NotRigidAndNotFinitelyManyOrbitsAndT1AndConnected := TopologyByExample.OpenProblems.Solutions.TbeOp5067.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5067.proved

-- TBE-OP-5074 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x061NotCompactOpenHomeoGroupAndBihomogeneousAndHBB2BE5 := TopologyByExample.OpenProblems.Solutions.TbeOp5074.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5074.proved

-- TBE-OP-5119 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x106AbelianHomeomorphismGroupAndNotT2AndNotConnected := TopologyByExample.OpenProblems.Solutions.TbeOp5119.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5119.proved

-- TBE-OP-5163 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x018T2AndNotCompletelyRegularAndLocallyConnectedAndH5A2145 := TopologyByExample.OpenProblems.Solutions.TbeOp5163.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5163.proved

-- TBE-OP-5217 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA7x086NotCompletelyRegularAndNormalAndPathConnectedAnH9B5FEB := TopologyByExample.OpenProblems.Solutions.TbeOp5217.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5217.proved

-- TBE-OP-5342 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA9x228T0AndNotT2AndCompletelyNormalAndNotConnectedAndHF78155 := TopologyByExample.OpenProblems.Solutions.TbeOp5342.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5342.proved

-- TBE-OP-5350 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA10x239NotCompletelyRegularAndNormalAndNotCompletelyNH0391EA := TopologyByExample.OpenProblems.Solutions.TbeOp5350.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5350.proved

-- TBE-OP-5355 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA9x245T0AndNormalAndNotPathConnectedAndLocallyConnectH4B3CEC := TopologyByExample.OpenProblems.Solutions.TbeOp5355.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5355.proved

-- TBE-OP-5356 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x001ConnectedAndNotFiniteDimensionalAndWeaklyInfiniteDHBB8CAF := TopologyByExample.OpenProblems.Solutions.TbeOp5356.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5356.proved

-- TBE-OP-5419 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA4x067ConnectedAndNotLocallyConnectedAndNotDimAtMostOneAH98DBEE := TopologyByExample.OpenProblems.Solutions.TbeOp5419.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5419.proved

-- TBE-OP-5444 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA4x093TotallyPathDisconnectedAndNotFixedPointPropertyAndH8F8C2E := TopologyByExample.OpenProblems.Solutions.TbeOp5444.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5444.proved

-- TBE-OP-5602 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchErdosNormExtensionHasBihomogeneous := TopologyByExample.OpenProblems.Solutions.TbeOp5602.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5602.disproved

-- TBE-OP-5700 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchPseudoArcHasTorsionHomeomorphismGroup := TopologyByExample.OpenProblems.Solutions.TbeOp5700.solution
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5700.solution

-- TBE-OP-5750 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchSharpLayeredSpaceHasCountableHomeomorphismGroup := TopologyByExample.OpenProblems.Solutions.TbeOp5750.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5750.proved

-- TBE-OP-5761 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.PartialMatchStoneCechOmegaOneHasWeightAtMostC)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchStoneCechOmegaOneHasWeightAtMostC))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.IndependentSpaceCells.op5761⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.IndependentSpaceCells.op5761⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IndependentSpaceCells.op5761
example : True := (fun _ ↦ trivial) @TopologyByExample.Forcing.powerAleph1EqContinuumIndependentOfZFC

-- TBE-OP-6177 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00000110011100001101000 := TopologyByExample.OpenProblems.Solutions.TbeOp2656.nonmetrizableProfile
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2656.nonmetrizableProfile

-- TBE-OP-6345 (disproved)
example : ¬ TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00001111101110101100000 := TopologyByExample.OpenProblems.Solutions.TotallySeparatedProfiles.op6345
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TotallySeparatedProfiles.op6345

-- TBE-OP-6766 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6766 := TopologyByExample.OpenProblems.Solutions.OrderedRigidity.op6766
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.OrderedRigidity.op6766

-- TBE-OP-6779 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6779 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6779
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6779

-- TBE-OP-6791 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6791 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6791
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6791

-- TBE-OP-6799 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6799 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op6799
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op6799

-- TBE-OP-6856 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6856 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6856
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6856

-- TBE-OP-6895 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6895 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included.op6895
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included.op6895

-- TBE-OP-6994 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6994 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op6994
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op6994

-- TBE-OP-7031 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7031 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase.op7031
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase.op7031

-- TBE-OP-7146 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7146 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7146
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7146

-- TBE-OP-7182 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7182 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7182
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7182

-- TBE-OP-7225 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7225 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts.op7225
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts.op7225

-- TBE-OP-7328 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7328 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Paths.op7328
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Paths.op7328

-- TBE-OP-7386 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7386 := TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op7386
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op7386

-- TBE-OP-7458 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7458 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op7458
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op7458

-- TBE-OP-7601 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7601 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7601
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7601

-- TBE-OP-7622 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7622 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7622
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7622

-- TBE-OP-7713 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7713 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts.op7713
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts.op7713

-- TBE-OP-7803 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7803 := TopologyByExample.OpenProblems.Solutions.TbeOp6680.op7803
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6680.op7803

-- TBE-OP-7906 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7906 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7906
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7906

-- TBE-OP-7986 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7986 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.LargeFacts.op7986
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.LargeFacts.op7986

-- TBE-OP-8075 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8075 := TopologyByExample.OpenProblems.Solutions.CantorSpikeSweep.op8075
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.CantorSpikeSweep.op8075

-- TBE-OP-8329 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8329 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8329
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8329

-- TBE-OP-8394 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8394 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8394
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8394

-- TBE-OP-8541 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8541 := TopologyByExample.OpenProblems.Solutions.SigmaGroup.op8541
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SigmaGroup.op8541

-- TBE-OP-8818 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8818 := TopologyByExample.OpenProblems.Solutions.TbeOp6663.op8818
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6663.op8818

-- TBE-OP-8847 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8847 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op8847
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op8847

-- TBE-OP-8930 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8930 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessLongLine.op8930
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessLongLine.op8930

-- TBE-OP-9073 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9073 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.op9073
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.op9073

-- TBE-OP-9169 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9169 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9169
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9169

-- TBE-OP-9314 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9314 := TopologyByExample.OpenProblems.Solutions.TbeOp6674.Punctures.op9314
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6674.Punctures.op9314

-- TBE-OP-9340 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9340 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.RadialCases.op9340
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.RadialCases.op9340

-- TBE-OP-9374 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9374 := TopologyByExample.OpenProblems.Solutions.TbeOp6698.Component.op9374
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6698.Component.op9374

-- TBE-OP-9388 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9388 := TopologyByExample.OpenProblems.Solutions.TbeOp6663.op9388
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6663.op9388

-- TBE-OP-9507 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9507 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op9507
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op9507

-- TBE-OP-9658 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9658 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9658
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9658

-- TBE-OP-9898 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9898 := TopologyByExample.OpenProblems.Solutions.TbeOp6663.op9898
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6663.op9898

-- TBE-OP-9953 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9953 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases.op9953
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases.op9953
