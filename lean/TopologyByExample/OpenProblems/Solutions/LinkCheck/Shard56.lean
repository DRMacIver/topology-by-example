/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Forcing.Bridge.Basic
import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import TopologyByExample.OpenProblems.CompactOpenQuestions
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
import TopologyByExample.OpenProblems.FrontierMined.Implications
import TopologyByExample.OpenProblems.FrontierMined.NamedDEF
import TopologyByExample.OpenProblems.FrontierMined.NamedRS
import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.OpenProblems.Solutions.CantorSpikeSweep
import TopologyByExample.OpenProblems.Solutions.CorsonTree
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedHomogeneousCellularity
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessContinuumSequentialFan
import TopologyByExample.OpenProblems.Solutions.ExtendedIncidenceProfiles
import TopologyByExample.OpenProblems.Solutions.HereditaryCovering
import TopologyByExample.OpenProblems.Solutions.IncidenceSquares
import TopologyByExample.OpenProblems.Solutions.OrderedRigidity
import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Independence
import TopologyByExample.OpenProblems.Solutions.Presentation.Results
import TopologyByExample.OpenProblems.Solutions.RigidDispersion
import TopologyByExample.OpenProblems.Solutions.SigmaGroup.SigmaCases
import TopologyByExample.OpenProblems.Solutions.SigmaRealGrasp
import TopologyByExample.OpenProblems.Solutions.TbeOp0243
import TopologyByExample.OpenProblems.Solutions.TbeOp0442
import TopologyByExample.OpenProblems.Solutions.TbeOp0462
import TopologyByExample.OpenProblems.Solutions.TbeOp0473
import TopologyByExample.OpenProblems.Solutions.TbeOp0843
import TopologyByExample.OpenProblems.Solutions.TbeOp0930
import TopologyByExample.OpenProblems.Solutions.TbeOp0950
import TopologyByExample.OpenProblems.Solutions.TbeOp1000
import TopologyByExample.OpenProblems.Solutions.TbeOp1912
import TopologyByExample.OpenProblems.Solutions.TbeOp1914
import TopologyByExample.OpenProblems.Solutions.TbeOp2168
import TopologyByExample.OpenProblems.Solutions.TbeOp2446
import TopologyByExample.OpenProblems.Solutions.TbeOp3505
import TopologyByExample.OpenProblems.Solutions.TbeOp3516
import TopologyByExample.OpenProblems.Solutions.TbeOp4422
import TopologyByExample.OpenProblems.Solutions.TbeOp4938
import TopologyByExample.OpenProblems.Solutions.TbeOp4952
import TopologyByExample.OpenProblems.Solutions.TbeOp5168
import TopologyByExample.OpenProblems.Solutions.TbeOp5272
import TopologyByExample.OpenProblems.Solutions.TbeOp5327
import TopologyByExample.OpenProblems.Solutions.TbeOp5357
import TopologyByExample.OpenProblems.Solutions.TbeOp5409
import TopologyByExample.OpenProblems.Solutions.TbeOp5496
import TopologyByExample.OpenProblems.Solutions.TbeOp5516
import TopologyByExample.OpenProblems.Solutions.TbeOp5609
import TopologyByExample.OpenProblems.Solutions.TbeOp5762
import TopologyByExample.OpenProblems.Solutions.TbeOp5975
import TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree
import TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete
import TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone
import TopologyByExample.OpenProblems.Solutions.TbeOp6680.Integers
import TopologyByExample.OpenProblems.Solutions.TbeOp6683
import TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded
import TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaBouquetFacts
import TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi
import TopologyByExample.OpenProblems.Solutions.TorsionLocalOrbits
import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.OpenProblems.TkachukCpVol4
import TopologyByExample.OpenProblems.TopologicalGroups
meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Open-problem solution records against their statements (shard 56)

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

-- TBE-OP-0240 (proved)
example : TopologyByExample.OpenProblems.TopologicalGroups.ArhangelskiiFrechetGroupNonFrechetSquareZFC := TopologyByExample.OpenProblems.Solutions.TbeOp0473.nonfrechet_square
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0473.nonfrechet_square

-- TBE-OP-0243 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.TopologicalGroups.DikranjanShakhmatovSubgroupDimMonotonicity) ∨ (¬ TopologyByExample.OpenProblems.TopologicalGroups.DikranjanShakhmatovSubgroupDimMonotonicity) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.TopologicalGroups.DikranjanShakhmatovSubgroupDimMonotonicity)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.TopologicalGroups.DikranjanShakhmatovSubgroupDimMonotonicity))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0243.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0243.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0243.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0243.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0243.disproved

