/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Axioms.Independence.CH
import TopologyByExample.Forcing.Bridge.Basic
import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import TopologyByExample.OpenProblems.ContinuaAndDimension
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
import TopologyByExample.OpenProblems.FrontierMined.NamedABC
import TopologyByExample.OpenProblems.FrontierMined.NamedRS
import TopologyByExample.OpenProblems.FrontierMined.NamedTUVWXYZ
import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.SelectionAndReals
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedCompactUniformUltrafilter
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedUltrafilterDiscreteExt
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessContinuumSequentialFan
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval
import TopologyByExample.OpenProblems.Solutions.HereditaryCovering
import TopologyByExample.OpenProblems.Solutions.LinearlyOrderedDisconnected
import TopologyByExample.OpenProblems.Solutions.OrderedRigidity
import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Independence
import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Nonseparable
import TopologyByExample.OpenProblems.Solutions.RigidDispersion
import TopologyByExample.OpenProblems.Solutions.SigmaGroup.SigmaCases
import TopologyByExample.OpenProblems.Solutions.TbeOp0054
import TopologyByExample.OpenProblems.Solutions.TbeOp0138
import TopologyByExample.OpenProblems.Solutions.TbeOp0857
import TopologyByExample.OpenProblems.Solutions.TbeOp1003
import TopologyByExample.OpenProblems.Solutions.TbeOp1056
import TopologyByExample.OpenProblems.Solutions.TbeOp1145
import TopologyByExample.OpenProblems.Solutions.TbeOp1495
import TopologyByExample.OpenProblems.Solutions.TbeOp1499
import TopologyByExample.OpenProblems.Solutions.TbeOp3467
import TopologyByExample.OpenProblems.Solutions.TbeOp4576
import TopologyByExample.OpenProblems.Solutions.TbeOp4705
import TopologyByExample.OpenProblems.Solutions.TbeOp4869
import TopologyByExample.OpenProblems.Solutions.TbeOp4933
import TopologyByExample.OpenProblems.Solutions.TbeOp5031
import TopologyByExample.OpenProblems.Solutions.TbeOp5154
import TopologyByExample.OpenProblems.Solutions.TbeOp5166
import TopologyByExample.OpenProblems.Solutions.TbeOp5188
import TopologyByExample.OpenProblems.Solutions.TbeOp5312
import TopologyByExample.OpenProblems.Solutions.TbeOp5415
import TopologyByExample.OpenProblems.Solutions.TbeOp5418
import TopologyByExample.OpenProblems.Solutions.TbeOp5450
import TopologyByExample.OpenProblems.Solutions.TbeOp5519
import TopologyByExample.OpenProblems.Solutions.TbeOp5563
import TopologyByExample.OpenProblems.Solutions.TbeOp5714
import TopologyByExample.OpenProblems.Solutions.TbeOp5774
import TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree
import TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex
import TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric
import TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup
import TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone
import TopologyByExample.OpenProblems.Solutions.TbeOp6674.Punctures
import TopologyByExample.OpenProblems.Solutions.TbeOp6680
import TopologyByExample.OpenProblems.Solutions.TbeOp6680.Integers
import TopologyByExample.OpenProblems.Solutions.TbeOp6683
import TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded
import TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists
import TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star
import TopologyByExample.OpenProblems.Solutions.UltrafilterIncidenceProfiles
meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Open-problem solution records against their statements (shard 49)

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

-- TBE-OP-0054 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ContinuaAndDimension.KnasterSubcontinuaHyperspaceFPP) ∨ (¬ TopologyByExample.OpenProblems.ContinuaAndDimension.KnasterSubcontinuaHyperspaceFPP) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ContinuaAndDimension.KnasterSubcontinuaHyperspaceFPP)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ContinuaAndDimension.KnasterSubcontinuaHyperspaceFPP))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0054.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0054.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0054.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0054.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0054.disproved

-- TBE-OP-0138 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlClassic1CompactCountablePiBaseOrBetaNat)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlClassic1CompactCountablePiBaseOrBetaNat))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0138.independentOfZFC⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0138.independentOfZFC⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0138.independentOfZFC
example : True := (fun _ ↦ trivial) @TopologyByExample.Forcing.chIndependentOfZFC

-- TBE-OP-0857 (disproved)
example : ¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At471FirstCountableTychonoffEmbedsInFrechetGroup := TopologyByExample.OpenProblems.Solutions.TbeOp0857.not_at471FirstCountableTychonoffEmbedsInFrechetGroup
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0857.not_at471FirstCountableTychonoffEmbedsInFrechetGroup

-- TBE-OP-1003 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.SelectionAndReals.NullAdditiveProductClosed) ∨ (¬ TopologyByExample.OpenProblems.SelectionAndReals.NullAdditiveProductClosed) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.SelectionAndReals.NullAdditiveProductClosed)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.SelectionAndReals.NullAdditiveProductClosed))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1003.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1003.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1003.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1003.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1003.proved

