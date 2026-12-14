/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Axioms.Independence.CH
import TopologyByExample.Axioms.Independence.SmallPrecaliber
import TopologyByExample.Forcing.Bridge.Basic
import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.OpenProblems.CompactOpenQuestions
import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
import TopologyByExample.OpenProblems.FrontierMined.NamedGHI
import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
import TopologyByExample.OpenProblems.FrontierMined.NamedRS
import TopologyByExample.OpenProblems.FrontierMined.NamedTUVWXYZ
import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.OpenProblems.GeneralAndOrdered
import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.OpenProblems.Opit1SetTheoretic
import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.OpenProblems.Solutions.AlexManifolds
import TopologyByExample.OpenProblems.Solutions.CorsonCcc
import TopologyByExample.OpenProblems.Solutions.FewerThanContinuumPSpaces
import TopologyByExample.OpenProblems.Solutions.FixedPointWedges
import TopologyByExample.OpenProblems.Solutions.HereditaryCovering
import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Nonseparable
import TopologyByExample.OpenProblems.Solutions.PerfectNormalCcc
import TopologyByExample.OpenProblems.Solutions.RealPowerGenerators
import TopologyByExample.OpenProblems.Solutions.RigidDispersion
import TopologyByExample.OpenProblems.Solutions.TbeOp0238
import TopologyByExample.OpenProblems.Solutions.TbeOp0454
import TopologyByExample.OpenProblems.Solutions.TbeOp0545
import TopologyByExample.OpenProblems.Solutions.TbeOp0648
import TopologyByExample.OpenProblems.Solutions.TbeOp0659
import TopologyByExample.OpenProblems.Solutions.TbeOp0852
import TopologyByExample.OpenProblems.Solutions.TbeOp1448
import TopologyByExample.OpenProblems.Solutions.TbeOp1911
import TopologyByExample.OpenProblems.Solutions.TbeOp2578
import TopologyByExample.OpenProblems.Solutions.TbeOp2659
import TopologyByExample.OpenProblems.Solutions.TbeOp3117
import TopologyByExample.OpenProblems.Solutions.TbeOp3244
import TopologyByExample.OpenProblems.Solutions.TbeOp3295
import TopologyByExample.OpenProblems.Solutions.TbeOp3311
import TopologyByExample.OpenProblems.Solutions.TbeOp3680
import TopologyByExample.OpenProblems.Solutions.TbeOp3922
import TopologyByExample.OpenProblems.Solutions.TbeOp4382
import TopologyByExample.OpenProblems.Solutions.TbeOp4554
import TopologyByExample.OpenProblems.Solutions.TbeOp5021
import TopologyByExample.OpenProblems.Solutions.TbeOp5044
import TopologyByExample.OpenProblems.Solutions.TbeOp5167
import TopologyByExample.OpenProblems.Solutions.TbeOp5277
import TopologyByExample.OpenProblems.Solutions.TbeOp5375
import TopologyByExample.OpenProblems.Solutions.TbeOp5504
import TopologyByExample.OpenProblems.Solutions.TbeOp5616
import TopologyByExample.OpenProblems.Solutions.TbeOp5655
import TopologyByExample.OpenProblems.Solutions.TbeOp5656
import TopologyByExample.OpenProblems.Solutions.TbeOp5727
import TopologyByExample.OpenProblems.Solutions.TbeOp5778
import TopologyByExample.OpenProblems.Solutions.TbeOp5786
import TopologyByExample.OpenProblems.Solutions.TbeOp5970
import TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree
import TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Crowded
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single
import TopologyByExample.OpenProblems.Solutions.TbeOp6663
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone
import TopologyByExample.OpenProblems.Solutions.TbeOp6680
import TopologyByExample.OpenProblems.Solutions.TbeOp6680.Powers
import TopologyByExample.OpenProblems.Solutions.TbeOp6680.Tips
import TopologyByExample.OpenProblems.Solutions.TbeOp6683
import TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded
import TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included
import TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant
import TopologyByExample.OpenProblems.Solutions.TreeProfiles
import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.OpenProblems.TopologicalGroups
meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Open-problem solution records against their statements (shard 61)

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

-- TBE-OP-0238 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlS22FreeAbelianGroupCountablyCompactZfc) ∨ (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlS22FreeAbelianGroupCountablyCompactZfc) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlS22FreeAbelianGroupCountablyCompactZfc)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlS22FreeAbelianGroupCountablyCompactZfc))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0238.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0238.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0238.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0238.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0238.proved