-- TBE-OP-0441 (disproved)
example : ¬ TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpSquareHereditarilyLindelofDegreeEqual := TopologyByExample.OpenProblems.Solutions.TbeOp0442.disproved0441
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0442.disproved0441

-- TBE-OP-0462 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit2Ch38To55.MegrelishviliUniformlyUniversalSeparableReflexiveBanach) ∨ (¬ TopologyByExample.OpenProblems.Opit2Ch38To55.MegrelishviliUniformlyUniversalSeparableReflexiveBanach) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit2Ch38To55.MegrelishviliUniformlyUniversalSeparableReflexiveBanach)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit2Ch38To55.MegrelishviliUniformlyUniversalSeparableReflexiveBanach))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0462.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0462.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0462.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0462.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0462.disproved

-- TBE-OP-0506 (proved)
example : TopologyByExample.OpenProblems.Opit2Ch18To37.BellamyFiniteDimHiEmbedsFiniteProductPseudoArcs := TopologyByExample.OpenProblems.Bellamy.bellamy_finite_dim_hi
assert_standard_axioms TopologyByExample.OpenProblems.Bellamy.bellamy_finite_dim_hi

-- TBE-OP-0950 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.QagtPartQ1.TallLindelofGDeltaModificationDegreeGtCZfc) ∨ (¬ TopologyByExample.OpenProblems.QagtPartQ1.TallLindelofGDeltaModificationDegreeGtCZfc) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.QagtPartQ1.TallLindelofGDeltaModificationDegreeGtCZfc)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.QagtPartQ1.TallLindelofGDeltaModificationDegreeGtCZfc))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0950.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0950.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0950.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0950.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0950.proved

-- TBE-OP-1000 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.RecentProgress2.ScheepersQNSpaceImpliesCpAlpha1) ∨ (¬ TopologyByExample.OpenProblems.RecentProgress2.ScheepersQNSpaceImpliesCpAlpha1) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.RecentProgress2.ScheepersQNSpaceImpliesCpAlpha1)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.RecentProgress2.ScheepersQNSpaceImpliesCpAlpha1))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1000.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1000.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1000.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1000.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1000.proved

-- TBE-OP-10101 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10101 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op10101
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op10101

-- TBE-OP-10121 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10121 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op10121
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op10121

-- TBE-OP-10564 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10564 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessContinuumSequentialFan.op10564
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessContinuumSequentialFan.op10564

-- TBE-OP-10717 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10717 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase.op10717
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase.op10717

-- TBE-OP-10759 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10759 := TopologyByExample.OpenProblems.Solutions.IntegerGroupExamples.op10759
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IntegerGroupExamples.op10759

-- TBE-OP-10797 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10797 := TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op10797
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op10797

-- TBE-OP-11084 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11084 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op11084
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op11084

-- TBE-OP-1475 (proved)
example : TopologyByExample.OpenProblems.TkachukCpVol4.CpCpHomeoPreservesCardinality := TopologyByExample.OpenProblems.Solutions.TbeOp0843.cardinality
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0843.cardinality

-- TBE-OP-1912 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At161JoinSequentialGroupTopologiesSequential) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At161JoinSequentialGroupTopologiesSequential) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At161JoinSequentialGroupTopologiesSequential)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At161JoinSequentialGroupTopologiesSequential))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1912.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1912.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1912.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1912.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1912.disproved

-- TBE-OP-1914 (proved)
example : TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At322LocallyDieudonneCompleteGroupDieudonneComplete := TopologyByExample.OpenProblems.Solutions.TbeOp1914.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1914.proved

-- TBE-OP-2446 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.SpmAndArxivSurveys.DikranjanImpieriFSigmaCharacterizedSubgroupCircleCountable) ∨ (¬ TopologyByExample.OpenProblems.SpmAndArxivSurveys.DikranjanImpieriFSigmaCharacterizedSubgroupCircleCountable) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.SpmAndArxivSurveys.DikranjanImpieriFSigmaCharacterizedSubgroupCircleCountable)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.SpmAndArxivSurveys.DikranjanImpieriFSigmaCharacterizedSubgroupCircleCountable))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2446.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2446.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp2446.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp2446.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2446.proved

