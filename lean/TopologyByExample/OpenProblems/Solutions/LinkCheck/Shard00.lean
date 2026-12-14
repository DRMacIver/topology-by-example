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
import TopologyByExample.OpenProblems.CompactaAndHomogeneity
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
import TopologyByExample.OpenProblems.FrontierMined.NamedGHI
import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
import TopologyByExample.OpenProblems.FrontierMined.NamedRS
import TopologyByExample.OpenProblems.FrontierMined.NamedTUVWXYZ
import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.OpenProblems.RecentProgress3Part2
import TopologyByExample.OpenProblems.Solutions.CardinalRowReuse
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedUltrafilterDiscreteExt
import TopologyByExample.OpenProblems.Solutions.FewerThanContinuumCountablyMetacompact
import TopologyByExample.OpenProblems.Solutions.HeSolutions
import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Nonseparable
import TopologyByExample.OpenProblems.Solutions.PolMetric
import TopologyByExample.OpenProblems.Solutions.RealPowerGenerators
import TopologyByExample.OpenProblems.Solutions.RigidDispersion
import TopologyByExample.OpenProblems.Solutions.SigmaGroup.SigmaCases
import TopologyByExample.OpenProblems.Solutions.TbeOp0244
import TopologyByExample.OpenProblems.Solutions.TbeOp0454
import TopologyByExample.OpenProblems.Solutions.TbeOp0627
import TopologyByExample.OpenProblems.Solutions.TbeOp0853
import TopologyByExample.OpenProblems.Solutions.TbeOp1611
import TopologyByExample.OpenProblems.Solutions.TbeOp1612
import TopologyByExample.OpenProblems.Solutions.TbeOp1713
import TopologyByExample.OpenProblems.Solutions.TbeOp1778
import TopologyByExample.OpenProblems.Solutions.TbeOp1915
import TopologyByExample.OpenProblems.Solutions.TbeOp2366
import TopologyByExample.OpenProblems.Solutions.TbeOp2708
import TopologyByExample.OpenProblems.Solutions.TbeOp2873
import TopologyByExample.OpenProblems.Solutions.TbeOp3191
import TopologyByExample.OpenProblems.Solutions.TbeOp4163
import TopologyByExample.OpenProblems.Solutions.TbeOp4268
import TopologyByExample.OpenProblems.Solutions.TbeOp4283
import TopologyByExample.OpenProblems.Solutions.TbeOp4901
import TopologyByExample.OpenProblems.Solutions.TbeOp4936
import TopologyByExample.OpenProblems.Solutions.TbeOp5049
import TopologyByExample.OpenProblems.Solutions.TbeOp5083
import TopologyByExample.OpenProblems.Solutions.TbeOp5107
import TopologyByExample.OpenProblems.Solutions.TbeOp5195
import TopologyByExample.OpenProblems.Solutions.TbeOp5274
import TopologyByExample.OpenProblems.Solutions.TbeOp5301
import TopologyByExample.OpenProblems.Solutions.TbeOp5339
import TopologyByExample.OpenProblems.Solutions.TbeOp5390
import TopologyByExample.OpenProblems.Solutions.TbeOp5443
import TopologyByExample.OpenProblems.Solutions.TbeOp5539
import TopologyByExample.OpenProblems.Solutions.TbeOp5546
import TopologyByExample.OpenProblems.Solutions.TbeOp5574
import TopologyByExample.OpenProblems.Solutions.TbeOp5626
import TopologyByExample.OpenProblems.Solutions.TbeOp5648
import TopologyByExample.OpenProblems.Solutions.TbeOp5663
import TopologyByExample.OpenProblems.Solutions.TbeOp5719
import TopologyByExample.OpenProblems.Solutions.TbeOp5774
import TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree
import TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete
import TopologyByExample.OpenProblems.Solutions.TbeOp6663
import TopologyByExample.OpenProblems.Solutions.TbeOp6663.PunctureCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric
import TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone
import TopologyByExample.OpenProblems.Solutions.TbeOp6674.Punctures
import TopologyByExample.OpenProblems.Solutions.TbeOp6680
import TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded
import TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.PlankFacts
import TopologyByExample.OpenProblems.Solutions.TbeOp6717
import TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star
import TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi
import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.OpenProblems.TopologicalGroups
meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Open-problem solution records against their statements (shard 00)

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