-- TBE-OP-10073 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10073 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op10073
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op10073

-- TBE-OP-10205 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10205 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op10205
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op10205

-- TBE-OP-10273 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10273 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric.op10273
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric.op10273

-- TBE-OP-10414 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10414 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedCompactUniformUltrafilter.op10414
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedCompactUniformUltrafilter.op10414

-- TBE-OP-10447 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10447 := TopologyByExample.OpenProblems.Solutions.HereditaryCovering.op10447
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.HereditaryCovering.op10447

-- TBE-OP-1056 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.QagtPartQ2.ChatyrkoNyagahakwaConnectedHausdorffBoxProduct) ∨ (¬ TopologyByExample.OpenProblems.QagtPartQ2.ChatyrkoNyagahakwaConnectedHausdorffBoxProduct) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.QagtPartQ2.ChatyrkoNyagahakwaConnectedHausdorffBoxProduct)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.QagtPartQ2.ChatyrkoNyagahakwaConnectedHausdorffBoxProduct))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1056.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1056.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1056.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1056.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1056.proved

-- TBE-OP-10561 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10561 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessContinuumSequentialFan.op10561
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessContinuumSequentialFan.op10561

-- TBE-OP-11080 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11080 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op11080
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op11080

-- TBE-OP-1145 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit2Ch38To55.ComfortDeterminedCompactAbelianIffMetrizable) ∨ (¬ TopologyByExample.OpenProblems.Opit2Ch38To55.ComfortDeterminedCompactAbelianIffMetrizable) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit2Ch38To55.ComfortDeterminedCompactAbelianIffMetrizable)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit2Ch38To55.ComfortDeterminedCompactAbelianIffMetrizable))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1145.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1145.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1145.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1145.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1145.proved

-- TBE-OP-1495 (proved)
example : TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At415CompactGDeltaSubsetHausdorffParaDyadic := TopologyByExample.OpenProblems.Solutions.TbeOp1495.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1495.proved

-- TBE-OP-1499 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At455ExtremallyDisconnectedQuasiOpenClosedAbelianSubgroup) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At455ExtremallyDisconnectedQuasiOpenClosedAbelianSubgroup) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At455ExtremallyDisconnectedQuasiOpenClosedAbelianSubgroup)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At455ExtremallyDisconnectedQuasiOpenClosedAbelianSubgroup))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1499.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1499.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1499.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1499.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1499.disproved

-- TBE-OP-3467 (disproved)
example : ¬ TopologyByExample.OpenProblems.Opit2Ch01To17.OkunevOnePointCompactificationPsiSquareDegreeFour := TopologyByExample.OpenProblems.Solutions.TbeOp3467.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3467.disproved

-- TBE-OP-4576 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit2Ch38To55.BouziadTroallicBoundedGroupIsFsin) ∨ (¬ TopologyByExample.OpenProblems.Opit2Ch38To55.BouziadTroallicBoundedGroupIsFsin) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit2Ch38To55.BouziadTroallicBoundedGroupIsFsin)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit2Ch38To55.BouziadTroallicBoundedGroupIsFsin))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4576.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4576.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp4576.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp4576.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4576.disproved

-- TBE-OP-4705 (proved)
example : TopologyByExample.OpenProblems.QagtPartQ1.FedorchukHomotopyEquivPreservesLInd := TopologyByExample.OpenProblems.Solutions.TbeOp4705.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4705.proved

-- TBE-OP-4829 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.OtherPropsFrontier23T6AndNotSeparableAndCompact)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.OtherPropsFrontier23T6AndNotSeparableAndCompact))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.PerfectNormal.independent4829⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.PerfectNormal.independent4829⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.PerfectNormal.independent4829
example : True := (fun _ ↦ trivial) @TopologyByExample.OpenProblems.Solutions.PerfectNormal.models4829

-- TBE-OP-4863 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.OtherPropsFrontier09T6AndNotLindelofAndSeqCompact)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.OtherPropsFrontier09T6AndNotLindelofAndSeqCompact))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.PerfectNormal.independent4863⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.PerfectNormal.independent4863⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.PerfectNormal.independent4863
example : True := (fun _ ↦ trivial) @TopologyByExample.OpenProblems.Solutions.PerfectNormal.models4864

-- TBE-OP-4869 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropsFrontier16RegularAndNotT35AndSeqCompact := TopologyByExample.OpenProblems.Solutions.TbeOp4869.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4869.proved

-- TBE-OP-4933 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.TransferCountablePowerCoherent := TopologyByExample.OpenProblems.Solutions.TbeOp4933.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4933.disproved

-- TBE-OP-5031 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x018CountableHomeomorphismGroupAndNotHomogeneouHB48020 := TopologyByExample.OpenProblems.Solutions.TbeOp5031.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5031.proved

-- TBE-OP-5154 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x005RegularAndNotCompletelyRegularAndNotTotallySepaHFBE8AF := TopologyByExample.OpenProblems.Solutions.TbeOp5154.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5154.proved