-- TBE-OP-0545 (disproved)
example : ¬ TopologyByExample.OpenProblems.QagtPartQ2.NyikosWilliamsCompactUniformBoxPowerNormal := TopologyByExample.OpenProblems.Solutions.TbeOp0545.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0545.disproved

-- TBE-OP-0852 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At241ZfcHausdorffCountablyCompactParaNotGroup) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At241ZfcHausdorffCountablyCompactParaNotGroup) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At241ZfcHausdorffCountablyCompactParaNotGroup)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At241ZfcHausdorffCountablyCompactParaNotGroup))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0852.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0852.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0852.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0852.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0852.proved

-- TBE-OP-10138 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10138 := TopologyByExample.OpenProblems.Solutions.ForkTipsExamples.op10138
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ForkTipsExamples.op10138

-- TBE-OP-10566 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10566)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10566))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.FewerThanContinuumPSpaces.independent10566⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.FewerThanContinuumPSpaces.independent10566⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.FewerThanContinuumPSpaces.independent10566
example : True := (fun _ ↦ trivial) @TopologyByExample.Forcing.chIndependentOfZFC

-- TBE-OP-1128 (disproved)
example : ¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At536RegularClosedImageOfGroup := TopologyByExample.OpenProblems.Solutions.TbeOp0659.not_at536RegularClosedImageOfGroup
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0659.not_at536RegularClosedImageOfGroup

-- TBE-OP-1136 (disproved)
example : ¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.CompactGroupDenseCountablyCompactSequentialSubgroup := TopologyByExample.OpenProblems.Solutions.TbeOp0454.not_denseCountablyCompactSequentialSubgroup
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0454.not_denseCountablyCompactSequentialSubgroup

-- TBE-OP-1448 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.TkachukCpOpenProblems.CompactCpSubmetacompact) ∨ (¬ TopologyByExample.OpenProblems.TkachukCpOpenProblems.CompactCpSubmetacompact) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.TkachukCpOpenProblems.CompactCpSubmetacompact)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.TkachukCpOpenProblems.CompactCpSubmetacompact))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1448.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1448.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1448.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1448.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1448.disproved

-- TBE-OP-1911 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At144AbelianGroupAllClosedSubgroupsConnected) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At144AbelianGroupAllClosedSubgroupsConnected) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At144AbelianGroupAllClosedSubgroupsConnected)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At144AbelianGroupAllClosedSubgroupsConnected))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1911.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1911.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1911.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1911.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1911.proved

-- TBE-OP-2197 (proved)
example : TopologyByExample.OpenProblems.QagtPartQ2.TkachukCollinsRoscoeCompactDenseMetrizable := TopologyByExample.OpenProblems.Solutions.TbeOp0648.collinsRoscoe_dense_metrizable
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0648.collinsRoscoe_dense_metrizable

-- TBE-OP-2578 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit1SetTheoretic.WeissUnitIntervalAlephOnePowerCip) ∨ (¬ TopologyByExample.OpenProblems.Opit1SetTheoretic.WeissUnitIntervalAlephOnePowerCip) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit1SetTheoretic.WeissUnitIntervalAlephOnePowerCip)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit1SetTheoretic.WeissUnitIntervalAlephOnePowerCip))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2578.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2578.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp2578.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp2578.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2578.disproved

-- TBE-OP-2659 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.GeneralAndOrdered.EisworthEqualLindelofExtentHereditaryIsDSpace) ∨ (¬ TopologyByExample.OpenProblems.GeneralAndOrdered.EisworthEqualLindelofExtentHereditaryIsDSpace) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.GeneralAndOrdered.EisworthEqualLindelofExtentHereditaryIsDSpace)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.GeneralAndOrdered.EisworthEqualLindelofExtentHereditaryIsDSpace))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2659.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2659.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp2659.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp2659.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2659.disproved

-- TBE-OP-3117 (disproved)
example : ¬ TopologyByExample.OpenProblems.Opit2Ch01To17.GeorgiouIliadisMynardFiniteSpaceConcordanceTrivial := TopologyByExample.OpenProblems.Solutions.TbeOp3117.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3117.disproved

-- TBE-OP-3244 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.FreeParatopologicalGroupCompactIsSigmaCompact) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.FreeParatopologicalGroupCompactIsSigmaCompact) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.FreeParatopologicalGroupCompactIsSigmaCompact)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.FreeParatopologicalGroupCompactIsSigmaCompact))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3244.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3244.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp3244.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp3244.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3244.disproved