-- TBE-OP-2614 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.UniversalPiOneOneSetForTrueSigmaZeroTwoSets) ∨ (¬ TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.UniversalPiOneOneSetForTrueSigmaZeroTwoSets) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.UniversalPiOneOneSetForTrueSigmaZeroTwoSets)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.UniversalPiOneOneSetForTrueSigmaZeroTwoSets))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2614.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2614.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp2614.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp2614.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2614.proved

-- TBE-OP-3505 (proved)
example : TopologyByExample.OpenProblems.Opit2Ch01To17.GeorgiouIliadisMynardTychonoffRHarmonicNotQSpace := TopologyByExample.OpenProblems.Solutions.TbeOp3505.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3505.proved

-- TBE-OP-3516 (proved)
example : TopologyByExample.OpenProblems.QagtPartQ2.TkachukOffDiagonalSokolovIsCosmic := TopologyByExample.OpenProblems.Solutions.TbeOp3516.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3516.proved

-- TBE-OP-4162 (proved)
example : TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At468SigmaProductRealsOmegaOneMetrizableSelfGrasp := TopologyByExample.OpenProblems.Solutions.SigmaRealGrasp.metrizable_sum
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SigmaRealGrasp.metrizable_sum

-- TBE-OP-4422 (disproved)
example : ¬ TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.ComfortPrecompactAbelianTorsionNoProperDenseSubgroupTwoLtAlpha := TopologyByExample.OpenProblems.Solutions.TbeOp4422.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4422.disproved

-- TBE-OP-4862 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.OtherPropsFrontier08T6AndNotLindelofAndCountCompact)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.OtherPropsFrontier08T6AndNotLindelofAndCountCompact))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.PerfectNormal.independent4862⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.PerfectNormal.independent4862⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.PerfectNormal.independent4862
example : True := (fun _ ↦ trivial) @TopologyByExample.OpenProblems.Solutions.PerfectNormal.models4864

-- TBE-OP-4938 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.TransferProductCompactOpenHomeoGroup := TopologyByExample.OpenProblems.Solutions.TbeOp4938.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4938.disproved

-- TBE-OP-4952 (proved)
example : TopologyByExample.OpenProblems.QagtPartQ3.GeorgiouAlexandroffT0LargeIndGeTwoExactKernelCard := TopologyByExample.OpenProblems.Solutions.TbeOp4952.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4952.proved

-- TBE-OP-4973 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.CompactConnectedCwComplexesRowMUA2x012NotContractibleAndAcyclic := TopologyByExample.Presentation.tbe_op_4973
assert_standard_axioms TopologyByExample.Presentation.tbe_op_4973

-- TBE-OP-5002 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA4x007HereditarilyParacompactAndNotEberleinCompactAnHE82895 := TopologyByExample.OpenProblems.Solutions.CorsonTree.op5002
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.CorsonTree.op5002

-- TBE-OP-5168 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x023RegularAndNotCompletelyRegularAndSeparableAndNoH6EB51E := TopologyByExample.OpenProblems.Solutions.TbeOp5168.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5168.proved

-- TBE-OP-5272 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA7x150NormalAndConnectedAndNotPathConnectedAndNotLocaH4A82E8 := TopologyByExample.OpenProblems.Solutions.TbeOp5272.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5272.proved

-- TBE-OP-5327 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA10x213NotT0AndNormalAndNotCompletelyNormalAndConnectHA6BC03 := TopologyByExample.OpenProblems.Solutions.TbeOp5327.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5327.proved

-- TBE-OP-5357 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x002TotallyPathDisconnectedAndNotDimAtMostOneAndWeaklyH14E460 := TopologyByExample.OpenProblems.Solutions.TbeOp5357.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5357.proved

-- TBE-OP-5409 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA4x057PathConnectedAndNotFixedPointPropertyAndLocallyComH722DF3 := TopologyByExample.OpenProblems.Solutions.TbeOp5409.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5409.proved

-- TBE-OP-5496 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA4x145TotallySeparatedAndNotHasIsolatedPointAndNotHomogeH471DCD := TopologyByExample.OpenProblems.Solutions.TbeOp5496.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5496.proved

-- TBE-OP-5516 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA4x166PathConnectedAndNotContractibleAndNotLocallyCompacHF17B4F := TopologyByExample.OpenProblems.Solutions.TbeOp5516.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5516.proved

-- TBE-OP-5609 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchFortissimoSierpinskiHasAbelianHomeomorphismGroup := TopologyByExample.OpenProblems.Solutions.TbeOp5609.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5609.disproved

