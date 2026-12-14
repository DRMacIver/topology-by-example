/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Axioms.Independence.CH
import TopologyByExample.Forcing.Bridge.Basic
import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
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
import TopologyByExample.OpenProblems.FrontierMined.NamedDEF
import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.OpenProblems.GeneralAndOrdered
import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
import TopologyByExample.OpenProblems.Opit1SetTheoretic
import TopologyByExample.OpenProblems.Opit2Ch57To70
import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.SelectionAndReals
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedUltrafilterDiscreteExt
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.HomeoIncidenceSpectrum
import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Independence
import TopologyByExample.OpenProblems.Solutions.PolishReuse
import TopologyByExample.OpenProblems.Solutions.RigidDispersion
import TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact
import TopologyByExample.OpenProblems.Solutions.TbeOp0300
import TopologyByExample.OpenProblems.Solutions.TbeOp0581
import TopologyByExample.OpenProblems.Solutions.TbeOp0676
import TopologyByExample.OpenProblems.Solutions.TbeOp0773
import TopologyByExample.OpenProblems.Solutions.TbeOp0901
import TopologyByExample.OpenProblems.Solutions.TbeOp1286
import TopologyByExample.OpenProblems.Solutions.TbeOp1488
import TopologyByExample.OpenProblems.Solutions.TbeOp1493
import TopologyByExample.OpenProblems.Solutions.TbeOp1502
import TopologyByExample.OpenProblems.Solutions.TbeOp2326
import TopologyByExample.OpenProblems.Solutions.TbeOp2572
import TopologyByExample.OpenProblems.Solutions.TbeOp2661
import TopologyByExample.OpenProblems.Solutions.TbeOp3799
import TopologyByExample.OpenProblems.Solutions.TbeOp3867
import TopologyByExample.OpenProblems.Solutions.TbeOp4343
import TopologyByExample.OpenProblems.Solutions.TbeOp4388
import TopologyByExample.OpenProblems.Solutions.TbeOp4487
import TopologyByExample.OpenProblems.Solutions.TbeOp4831
import TopologyByExample.OpenProblems.Solutions.TbeOp5039
import TopologyByExample.OpenProblems.Solutions.TbeOp5040
import TopologyByExample.OpenProblems.Solutions.TbeOp5081
import TopologyByExample.OpenProblems.Solutions.TbeOp5087
import TopologyByExample.OpenProblems.Solutions.TbeOp5128
import TopologyByExample.OpenProblems.Solutions.TbeOp5130
import TopologyByExample.OpenProblems.Solutions.TbeOp5268
import TopologyByExample.OpenProblems.Solutions.TbeOp5281
import TopologyByExample.OpenProblems.Solutions.TbeOp5511
import TopologyByExample.OpenProblems.Solutions.TbeOp5514
import TopologyByExample.OpenProblems.Solutions.TbeOp5531
import TopologyByExample.OpenProblems.Solutions.TbeOp5542
import TopologyByExample.OpenProblems.Solutions.TbeOp5557
import TopologyByExample.OpenProblems.Solutions.TbeOp5607
import TopologyByExample.OpenProblems.Solutions.TbeOp5672
import TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree
import TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single
import TopologyByExample.OpenProblems.Solutions.TbeOp6663
import TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric
import TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup
import TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational
import TopologyByExample.OpenProblems.Solutions.TbeOp6680.Tips
import TopologyByExample.OpenProblems.Solutions.TbeOp6683.UltraCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded
import TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant
import TopologyByExample.OpenProblems.Solutions.TbeOp6698.Cells
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists
import TopologyByExample.OpenProblems.Solutions.TbeOp6717
import TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star
import TopologyByExample.OpenProblems.Solutions.TorsionLocalOrbits
import TopologyByExample.OpenProblems.Solutions.TreeProfiles
import TopologyByExample.OpenProblems.Solutions.UltrafilterIncidenceProfiles
import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.OpenProblems.TopologicalGroups
meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Open-problem solution records against their statements (shard 16)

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

-- TBE-OP-0300 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.VanDouwenMonotonicallyNormalIsKZero) ∨ (¬ TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.VanDouwenMonotonicallyNormalIsKZero) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.VanDouwenMonotonicallyNormalIsKZero)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.VanDouwenMonotonicallyNormalIsKZero))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0300.not_vanDouwenMonotonicallyNormalIsKZero
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0300.not_vanDouwenMonotonicallyNormalIsKZero)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0300.not_vanDouwenMonotonicallyNormalIsKZero⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0300.not_vanDouwenMonotonicallyNormalIsKZero⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0300.not_vanDouwenMonotonicallyNormalIsKZero