-- TBE-OP-3295 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.RecentProgress2.TkachenkoProductTwoStrictlyOBoundedGroupsStrictlyOBounded) ∨ (¬ TopologyByExample.OpenProblems.RecentProgress2.TkachenkoProductTwoStrictlyOBoundedGroupsStrictlyOBounded) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.RecentProgress2.TkachenkoProductTwoStrictlyOBoundedGroupsStrictlyOBounded)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.RecentProgress2.TkachenkoProductTwoStrictlyOBoundedGroupsStrictlyOBounded))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3295.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3295.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp3295.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp3295.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3295.proved

-- TBE-OP-3311 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.TopologicalGroups.ComfortTrigosLcaHomeomorphicImpliesBohrHomeomorphic) ∨ (¬ TopologyByExample.OpenProblems.TopologicalGroups.ComfortTrigosLcaHomeomorphicImpliesBohrHomeomorphic) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.TopologicalGroups.ComfortTrigosLcaHomeomorphicImpliesBohrHomeomorphic)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.TopologicalGroups.ComfortTrigosLcaHomeomorphicImpliesBohrHomeomorphic))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3311.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3311.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp3311.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp3311.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3311.disproved

-- TBE-OP-3555 (disproved)
example : ¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At465RealPowerOmegaOneLocallyCompactGeneratingSubspace := TopologyByExample.OpenProblems.Solutions.RealPowerGenerators.noLocallyCompactGenerators
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RealPowerGenerators.noLocallyCompactGenerators

-- TBE-OP-3657 (disproved)
example : ¬ TopologyByExample.OpenProblems.QagtPartQ1.TodorovValovNonCMetricCompactumContainsAlexandroffCManifold := TopologyByExample.OpenProblems.Solutions.AlexManifolds.not_3657
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.AlexManifolds.not_3657

-- TBE-OP-3680 (disproved)
example : ¬ TopologyByExample.OpenProblems.Opit1SetTheoretic.StepransCompactScatteredClosedGraphThreeClopenColoring := TopologyByExample.OpenProblems.Solutions.TbeOp3680.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3680.disproved

-- TBE-OP-3922 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At327OpenHomParaOntoParacompactLocallyCompactFibers) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At327OpenHomParaOntoParacompactLocallyCompactFibers) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At327OpenHomParaOntoParacompactLocallyCompactFibers)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At327OpenHomParaOntoParacompactLocallyCompactFibers))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3922.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3922.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp3922.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp3922.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3922.disproved

-- TBE-OP-4382 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CountableTightnessClosedInCpOfLindelof) ∨ (¬ TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CountableTightnessClosedInCpOfLindelof) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CountableTightnessClosedInCpOfLindelof)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CountableTightnessClosedInCpOfLindelof))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4382.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4382.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp4382.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp4382.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4382.disproved

-- TBE-OP-4554 (proved)
example : TopologyByExample.OpenProblems.QagtPartQ3.YaoCartesianClosedConvSubcatFunctorialSpec := TopologyByExample.OpenProblems.Solutions.TbeOp4554.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4554.proved

-- TBE-OP-5021 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA2x008NotCompactOpenHomeoGroupAndNotFinitelyManyOrbits := TopologyByExample.OpenProblems.Solutions.TbeOp5021.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5021.proved

-- TBE-OP-5044 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x031BihomogeneousAndNotStrongly2HomogeneousAndNH048B5E := TopologyByExample.OpenProblems.Solutions.TbeOp5044.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5044.proved

-- TBE-OP-5167 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x022T2AndNotRegularAndLocallyConnectedAndCountablyCompact := TopologyByExample.OpenProblems.Solutions.TbeOp5167.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5167.proved

-- TBE-OP-5277 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA8x155RegularAndNotCompletelyNormalAndConnectedAndNotHDD9431 := TopologyByExample.OpenProblems.Solutions.TbeOp5277.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5277.proved

-- TBE-OP-5375 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x020NotConnectedAndHomogeneousAndNotFiniteDimensional := TopologyByExample.OpenProblems.Solutions.TbeOp5375.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5375.proved

-- TBE-OP-5504 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA4x153ConnectedAndNotSigmaCompactAndNotNowhereLocallyComHF374A1 := TopologyByExample.OpenProblems.Solutions.TbeOp5504.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5504.proved

-- TBE-OP-5616 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchHalfDiscHasStrongly2Homogeneous := TopologyByExample.OpenProblems.Solutions.TbeOp5616.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5616.disproved

-- TBE-OP-5639 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchIrrationalCoordinatePlaneHasFiniteDimensional := TopologyByExample.OpenProblems.Solutions.FixedPointWedges.op5639
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.FixedPointWedges.op5639

-- TBE-OP-5655 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchMetricFanHasCompactOpenHomeoGroup := TopologyByExample.OpenProblems.Solutions.TbeOp5655.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5655.disproved

