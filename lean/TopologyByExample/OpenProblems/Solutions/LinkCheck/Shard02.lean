/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Axioms.Independence.CardinalCharacteristics
import TopologyByExample.Forcing.Bridge.Basic
import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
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
import TopologyByExample.OpenProblems.FrontierMined.NamedABC
import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
import TopologyByExample.OpenProblems.FrontierMined.NamedRS
import TopologyByExample.OpenProblems.FrontierMined.NamedTUVWXYZ
import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.OpenProblems.Opit1SetTheoretic
import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.RecentProgress3Part1
import TopologyByExample.OpenProblems.RecentProgress3Part2
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedUltrafilterDiscreteExt
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval
import TopologyByExample.OpenProblems.Solutions.IncidenceSums
import TopologyByExample.OpenProblems.Solutions.IndependentSpaceCells
import TopologyByExample.OpenProblems.Solutions.MeagreGroups
import TopologyByExample.OpenProblems.Solutions.OrderedRigidity
import TopologyByExample.OpenProblems.Solutions.RigidDispersion
import TopologyByExample.OpenProblems.Solutions.TbeOp0033
import TopologyByExample.OpenProblems.Solutions.TbeOp0361
import TopologyByExample.OpenProblems.Solutions.TbeOp0463
import TopologyByExample.OpenProblems.Solutions.TbeOp0752
import TopologyByExample.OpenProblems.Solutions.TbeOp0809
import TopologyByExample.OpenProblems.Solutions.TbeOp0932
import TopologyByExample.OpenProblems.Solutions.TbeOp1251
import TopologyByExample.OpenProblems.Solutions.TbeOp1756
import TopologyByExample.OpenProblems.Solutions.TbeOp2075
import TopologyByExample.OpenProblems.Solutions.TbeOp2653
import TopologyByExample.OpenProblems.Solutions.TbeOp3369
import TopologyByExample.OpenProblems.Solutions.TbeOp3928
import TopologyByExample.OpenProblems.Solutions.TbeOp4793
import TopologyByExample.OpenProblems.Solutions.TbeOp5016
import TopologyByExample.OpenProblems.Solutions.TbeOp5071
import TopologyByExample.OpenProblems.Solutions.TbeOp5135
import TopologyByExample.OpenProblems.Solutions.TbeOp5187
import TopologyByExample.OpenProblems.Solutions.TbeOp5393
import TopologyByExample.OpenProblems.Solutions.TbeOp5396
import TopologyByExample.OpenProblems.Solutions.TbeOp5439
import TopologyByExample.OpenProblems.Solutions.TbeOp5511
import TopologyByExample.OpenProblems.Solutions.TbeOp5551
import TopologyByExample.OpenProblems.Solutions.TbeOp5558
import TopologyByExample.OpenProblems.Solutions.TbeOp5643
import TopologyByExample.OpenProblems.Solutions.TbeOp5654
import TopologyByExample.OpenProblems.Solutions.TbeOp5740
import TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree
import TopologyByExample.OpenProblems.Solutions.TbeOp6663
import TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone
import TopologyByExample.OpenProblems.Solutions.TbeOp6680
import TopologyByExample.OpenProblems.Solutions.TbeOp6680.Integers
import TopologyByExample.OpenProblems.Solutions.TbeOp6680.Powers
import TopologyByExample.OpenProblems.Solutions.TbeOp6683
import TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant
import TopologyByExample.OpenProblems.Solutions.TbeOp6698.Cells
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists
import TopologyByExample.OpenProblems.Solutions.TbeOp6717
import TopologyByExample.OpenProblems.Solutions.TbeOp6720.Small
import TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star
meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Open-problem solution records against their statements (shard 02)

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

-- TBE-OP-0033 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions.DeGrootOpenSetCountPowerOmegaCompactT2) ∨ (¬ TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions.DeGrootOpenSetCountPowerOmegaCompactT2) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions.DeGrootOpenSetCountPowerOmegaCompactT2)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions.DeGrootOpenSetCountPowerOmegaCompactT2))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0033.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0033.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0033.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0033.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0033.proved

-- TBE-OP-0361 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit1SetTheoretic.WatsonBoundedLatticeEmbedsTopologyLattice) ∨ (¬ TopologyByExample.OpenProblems.Opit1SetTheoretic.WatsonBoundedLatticeEmbedsTopologyLattice) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit1SetTheoretic.WatsonBoundedLatticeEmbedsTopologyLattice)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit1SetTheoretic.WatsonBoundedLatticeEmbedsTopologyLattice))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0361.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0361.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0361.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0361.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0361.proved

-- TBE-OP-0463 (disproved)
example : ¬ TopologyByExample.OpenProblems.Opit2Ch38To55.PestovKOmegaGroupFreeCompactAction := TopologyByExample.OpenProblems.Solutions.TbeOp0463.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0463.disproved