-- TBE-OP-0244 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.TopologicalGroups.LeidermanMorrisTkachenkoSeparableQuotientLocallyCompact) ∨ (¬ TopologyByExample.OpenProblems.TopologicalGroups.LeidermanMorrisTkachenkoSeparableQuotientLocallyCompact) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.TopologicalGroups.LeidermanMorrisTkachenkoSeparableQuotientLocallyCompact)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.TopologicalGroups.LeidermanMorrisTkachenkoSeparableQuotientLocallyCompact))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0244.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0244.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0244.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0244.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0244.disproved

-- TBE-OP-0705 (disproved)
example : ¬ TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.DeGrootMetricCharacterizationOfDimension := TopologyByExample.OpenProblems.Solutions.PolMetric.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.PolMetric.disproved

-- TBE-OP-0841 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpLindelofImpliesHewittRealcompactificationLindelof) ∨ (¬ TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpLindelofImpliesHewittRealcompactificationLindelof) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpLindelofImpliesHewittRealcompactificationLindelof)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpLindelofImpliesHewittRealcompactificationLindelof))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0627.disproved_hewitt
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0627.disproved_hewitt)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0627.disproved_hewitt⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0627.disproved_hewitt⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0627.disproved_hewitt

-- TBE-OP-0853 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At331RegularParaGDeltaPointsSubmetrizable) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At331RegularParaGDeltaPointsSubmetrizable) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At331RegularParaGDeltaPointsSubmetrizable)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At331RegularParaGDeltaPointsSubmetrizable))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0853.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0853.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0853.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0853.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0853.disproved

-- TBE-OP-10080 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10080 := TopologyByExample.OpenProblems.Solutions.TbeOp6680.op10080
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6680.op10080

-- TBE-OP-10143 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10143 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op10143
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op10143

-- TBE-OP-10464 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10464 := TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op10464
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op10464

-- TBE-OP-10816 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10816 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op10816
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op10816

-- TBE-OP-1135 (disproved)
example : ¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.CompactGroupDenseCountablyCompactCountablyTightSubgroup := TopologyByExample.OpenProblems.Solutions.TbeOp0454.not_denseCountablyCompactCountablyTightSubgroup
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0454.not_denseCountablyCompactCountablyTightSubgroup

-- TBE-OP-1414 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoLocallyCompactScottSober) ∨ (¬ TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoLocallyCompactScottSober) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoLocallyCompactScottSober)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoLocallyCompactScottSober))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.HeSolutions.op1414
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.HeSolutions.op1414)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.HeSolutions.op1414⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.HeSolutions.op1414⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.HeSolutions.op1414

-- TBE-OP-1611 (disproved)
example : ¬ TopologyByExample.OpenProblems.Opit2Ch01To17.GutevNoguraCoarsestTopologyForWeakSelection := TopologyByExample.OpenProblems.Solutions.TbeOp1611.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1611.disproved

-- TBE-OP-1612 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit2Ch01To17.GutevNoguraSecondCountableTotallyDisconnectedCompactSelection) ∨ (¬ TopologyByExample.OpenProblems.Opit2Ch01To17.GutevNoguraSecondCountableTotallyDisconnectedCompactSelection) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit2Ch01To17.GutevNoguraSecondCountableTotallyDisconnectedCompactSelection)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit2Ch01To17.GutevNoguraSecondCountableTotallyDisconnectedCompactSelection))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1612.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1612.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1612.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1612.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1612.proved

-- TBE-OP-1713 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.CoherentCSequenceWithSpecialWalkTree) ∨ (¬ TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.CoherentCSequenceWithSpecialWalkTree) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.CoherentCSequenceWithSpecialWalkTree)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.CoherentCSequenceWithSpecialWalkTree))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1713.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1713.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1713.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1713.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1713.proved