-- TBE-OP-0581 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.ComfortCountablyCompactHomogeneousNonCCSquareZfc) ∨ (¬ TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.ComfortCountablyCompactHomogeneousNonCCSquareZfc) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.ComfortCountablyCompactHomogeneousNonCCSquareZfc)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.ComfortCountablyCompactHomogeneousNonCCSquareZfc))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0581.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0581.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0581.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0581.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0581.proved

-- TBE-OP-0676 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit2Ch57To70.MoscowTopologicalGroupProductDimExceedsSum) ∨ (¬ TopologyByExample.OpenProblems.Opit2Ch57To70.MoscowTopologicalGroupProductDimExceedsSum) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit2Ch57To70.MoscowTopologicalGroupProductDimExceedsSum)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit2Ch57To70.MoscowTopologicalGroupProductDimExceedsSum))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0676.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0676.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0676.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0676.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0676.proved

-- TBE-OP-0773 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.SelectionAndReals.MeagreAdditiveProductClosed) ∨ (¬ TopologyByExample.OpenProblems.SelectionAndReals.MeagreAdditiveProductClosed) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.SelectionAndReals.MeagreAdditiveProductClosed)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.SelectionAndReals.MeagreAdditiveProductClosed))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0773.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0773.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0773.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0773.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0773.proved

-- TBE-OP-0901 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.TopologicalGroups.MoscowLindelofGroupProductDimFormula) ∨ (¬ TopologyByExample.OpenProblems.TopologicalGroups.MoscowLindelofGroupProductDimFormula) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.TopologicalGroups.MoscowLindelofGroupProductDimFormula)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.TopologicalGroups.MoscowLindelofGroupProductDimFormula))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0901.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0901.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0901.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0901.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0901.disproved

-- TBE-OP-10421 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10421 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric.op10421
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric.op10421

-- TBE-OP-10437 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10437 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op10437
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op10437

-- TBE-OP-10549 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10549 := TopologyByExample.OpenProblems.Solutions.ForkTipsExamples.op10549
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ForkTipsExamples.op10549

-- TBE-OP-1286 (proved)
example : TopologyByExample.OpenProblems.QagtPartQ2.HrusakMezaUniversalAnalyticIdeal := TopologyByExample.OpenProblems.Solutions.TbeOp1286.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1286.proved

-- TBE-OP-1488 (disproved)
example : ¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At161JoinCountablyTightGroupTopologiesCountablyTight := TopologyByExample.OpenProblems.Solutions.TbeOp1488.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1488.disproved

-- TBE-OP-1493 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At341FirstCountableOmegaNarrowRegularParaSeparable) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At341FirstCountableOmegaNarrowRegularParaSeparable) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At341FirstCountableOmegaNarrowRegularParaSeparable)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At341FirstCountableOmegaNarrowRegularParaSeparable))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1493.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1493.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1493.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1493.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1493.proved

-- TBE-OP-1502 (disproved)
example : ¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At5110PreimageSubgroupMetrizableQuotientLindelofGroup := TopologyByExample.OpenProblems.Solutions.TbeOp1502.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1502.disproved

-- TBE-OP-1899 (disproved)
example : ¬ TopologyByExample.OpenProblems.TkachukCpOpenProblems.PerfectlyNormalCompactCpSigmaCompactImageCountableNetwork := TopologyByExample.OpenProblems.Solutions.TbeOp1899.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1899.disproved

-- TBE-OP-2572 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit1SetTheoretic.WatsonHomeomorphicCompactHausdorffT1Complementary) ∨ (¬ TopologyByExample.OpenProblems.Opit1SetTheoretic.WatsonHomeomorphicCompactHausdorffT1Complementary) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit1SetTheoretic.WatsonHomeomorphicCompactHausdorffT1Complementary)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit1SetTheoretic.WatsonHomeomorphicCompactHausdorffT1Complementary))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2572.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2572.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp2572.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp2572.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2572.proved

-- TBE-OP-2661 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.GeneralAndOrdered.LawsonMisloveIteratedDualTopologyStabilizes) ∨ (¬ TopologyByExample.OpenProblems.GeneralAndOrdered.LawsonMisloveIteratedDualTopologyStabilizes) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.GeneralAndOrdered.LawsonMisloveIteratedDualTopologyStabilizes)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.GeneralAndOrdered.LawsonMisloveIteratedDualTopologyStabilizes))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2661.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2661.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp2661.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp2661.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2661.proved