-- TBE-OP-5656 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchMetricFanHasFiniteHomeomorphismGroup := TopologyByExample.OpenProblems.Solutions.TbeOp5656.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5656.disproved

-- TBE-OP-5727 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchRigidCompactCombAttachmentHasHasCountableDispersionSet := TopologyByExample.OpenProblems.Solutions.TbeOp5727.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5727.disproved

-- TBE-OP-5778 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchTorusHasStrongly2Homogeneous := TopologyByExample.OpenProblems.Solutions.TbeOp5778.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5778.proved

-- TBE-OP-5786 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchTychonoffCubeTwoToCHasLocallyPathConnected := TopologyByExample.OpenProblems.Solutions.TbeOp5786.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5786.proved

-- TBE-OP-5970 (disproved)
example : ¬ TopologyByExample.OpenProblems.CompactOpenQuestions.CompactOpenGroupDeletedRationalBernsteinNiemytzkiCorkscrew := TopologyByExample.OpenProblems.Solutions.TbeOp5970.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5970.disproved

-- TBE-OP-6173 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00000010011100101011000 := TopologyByExample.OpenProblems.Solutions.TreeProfiles.op6173
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TreeProfiles.op6173

-- TBE-OP-6654 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6654) ∨ (¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6654) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6654)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6654))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6654
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6654)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6654⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6654⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6654

-- TBE-OP-6656 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6656 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op6656
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op6656

-- TBE-OP-6669 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6669 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included.op6669
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included.op6669

-- TBE-OP-6891 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6891 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6891
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6891

-- TBE-OP-6918 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6918 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6918
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6918

-- TBE-OP-7016 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7016 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase.op7016
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase.op7016

-- TBE-OP-7070 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7070 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7070
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7070

-- TBE-OP-7289 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7289 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7289
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7289

-- TBE-OP-7370 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7370 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7370
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7370

-- TBE-OP-7408 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7408 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7408
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7408

-- TBE-OP-7625 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7625 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7625
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7625

-- TBE-OP-7646 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7646)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7646))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.PerfectNormalCcc.op7646⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.PerfectNormalCcc.op7646⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.PerfectNormalCcc.op7646
example : True := (fun _ ↦ trivial) @TopologyByExample.OpenProblems.Solutions.PerfectNormal.models4827

-- TBE-OP-7655 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7655 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op7655
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op7655

-- TBE-OP-7661 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7661 := TopologyByExample.OpenProblems.Solutions.TbeOp6680.op7661
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6680.op7661

-- TBE-OP-7739 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7739 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.op7739
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.op7739

-- TBE-OP-7848 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7848 := TopologyByExample.OpenProblems.Solutions.HereditaryCovering.op7848
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.HereditaryCovering.op7848

-- TBE-OP-7856 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7856 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op7856
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op7856

-- TBE-OP-8014 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8014 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8014
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8014

-- TBE-OP-8048 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8048 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single.op8048
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single.op8048

-- TBE-OP-8052 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8052 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op8052
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op8052

-- TBE-OP-8105 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8105 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op8105
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op8105

-- TBE-OP-8119 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8119 := TopologyByExample.OpenProblems.Solutions.TbeOp6680.op8119
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6680.op8119

-- TBE-OP-8402 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8402 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op8402
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op8402

-- TBE-OP-8437 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8437)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8437))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.CorsonCcc.independent8437⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.CorsonCcc.independent8437⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.CorsonCcc.independent8437
example : True := (fun _ ↦ trivial) @TopologyByExample.Forcing.existsCccComplexIndependentOfZFC

-- TBE-OP-8551 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8551 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op8551
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op8551

-- TBE-OP-8672 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8672 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8672
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8672

-- TBE-OP-8770 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8770 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8770
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8770

-- TBE-OP-8990 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8990 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op8990
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op8990

-- TBE-OP-9161 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9161 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op9161
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op9161

-- TBE-OP-9254 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9254 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Crowded.op9254
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Crowded.op9254

-- TBE-OP-9258 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9258 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op9258
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op9258

-- TBE-OP-9353 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9353 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9353
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9353

-- TBE-OP-9498 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9498 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op9498
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op9498

-- TBE-OP-9593 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9593 := TopologyByExample.OpenProblems.Solutions.ForkPowerExamples.op9593
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ForkPowerExamples.op9593

-- TBE-OP-9617 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9617 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op9617
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op9617

-- TBE-OP-9675 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9675 := TopologyByExample.OpenProblems.Solutions.TbeOp6663.op9675
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6663.op9675