-- TBE-OP-5166 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x021PerfectlyNormalAndNotSeparableAndLindelofAndNotH8F5961 := TopologyByExample.OpenProblems.Solutions.TbeOp5166.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5166.proved

-- TBE-OP-5188 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA6x049RegularAndCompletelyNormalAndNotPerfectlyNormalHCB66CF := TopologyByExample.OpenProblems.Solutions.TbeOp5188.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5188.proved

-- TBE-OP-5312 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA7x198T2AndNotRegularAndConnectedAndNotPathConnectedAH025303 := TopologyByExample.OpenProblems.Solutions.TbeOp5312.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5312.proved

-- TBE-OP-5415 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x063NotCompactAndBihomogeneousAndNotAdmitsTopologicalGH45FE3B := TopologyByExample.OpenProblems.Solutions.TbeOp5415.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5415.proved

-- TBE-OP-5418 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x066TotallyPathDisconnectedAndNotFiniteDimensionalAndWH7F8D1A := TopologyByExample.OpenProblems.Solutions.TbeOp5418.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5418.proved

-- TBE-OP-5440 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x088TotallyDisconnectedAndNotTotallySeparatedAndNotBihH2AB7AF := TopologyByExample.OpenProblems.Solutions.TbeOp5440.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5440.proved

-- TBE-OP-5450 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x099NotContractibleAndFixedPointPropertyAndRigid := TopologyByExample.OpenProblems.Solutions.TbeOp5450.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5450.proved

-- TBE-OP-5519 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchAppertSpaceHasCompactOpenHomeoGroup := TopologyByExample.OpenProblems.Solutions.TbeOp5519.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5519.proved

-- TBE-OP-5714 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchRealPowerHasStrongly2Homogeneous := TopologyByExample.OpenProblems.Solutions.TbeOp5714.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5714.proved

-- TBE-OP-5777 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchTopologistsSineCurveChainHasStronglyLocallyHomogeneous := TopologyByExample.OpenProblems.Solutions.TbeOp5777.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5777.disproved

-- TBE-OP-6367 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00100000001000001001000 := TopologyByExample.OpenProblems.Solutions.UltrafilterIncidenceProfiles.op6367
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.UltrafilterIncidenceProfiles.op6367

-- TBE-OP-6403 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00101000001000001001000 := TopologyByExample.OpenProblems.Solutions.UltrafilterIncidenceProfiles.op6403
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.UltrafilterIncidenceProfiles.op6403

-- TBE-OP-6696 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6696 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6696
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6696

-- TBE-OP-6794 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6794 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op6794
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op6794

-- TBE-OP-7133 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7133 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op7133
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op7133

-- TBE-OP-7226 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7226 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedUltrafilterDiscreteExt.op7226
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedUltrafilterDiscreteExt.op7226

-- TBE-OP-7268 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7268 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op7268
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op7268

-- TBE-OP-7375 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7375 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts.op7375
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts.op7375

-- TBE-OP-7501 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7501 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts.op7501
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts.op7501

-- TBE-OP-7565 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7565 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7565
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7565

-- TBE-OP-7578 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7578 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op7578
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op7578

-- TBE-OP-7602 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7602 := TopologyByExample.OpenProblems.Solutions.SigmaGroup.op7602
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SigmaGroup.op7602

-- TBE-OP-7698 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7698 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7698
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7698

-- TBE-OP-7897 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7897 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7897
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7897

-- TBE-OP-7932 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7932 := TopologyByExample.OpenProblems.Solutions.TbeOp6680.op7932
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6680.op7932

-- TBE-OP-7935 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7935 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7935
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7935

-- TBE-OP-7948 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7948 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7948
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7948

-- TBE-OP-8047 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8047 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op8047
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op8047

-- TBE-OP-8209 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8209 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op8209
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op8209

-- TBE-OP-8335 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8335 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op8335
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op8335

-- TBE-OP-8539 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8539 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8539
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8539

-- TBE-OP-8710 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8710 := TopologyByExample.OpenProblems.Solutions.OrderedRigidity.op8710
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.OrderedRigidity.op8710

-- TBE-OP-8780 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8780 := TopologyByExample.OpenProblems.Solutions.TbeOp6674.Punctures.op8780
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6674.Punctures.op8780

-- TBE-OP-9114 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9114 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op9114
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op9114

-- TBE-OP-9251 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9251 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9251
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9251

-- TBE-OP-9355 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9355 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op9355
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op9355

-- TBE-OP-9401 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9401 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval.op9401
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval.op9401

-- TBE-OP-9622 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9622 := TopologyByExample.OpenProblems.Solutions.LinearlyOrderedDisconnected.disproved9622
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.LinearlyOrderedDisconnected.disproved9622

-- TBE-OP-9874 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9874 := TopologyByExample.OpenProblems.Solutions.IntegerGroupExamples.op9874
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IntegerGroupExamples.op9874

-- TBE-OP-9962 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9962 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.op9962
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.op9962