-- TBE-OP-3799 (disproved)
example : ¬ TopologyByExample.OpenProblems.QagtPartQ3.ChatyrkoKarassevDoubleArrowPlusCantorPowerCdh := TopologyByExample.OpenProblems.Solutions.TbeOp3799.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3799.disproved

-- TBE-OP-3867 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoRetractOfCoSoberIsCoSober) ∨ (¬ TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoRetractOfCoSoberIsCoSober) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoRetractOfCoSoberIsCoSober)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoRetractOfCoSoberIsCoSober))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3867.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3867.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp3867.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp3867.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3867.disproved

-- TBE-OP-4343 (disproved)
example : ¬ TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlK03WeaklySigmaDiscreteConnectedNormal := TopologyByExample.OpenProblems.Solutions.TbeOp4343.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4343.disproved

-- TBE-OP-4388 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.QagtPartQ2.GeorgiouCompactOpenCoincidesRealPower) ∨ (¬ TopologyByExample.OpenProblems.QagtPartQ2.GeorgiouCompactOpenCoincidesRealPower) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.QagtPartQ2.GeorgiouCompactOpenCoincidesRealPower)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.QagtPartQ2.GeorgiouCompactOpenCoincidesRealPower))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4388.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4388.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp4388.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp4388.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4388.proved

-- TBE-OP-4487 (proved)
example : TopologyByExample.OpenProblems.QagtPartQ1.ArhangelskiiThompsonFourPointCleavableOverTriodEmbeds := TopologyByExample.OpenProblems.Solutions.TbeOp4487.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4487.proved

-- TBE-OP-4831 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropsFrontier01T5AndCountCompactAndNotWlc := TopologyByExample.OpenProblems.Solutions.TbeOp4831.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4831.proved

-- TBE-OP-4866 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.OtherPropsFrontier12T6AndNotSigmaCompactAndCountCompact)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.OtherPropsFrontier12T6AndNotSigmaCompactAndCountCompact))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.PerfectNormal.independent4866⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.PerfectNormal.independent4866⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.PerfectNormal.independent4866
example : True := (fun _ ↦ trivial) @TopologyByExample.OpenProblems.Solutions.PerfectNormal.models4864

-- TBE-OP-5039 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x026NotCountableHomeomorphismGroupAndStrongly2HHF4216B := TopologyByExample.OpenProblems.Solutions.TbeOp5039.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5039.proved

-- TBE-OP-5040 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA2x027NotFinitelyManyOrbitsAndStronglyLocallyHomogeneous := TopologyByExample.OpenProblems.Solutions.TbeOp5040.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5040.proved

-- TBE-OP-5081 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x068NotFinitelyManyOrbitsAndNotT1AndNotConnected := TopologyByExample.OpenProblems.Solutions.TbeOp5081.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5081.proved

-- TBE-OP-5087 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x074NotCompactOpenHomeoGroupAndNotBihomogeneousH1879BD := TopologyByExample.OpenProblems.Solutions.TbeOp5087.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5087.proved

-- TBE-OP-5128 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.NonHausdorffDomainTheoryRowMUA4x009T1AndNotWellFilteredAndFirstCountableAndBaire := TopologyByExample.OpenProblems.Solutions.TbeOp5128.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5128.proved

-- TBE-OP-5130 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.NonHausdorffDomainTheoryRowMUA4x012ScottAndNotCompactOpenBasisAndCountablHEE2630 := TopologyByExample.OpenProblems.Solutions.TbeOp5130.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5130.proved

-- TBE-OP-5268 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA6x146RegularAndNotNormalAndConnectedAndSeparableAndCH65A47B := TopologyByExample.OpenProblems.Solutions.TbeOp5268.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5268.proved

-- TBE-OP-5281 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA8x159T2AndNotUrysohnAndConnectedAndNotPathConnectedAH148641 := TopologyByExample.OpenProblems.Solutions.TbeOp5281.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5281.proved

-- TBE-OP-5364 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x009NotHasCountableDispersionSetAndFixedPointPropertyAHF557BD := TopologyByExample.OpenProblems.Solutions.TbeOp5364.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5364.proved

-- TBE-OP-5388 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x035NotPathConnectedAndNotHasIsolatedPointAndRigid := TopologyByExample.OpenProblems.Solutions.PolishReuse.op5388
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.PolishReuse.op5388