-- TBE-OP-0752 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.RecentProgress3Part2.KoszmiderZfcPsiCompactFewOperators) ∨ (¬ TopologyByExample.OpenProblems.RecentProgress3Part2.KoszmiderZfcPsiCompactFewOperators) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.RecentProgress3Part2.KoszmiderZfcPsiCompactFewOperators)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.RecentProgress3Part2.KoszmiderZfcPsiCompactFewOperators))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0752.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0752.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0752.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0752.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0752.proved

-- TBE-OP-0932 (disproved)
example : ¬ TopologyByExample.OpenProblems.Opit2Ch18To37.IllanesDiameterWhitneyMapImpliesArc := TopologyByExample.OpenProblems.Solutions.TbeOp0932.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0932.disproved

-- TBE-OP-10068 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10068 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Small.op10068
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Small.op10068

-- TBE-OP-10271 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10271 := TopologyByExample.OpenProblems.Solutions.IntegerGroupExamples.op10271
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IntegerGroupExamples.op10271

-- TBE-OP-10338 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10338 := TopologyByExample.OpenProblems.Solutions.TbeOp6698.Cells.op10338
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6698.Cells.op10338

-- TBE-OP-10721 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10721 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op10721
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op10721

-- TBE-OP-1251 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.PropertyKImpliesBoundingGtAlephOne) ∨ (¬ TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.PropertyKImpliesBoundingGtAlephOne) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.PropertyKImpliesBoundingGtAlephOne)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.PropertyKImpliesBoundingGtAlephOne))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1251.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1251.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1251.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1251.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1251.proved

-- TBE-OP-1756 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit2Ch01To17.TsabanMeagreAdditiveRealToCantor) ∨ (¬ TopologyByExample.OpenProblems.Opit2Ch01To17.TsabanMeagreAdditiveRealToCantor) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit2Ch01To17.TsabanMeagreAdditiveRealToCantor)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit2Ch01To17.TsabanMeagreAdditiveRealToCantor))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1756.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1756.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1756.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1756.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1756.proved

-- TBE-OP-1834 (proved)
example : TopologyByExample.OpenProblems.QagtPartQ2.CaoUniformlyDiscreteNonSeparableWijsmanNonNormal := TopologyByExample.OpenProblems.Solutions.TbeOp0809.uniformly_discrete
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0809.uniformly_discrete

-- TBE-OP-2075 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis35EdwardsTreeLikeSelfMapHasPeriodicPoint) ∨ (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis35EdwardsTreeLikeSelfMapHasPeriodicPoint) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis35EdwardsTreeLikeSelfMapHasPeriodicPoint)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis35EdwardsTreeLikeSelfMapHasPeriodicPoint))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2075.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2075.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp2075.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp2075.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2075.disproved

-- TBE-OP-2653 (proved)
example : TopologyByExample.OpenProblems.RecentProgress3Part1.BetaNatRemainderOpenSubspaceNotPowerHomogeneousZfc := TopologyByExample.OpenProblems.Solutions.TbeOp2653.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2653.proved

-- TBE-OP-3369 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis28BellamyTreeLikeSmallDisplacementFpp) ∨ (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis28BellamyTreeLikeSmallDisplacementFpp) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis28BellamyTreeLikeSmallDisplacementFpp)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis28BellamyTreeLikeSmallDisplacementFpp))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3369.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3369.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp3369.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp3369.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3369.disproved

-- TBE-OP-3928 (disproved)
example : ¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At522DenseKappaNarrowSubgroupRegularQuasiIsKappaNarrow := TopologyByExample.OpenProblems.Solutions.TbeOp3928.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3928.disproved

-- TBE-OP-4432 (proved)
example : TopologyByExample.OpenProblems.RecentProgress3Part2.BanakhMeagerSemitopGroupIsLeftMeager := TopologyByExample.OpenProblems.Solutions.MeagreGroups.op4432
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.MeagreGroups.op4432

-- TBE-OP-4793 (proved)
example : TopologyByExample.OpenProblems.QagtPartQ3.GansterJafariThetaCompactViaUpperThetaContMultifunction := TopologyByExample.OpenProblems.Solutions.TbeOp4793.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4793.proved

-- TBE-OP-5016 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x003NotFiniteHomeomorphismGroupAndCountableHomeHF6FACD := TopologyByExample.OpenProblems.Solutions.TbeOp5016.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5016.proved

-- TBE-OP-5071 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA4x058NotRigidAndNotFinitelyManyOrbitsAndT2AndConnected := TopologyByExample.OpenProblems.Solutions.TbeOp5071.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5071.proved

-- TBE-OP-5135 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.NonHausdorffDomainTheoryRowMUA4x017T1AndCompactAndNotLocallyCompactAndFirHDAE1EB := TopologyByExample.OpenProblems.Solutions.TbeOp5135.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5135.proved