-- TBE-OP-1778 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.CompactaAndHomogeneity.FitzpatrickZhouZfcCdhMetricNotPolish) ∨ (¬ TopologyByExample.OpenProblems.CompactaAndHomogeneity.FitzpatrickZhouZfcCdhMetricNotPolish) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.CompactaAndHomogeneity.FitzpatrickZhouZfcCdhMetricNotPolish)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.CompactaAndHomogeneity.FitzpatrickZhouZfcCdhMetricNotPolish))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1778.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1778.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1778.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1778.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1778.proved

-- TBE-OP-1915 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At338OpenHomParaMetrizableKernelAndRangeMetrizable) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At338OpenHomParaMetrizableKernelAndRangeMetrizable) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At338OpenHomParaMetrizableKernelAndRangeMetrizable)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At338OpenHomParaMetrizableKernelAndRangeMetrizable))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1915.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1915.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1915.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1915.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1915.disproved

-- TBE-OP-2366 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.FirstCountableTychonoffParatopologicalGroupDieudonneComplete) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.FirstCountableTychonoffParatopologicalGroupDieudonneComplete) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.FirstCountableTychonoffParatopologicalGroupDieudonneComplete)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.FirstCountableTychonoffParatopologicalGroupDieudonneComplete))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2366.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2366.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp2366.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp2366.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2366.proved

-- TBE-OP-2708 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.QagtPartQ2.TkachukSubspaceSigmaProdFirstCountablePointCountablePiBase) ∨ (¬ TopologyByExample.OpenProblems.QagtPartQ2.TkachukSubspaceSigmaProdFirstCountablePointCountablePiBase) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.QagtPartQ2.TkachukSubspaceSigmaProdFirstCountablePointCountablePiBase)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.QagtPartQ2.TkachukSubspaceSigmaProdFirstCountablePointCountablePiBase))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2708.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2708.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp2708.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp2708.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2708.disproved

-- TBE-OP-2873 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.SpmAndArxivSurveys.DikranjanImpieriCharacterizedSubgroupCircleNotGDeltaSigma) ∨ (¬ TopologyByExample.OpenProblems.SpmAndArxivSurveys.DikranjanImpieriCharacterizedSubgroupCircleNotGDeltaSigma) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.SpmAndArxivSurveys.DikranjanImpieriCharacterizedSubgroupCircleNotGDeltaSigma)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.SpmAndArxivSurveys.DikranjanImpieriCharacterizedSubgroupCircleNotGDeltaSigma))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2873.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2873.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp2873.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp2873.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2873.proved

-- TBE-OP-3191 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.RecentProgress2.ShakhmatovCpRamseyEquivAlpha2) ∨ (¬ TopologyByExample.OpenProblems.RecentProgress2.ShakhmatovCpRamseyEquivAlpha2) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.RecentProgress2.ShakhmatovCpRamseyEquivAlpha2)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.RecentProgress2.ShakhmatovCpRamseyEquivAlpha2))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3191.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3191.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp3191.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp3191.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3191.proved

-- TBE-OP-3925 (disproved)
example : ¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At466RealPowerOmegaOneLocallyCompactSelfGrasp := TopologyByExample.OpenProblems.Solutions.RealPowerGenerators.noLocallyCompactSum
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RealPowerGenerators.noLocallyCompactSum

-- TBE-OP-4163 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At519ProductTwoOmegaNarrowSubsetsParaOmegaNarrow) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At519ProductTwoOmegaNarrowSubsetsParaOmegaNarrow) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At519ProductTwoOmegaNarrowSubsetsParaOmegaNarrow)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At519ProductTwoOmegaNarrowSubsetsParaOmegaNarrow))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4163.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4163.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp4163.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp4163.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4163.proved

-- TBE-OP-4268 (proved)
example : TopologyByExample.OpenProblems.PearlTopologyProceedings2.OxfordLudwigQ3NonNormalHeightTwoSmallClosedSeparated := TopologyByExample.OpenProblems.Solutions.TbeOp4268.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4268.proved