-- TBE-OP-5762 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchSwingleArensGlobalHasCountablyCompact := TopologyByExample.OpenProblems.Solutions.TbeOp5762.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5762.disproved

-- TBE-OP-5975 (disproved)
example : ¬ TopologyByExample.OpenProblems.CompactOpenQuestions.CompactOpenGroupFitzpatrickZhouCdhNonPolishMetric := TopologyByExample.OpenProblems.Solutions.TbeOp5975.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5975.disproved

-- TBE-OP-6393 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00100110001100001001000 := TopologyByExample.OpenProblems.Solutions.IncidenceSquares.op6393
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IncidenceSquares.op6393

-- TBE-OP-6419 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00101100001000001001000 := TopologyByExample.OpenProblems.Solutions.ExtendedIncidenceProfiles.op6419
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExtendedIncidenceProfiles.op6419

-- TBE-OP-6606 (disproved)
example : ¬ TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00001100000111101100000 := TopologyByExample.OpenProblems.Solutions.TorsionLocalOrbits.op6606
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TorsionLocalOrbits.op6606

-- TBE-OP-6676 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6676 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6676
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6676

-- TBE-OP-6686 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6686 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op6686
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op6686

-- TBE-OP-6727 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6727 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6727
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6727

-- TBE-OP-6743 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6743 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6743
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6743

-- TBE-OP-6750 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6750 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op6750
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op6750

-- TBE-OP-6755 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6755 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6755
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6755

-- TBE-OP-6810 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6810 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6810
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6810

-- TBE-OP-6853 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6853 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op6853
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op6853

-- TBE-OP-6885 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6885 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op6885
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op6885

-- TBE-OP-6905 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6905 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op6905
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op6905

-- TBE-OP-7103 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7103 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7103
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7103

-- TBE-OP-7153 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7153 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op7153
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op7153

-- TBE-OP-7183 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7183 := TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op7183
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op7183

-- TBE-OP-7346 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7346 := TopologyByExample.OpenProblems.Solutions.OrderedRigidity.op7346
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.OrderedRigidity.op7346

-- TBE-OP-7359 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7359 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7359
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7359

-- TBE-OP-7417 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7417 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op7417
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op7417

-- TBE-OP-7479 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7479 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7479
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7479

-- TBE-OP-7489 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7489 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7489
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7489

-- TBE-OP-7537 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7537 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7537
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7537

-- TBE-OP-7650 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7650 := TopologyByExample.OpenProblems.Solutions.SigmaGroup.op7650
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SigmaGroup.op7650

-- TBE-OP-7653 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7653 := TopologyByExample.OpenProblems.Solutions.SigmaGroup.op7653
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SigmaGroup.op7653

-- TBE-OP-7706 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7706 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7706
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7706

-- TBE-OP-7809 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7809 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7809
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7809

-- TBE-OP-7824 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7824 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op7824
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op7824

-- TBE-OP-7888 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7888 := TopologyByExample.OpenProblems.Solutions.OrderedRigidity.op7888
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.OrderedRigidity.op7888

-- TBE-OP-7975 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7975 := TopologyByExample.OpenProblems.Solutions.SigmaGroup.op7975
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SigmaGroup.op7975

-- TBE-OP-8184 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8184 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8184
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8184

-- TBE-OP-8198 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8198 := TopologyByExample.OpenProblems.Solutions.KnasterBetaBouquetExamples.op8198
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.KnasterBetaBouquetExamples.op8198

-- TBE-OP-8286 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8286 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.op8286
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.op8286

-- TBE-OP-8386 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8386 := TopologyByExample.OpenProblems.Solutions.SigmaGroup.op8386
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SigmaGroup.op8386

-- TBE-OP-8592 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8592 := TopologyByExample.OpenProblems.Solutions.HereditaryCovering.op8592
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.HereditaryCovering.op8592

-- TBE-OP-8985 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8985 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedHomogeneousCellularity.op8985
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedHomogeneousCellularity.op8985

-- TBE-OP-9203 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9203 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessContinuumSequentialFan.op9203
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessContinuumSequentialFan.op9203

-- TBE-OP-9502 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9502 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op9502
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op9502

-- TBE-OP-9564 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9564 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases.op9564
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases.op9564

-- TBE-OP-9958 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9958 := TopologyByExample.OpenProblems.Solutions.CantorSpikeSweep.op9958
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.CantorSpikeSweep.op9958