-- TBE-OP-5187 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA5x048TotallyDisconnectedAndFirstCountableAndNotSeparH0EDA18 := TopologyByExample.OpenProblems.Solutions.TbeOp5187.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5187.proved

-- TBE-OP-5393 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x040NotConnectedAndBihomogeneousAndNotCountableDenseHoH54448E := TopologyByExample.OpenProblems.Solutions.TbeOp5393.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5393.proved

-- TBE-OP-5396 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x043CountableDenseHomogeneousAndNotFiniteDimensionalAnH6742F3 := TopologyByExample.OpenProblems.Solutions.TbeOp5396.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5396.proved

-- TBE-OP-5439 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x087NotCompactAndBihomogeneousAndNotCountableDenseHomogeneous := TopologyByExample.OpenProblems.Solutions.TbeOp5439.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5439.proved

-- TBE-OP-5505 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA4x154NotContractibleAndFixedPointPropertyAndNotBihomogeH1D646B := TopologyByExample.OpenProblems.Solutions.TbeOp5505.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5505.proved

-- TBE-OP-5551 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchCircleCrossRp3HasCountableDenseHomogeneous := TopologyByExample.OpenProblems.Solutions.TbeOp5551.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5551.proved

-- TBE-OP-5558 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchClosedRayOmegaOneHasRigid := TopologyByExample.OpenProblems.Solutions.TbeOp5558.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5558.proved

-- TBE-OP-5643 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchKModifiedHewittCorkscrewHasSigmaCompact := TopologyByExample.OpenProblems.Solutions.TbeOp5643.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5643.disproved

-- TBE-OP-5654 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchLongRayHasStronglyLocallyHomogeneous := TopologyByExample.OpenProblems.Solutions.TbeOp5654.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5654.disproved

-- TBE-OP-5740 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchRudinBernsteinSpaceHasWeaklyLocallyCompact := TopologyByExample.OpenProblems.Solutions.TbeOp5740.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5740.disproved

-- TBE-OP-5785 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.PartialMatchTychonoffCubeOmegaOneHasSequentiallyCompact)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchTychonoffCubeOmegaOneHasSequentiallyCompact))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.IndependentSpaceCells.op5785⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.IndependentSpaceCells.op5785⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IndependentSpaceCells.op5785
example : True := (fun _ ↦ trivial) @TopologyByExample.Forcing.splittingNumberEqAleph1IndependentOfZFC

-- TBE-OP-6637 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00011000001110101000000 := TopologyByExample.OpenProblems.Solutions.IncidenceSums.op6637
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IncidenceSums.op6637

-- TBE-OP-6680 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6680 := TopologyByExample.OpenProblems.Solutions.TbeOp6680.op6680
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6680.op6680

-- TBE-OP-6785 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6785 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase.op6785
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase.op6785

-- TBE-OP-6836 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6836 := TopologyByExample.OpenProblems.Solutions.TbeOp6717.op6836
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6717.op6836

-- TBE-OP-6860 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6860 := TopologyByExample.OpenProblems.Solutions.TbeOp6663.op6860
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6663.op6860

-- TBE-OP-6878 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6878 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op6878
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op6878

-- TBE-OP-6897 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6897 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6897
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6897

-- TBE-OP-6930 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6930 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6930
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6930

-- TBE-OP-6978 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6978 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6978
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6978

-- TBE-OP-7017 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7017 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7017
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7017

-- TBE-OP-7052 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7052 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7052
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7052

-- TBE-OP-7279 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7279 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op7279
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op7279

-- TBE-OP-7499 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7499 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7499
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7499

-- TBE-OP-7591 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7591 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op7591
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op7591

-- TBE-OP-7670 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7670 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.op7670
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.op7670

-- TBE-OP-7901 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7901 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7901
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7901

-- TBE-OP-8006 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8006 := TopologyByExample.OpenProblems.Solutions.OrderedRigidity.op8006
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.OrderedRigidity.op8006

-- TBE-OP-8602 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8602 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval.op8602
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval.op8602

-- TBE-OP-8914 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8914 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedUltrafilterDiscreteExt.op8914
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedUltrafilterDiscreteExt.op8914

-- TBE-OP-9263 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9263 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op9263
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op9263

-- TBE-OP-9339 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9339 := TopologyByExample.OpenProblems.Solutions.IntegerGroupExamples.op9339
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IntegerGroupExamples.op9339

-- TBE-OP-9431 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9431 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.op9431
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.op9431

-- TBE-OP-9447 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9447 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval.op9447
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval.op9447

-- TBE-OP-9537 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9537 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op9537
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op9537

-- TBE-OP-9832 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9832 := TopologyByExample.OpenProblems.Solutions.ForkPowerExamples.op9832
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ForkPowerExamples.op9832