-- TBE-OP-4283 (proved)
example : TopologyByExample.OpenProblems.RecentProgress3Part2.GutevNonseparableMetricWijsmanSelection := TopologyByExample.OpenProblems.Solutions.TbeOp4283.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4283.proved

-- TBE-OP-4901 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.NonHausdorffFrontierSecondCountableScottNotLocallyCompact := TopologyByExample.OpenProblems.Solutions.TbeOp4901.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4901.proved

-- TBE-OP-4936 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.TransferCountablePowerReflectsArcConnected := TopologyByExample.OpenProblems.Solutions.TbeOp4936.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4936.disproved

-- TBE-OP-4945 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffFrontierNotSeparablePerfectlyNormal)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffFrontierNotSeparablePerfectlyNormal))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.PerfectNormal.independent4945⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.PerfectNormal.independent4945⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.PerfectNormal.independent4945
example : True := (fun _ ↦ trivial) @TopologyByExample.OpenProblems.Solutions.PerfectNormal.models4829

-- TBE-OP-5000 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x005NotMetrizableAndNotContainsBetaNatAndDyadic)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.CompactHausdorffRowMUA3x005NotMetrizableAndNotContainsBetaNatAndDyadic))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.CardinalRowReuse.op5000⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.CardinalRowReuse.op5000⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.CardinalRowReuse.op5000
example : True := (fun _ ↦ trivial) @TopologyByExample.Forcing.chIndependentOfZFC

-- TBE-OP-5049 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x036CompactOpenHomeoGroupAndCountableDenseHomogH7ABCA2 := TopologyByExample.OpenProblems.Solutions.TbeOp5049.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5049.proved

-- TBE-OP-5083 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x070NotCountableHomeomorphismGroupAndStrongly2HH2D3268 := TopologyByExample.OpenProblems.Solutions.TbeOp5083.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5083.proved

-- TBE-OP-5107 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x094NotFinitelyManyOrbitsAndT1AndNotT2 := TopologyByExample.OpenProblems.Solutions.TbeOp5107.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5107.proved

-- TBE-OP-5195 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA6x058NotRegularAndNormalAndConnectedAndNotPathConnecHFB69D6 := TopologyByExample.OpenProblems.Solutions.TbeOp5195.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5195.proved

-- TBE-OP-5274 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA7x152T1AndNormalAndNotTotallyDisconnectedAndSeparablHFAFDFE := TopologyByExample.OpenProblems.Solutions.TbeOp5274.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5274.proved

-- TBE-OP-5301 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA7x180T1AndPerfectlyNormalAndConnectedAndNotPathConneH16EF2D := TopologyByExample.OpenProblems.Solutions.TbeOp5301.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5301.proved

-- TBE-OP-5339 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA8x225T1AndNormalAndNotPathConnectedAndNotTotallySepaH283B6F := TopologyByExample.OpenProblems.Solutions.TbeOp5339.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5339.proved

-- TBE-OP-5390 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x037NotHasCountableDispersionSetAndCountableDenseHomogH0E7278 := TopologyByExample.OpenProblems.Solutions.TbeOp5390.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5390.proved

-- TBE-OP-5443 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA4x092NotConnectedAndNotLocallyConnectedAndNotTotallyDisH8938C2 := TopologyByExample.OpenProblems.Solutions.TbeOp5443.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5443.proved

-- TBE-OP-5539 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchBingHBernsteinSpaceHasFirstCountable := TopologyByExample.OpenProblems.Solutions.TbeOp5539.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5539.disproved

-- TBE-OP-5546 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchBridgeTreeOrdinalHasCountablyCompact := TopologyByExample.OpenProblems.Solutions.TbeOp5546.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5546.disproved

-- TBE-OP-5574 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchConnectedEberleinCombHasLocallyPathConnected := TopologyByExample.OpenProblems.Solutions.TbeOp5574.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5574.proved