-- TBE-OP-5398 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA4x046ConnectedAndNotPathConnectedAndTotallyPathDisconneH35F2D0 := TopologyByExample.OpenProblems.Solutions.TbeOp5398.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5398.proved

-- TBE-OP-5531 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchAttachedKnasterOmegaOneBouquetHasCountablyCompact := TopologyByExample.OpenProblems.Solutions.TbeOp5531.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5531.disproved

-- TBE-OP-5542 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchBridgeTreeBingHHasFirstCountable := TopologyByExample.OpenProblems.Solutions.TbeOp5542.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5542.disproved

-- TBE-OP-5557 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchClosedLongRayHasBihomogeneous := TopologyByExample.OpenProblems.Solutions.TbeOp5557.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5557.disproved

-- TBE-OP-5607 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchFigureEightHasHasCountableDispersionSet := TopologyByExample.OpenProblems.Solutions.TbeOp5607.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5607.proved

-- TBE-OP-5672 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchModifiedTelophaseHasWellFiltered := TopologyByExample.OpenProblems.Solutions.TbeOp5672.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5672.proved

-- TBE-OP-6170 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00000010011100001011000 := TopologyByExample.OpenProblems.Solutions.TreeProfiles.op6170
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TreeProfiles.op6170

-- TBE-OP-6451 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00111000001000001001000 := TopologyByExample.OpenProblems.Solutions.UltrafilterIncidenceProfiles.op6451
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.UltrafilterIncidenceProfiles.op6451

-- TBE-OP-6563 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00001000000100001000000 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.HomeoIncidenceSpectrum.op6563
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.HomeoIncidenceSpectrum.op6563

-- TBE-OP-6598 (disproved)
example : ¬ TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00001100000101001100000 := TopologyByExample.OpenProblems.Solutions.TorsionLocalOrbits.op6598
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TorsionLocalOrbits.op6598

-- TBE-OP-6826 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6826 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6826
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6826

-- TBE-OP-6841 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6841 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op6841
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op6841

-- TBE-OP-6843 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6843)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6843))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp6717.op6843⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp6717.op6843⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6717.op6843
example : True := (fun _ ↦ trivial) @TopologyByExample.Forcing.powerAleph1EqContinuumIndependentOfZFC

-- TBE-OP-6869 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6869 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6869
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6869

-- TBE-OP-6902 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6902 := TopologyByExample.OpenProblems.Solutions.TbeOp6698.Cells.op6902
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6698.Cells.op6902

-- TBE-OP-6920 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6920 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6920
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6920

-- TBE-OP-6923 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6923 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op6923
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op6923

-- TBE-OP-6928 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6928 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op6928
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op6928

-- TBE-OP-7009 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7009 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7009
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7009

-- TBE-OP-7030 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7030 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7030
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7030

-- TBE-OP-7134 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7134 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op7134
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op7134

-- TBE-OP-7271 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7271 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7271
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7271

-- TBE-OP-7382 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7382 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7382
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7382

-- TBE-OP-7401 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7401 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedUltrafilterDiscreteExt.op7401
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedUltrafilterDiscreteExt.op7401

-- TBE-OP-7495 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7495 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7495
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7495

-- TBE-OP-7563 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7563 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7563
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7563

-- TBE-OP-7621 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7621 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op7621
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op7621

-- TBE-OP-7719 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7719 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op7719
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op7719

-- TBE-OP-7781 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7781 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7781
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7781

-- TBE-OP-8007 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8007 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8007
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8007

-- TBE-OP-8125 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8125 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8125
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8125

-- TBE-OP-8484 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8484 := TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact.disproved8484
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact.disproved8484

-- TBE-OP-8572 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8572 := TopologyByExample.OpenProblems.Solutions.TbeOp6698.Cells.op8572
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6698.Cells.op8572

-- TBE-OP-8722 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8722 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.UltraCases.op8722
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.UltraCases.op8722

-- TBE-OP-8776 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8776 := TopologyByExample.OpenProblems.Solutions.TbeOp6663.op8776
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6663.op8776

-- TBE-OP-8882 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8882 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8882
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8882

-- TBE-OP-9193 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9193 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op9193
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op9193

-- TBE-OP-9196 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9196 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op9196
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op9196

-- TBE-OP-9356 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9356 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single.op9356
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single.op9356

-- TBE-OP-9951 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9951 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single.op9951
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single.op9951