-- TBE-OP-5626 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchHewittTpdRudinBernsteinHasSeparable := TopologyByExample.OpenProblems.Solutions.TbeOp5626.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5626.disproved

-- TBE-OP-5648 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchKnasterNonUrysohnBouquetHasCountablyCompact := TopologyByExample.OpenProblems.Solutions.TbeOp5648.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5648.disproved

-- TBE-OP-5663 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchMisraE0HasFiniteHomeomorphismGroup := TopologyByExample.OpenProblems.Solutions.TbeOp5663.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5663.disproved

-- TBE-OP-5719 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchRealsCocountablePointHasCoreCompact := TopologyByExample.OpenProblems.Solutions.TbeOp5719.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5719.disproved

-- TBE-OP-5772 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchTopologistsSineCurveChainHasDimAtMostOne := TopologyByExample.OpenProblems.Solutions.TbeOp5772.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5772.proved

-- TBE-OP-6756 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6756 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op6756
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op6756

-- TBE-OP-6767 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6767 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6767
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6767

-- TBE-OP-6800 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6800 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6800
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6800

-- TBE-OP-7001 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7001 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7001
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7001

-- TBE-OP-7135 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7135 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedUltrafilterDiscreteExt.op7135
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedUltrafilterDiscreteExt.op7135

-- TBE-OP-7140 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7140 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7140
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7140

-- TBE-OP-7148 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7148 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7148
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7148

-- TBE-OP-7202 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7202 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op7202
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op7202

-- TBE-OP-7426 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7426 := TopologyByExample.OpenProblems.Solutions.TbeOp6663.op7426
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6663.op7426

-- TBE-OP-7436 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7436 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7436
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7436

-- TBE-OP-7493 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7493 := TopologyByExample.OpenProblems.Solutions.SigmaGroup.op7493
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SigmaGroup.op7493

-- TBE-OP-7515 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7515 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7515
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7515

-- TBE-OP-7516 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7516 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7516
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7516

-- TBE-OP-7543 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7543 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op7543
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op7543

-- TBE-OP-7609 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7609 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op7609
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op7609

-- TBE-OP-7794 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7794 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7794
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7794

-- TBE-OP-7841 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7841 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.PlankFacts.op7841
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.PlankFacts.op7841

-- TBE-OP-7855 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7855 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op7855
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op7855

-- TBE-OP-8027 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8027 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op8027
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op8027

-- TBE-OP-8134 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8134 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric.op8134
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric.op8134

-- TBE-OP-8177 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8177 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op8177
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op8177

-- TBE-OP-8291 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8291 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8291
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8291

-- TBE-OP-8311 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8311 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8311
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8311

-- TBE-OP-8326 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8326 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8326
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8326

-- TBE-OP-8427 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8427 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases.op8427
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases.op8427

-- TBE-OP-8478 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8478)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8478))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.FewerThanContinuumCountablyMetacompact.independent8478⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.FewerThanContinuumCountablyMetacompact.independent8478⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.FewerThanContinuumCountablyMetacompact.independent8478
example : True := (fun _ ↦ trivial) @TopologyByExample.Forcing.chIndependentOfZFC

-- TBE-OP-8528 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8528 := TopologyByExample.OpenProblems.Solutions.TbeOp6663.op8528
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6663.op8528

-- TBE-OP-8548 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8548 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8548
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8548

-- TBE-OP-8558 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8558 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8558
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8558

-- TBE-OP-8973 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8973 := TopologyByExample.OpenProblems.Solutions.TbeOp6717.op8973
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6717.op8973

-- TBE-OP-9014 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9014 := TopologyByExample.OpenProblems.Solutions.TbeOp6674.Punctures.op9014
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6674.Punctures.op9014

-- TBE-OP-9068 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9068 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases.op9068
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases.op9068

-- TBE-OP-9097 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9097 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op9097
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op9097

-- TBE-OP-9159 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9159 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op9159
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op9159

-- TBE-OP-9418 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9418 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases.op9418
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases.op9418

-- TBE-OP-9781 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9781 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op9781
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op9781
