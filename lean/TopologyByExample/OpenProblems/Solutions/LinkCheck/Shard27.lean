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
import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
import TopologyByExample.OpenProblems.FrontierMined.CWComplexes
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
import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.OpenProblems.FrontierMined.Questions
import TopologyByExample.OpenProblems.GeneralAndOrdered
import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.OpenProblems.Opit1SetTheoretic
import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.Solutions.CantorSpikeSweep
import TopologyByExample.OpenProblems.Solutions.FewerThanContinuumPSpaces
import TopologyByExample.OpenProblems.Solutions.IncidenceSums
import TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.Cases
import TopologyByExample.OpenProblems.Solutions.OrderedRigidity
import TopologyByExample.OpenProblems.Solutions.Presentation.Results
import TopologyByExample.OpenProblems.Solutions.RigidDispersion
import TopologyByExample.OpenProblems.Solutions.TbeOp0015
import TopologyByExample.OpenProblems.Solutions.TbeOp0328
import TopologyByExample.OpenProblems.Solutions.TbeOp0442
import TopologyByExample.OpenProblems.Solutions.TbeOp0454
import TopologyByExample.OpenProblems.Solutions.TbeOp0532
import TopologyByExample.OpenProblems.Solutions.TbeOp0644
import TopologyByExample.OpenProblems.Solutions.TbeOp0696
import TopologyByExample.OpenProblems.Solutions.TbeOp1454
import TopologyByExample.OpenProblems.Solutions.TbeOp2253
import TopologyByExample.OpenProblems.Solutions.TbeOp2335
import TopologyByExample.OpenProblems.Solutions.TbeOp3233
import TopologyByExample.OpenProblems.Solutions.TbeOp3408
import TopologyByExample.OpenProblems.Solutions.TbeOp3457
import TopologyByExample.OpenProblems.Solutions.TbeOp3702
import TopologyByExample.OpenProblems.Solutions.TbeOp4800
import TopologyByExample.OpenProblems.Solutions.TbeOp4916
import TopologyByExample.OpenProblems.Solutions.TbeOp5043
import TopologyByExample.OpenProblems.Solutions.TbeOp5265
import TopologyByExample.OpenProblems.Solutions.TbeOp5331
import TopologyByExample.OpenProblems.Solutions.TbeOp5332
import TopologyByExample.OpenProblems.Solutions.TbeOp5361
import TopologyByExample.OpenProblems.Solutions.TbeOp5408
import TopologyByExample.OpenProblems.Solutions.TbeOp5579
import TopologyByExample.OpenProblems.Solutions.TbeOp5725
import TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree
import TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Obstructions
import TopologyByExample.OpenProblems.Solutions.TbeOp6663
import TopologyByExample.OpenProblems.Solutions.TbeOp6663.PunctureCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric
import TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone
import TopologyByExample.OpenProblems.Solutions.TbeOp6680.Powers
import TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.LargeFacts
import TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star
import TopologyByExample.OpenProblems.Solutions.TorsionLocalOrbits
import TopologyByExample.OpenProblems.Solutions.TreeProfiles
import TopologyByExample.OpenProblems.Solutions.UncountableIncidence
import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.OpenProblems.TkachukCpVol4
import TopologyByExample.OpenProblems.TopologicalGroups
import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Open-problem solution records against their statements (shard 27)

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

-- TBE-OP-0015 (proved)
example : TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.TEquivPreservesCoveringDim := TopologyByExample.OpenProblems.Solutions.TbeOp0015.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0015.proved

-- TBE-OP-0232 (disproved)
example : ¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At414CompactGroupDenseCountablyTightSubgroup := TopologyByExample.OpenProblems.Solutions.TbeOp0454.not_denseCountablyTightSubgroup
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0454.not_denseCountablyTightSubgroup

-- TBE-OP-0328 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.TopologicalGroups.ShellTotallyDisconnectedTopologicalFieldZeroDim) ∨ (¬ TopologyByExample.OpenProblems.TopologicalGroups.ShellTotallyDisconnectedTopologicalFieldZeroDim) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.TopologicalGroups.ShellTotallyDisconnectedTopologicalFieldZeroDim)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.TopologicalGroups.ShellTotallyDisconnectedTopologicalFieldZeroDim))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0328.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0328.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0328.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0328.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0328.disproved

-- TBE-OP-0442 (disproved)
example : ¬ TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpSquareSpreadEqual := TopologyByExample.OpenProblems.Solutions.TbeOp0442.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0442.disproved

-- TBE-OP-0644 (disproved)
example : ¬ TopologyByExample.OpenProblems.TkachukCpVol4.CpHomeoImpliesLpHomeo := TopologyByExample.OpenProblems.Solutions.TbeOp0644.not_cp_homeo_implies_lp_homeo
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0644.not_cp_homeo_implies_lp_homeo

-- TBE-OP-10004 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10004 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric.op10004
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric.op10004

-- TBE-OP-10099 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10099 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases.op10099
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases.op10099

-- TBE-OP-10927 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10927 := TopologyByExample.OpenProblems.Solutions.ForkPowerExamples.op10927
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ForkPowerExamples.op10927

-- TBE-OP-1178 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ContinuaAndDimension.DendroidVietorisHyperspaceFPP) ∨ (¬ TopologyByExample.OpenProblems.ContinuaAndDimension.DendroidVietorisHyperspaceFPP) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ContinuaAndDimension.DendroidVietorisHyperspaceFPP)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ContinuaAndDimension.DendroidVietorisHyperspaceFPP))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0696.full
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0696.full)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0696.full⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0696.full⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0696.full

-- TBE-OP-1454 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpCpWhyburnImpliesFinite) ∨ (¬ TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpCpWhyburnImpliesFinite) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpCpWhyburnImpliesFinite)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpCpWhyburnImpliesFinite))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1454.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1454.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1454.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1454.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1454.proved

-- TBE-OP-1695 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit1SetTheoretic.NyikosFirstCountableCountablyCompactStronglyOmegaBounded) ∨ (¬ TopologyByExample.OpenProblems.Opit1SetTheoretic.NyikosFirstCountableCountablyCompactStronglyOmegaBounded) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit1SetTheoretic.NyikosFirstCountableCountablyCompactStronglyOmegaBounded)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit1SetTheoretic.NyikosFirstCountableCountablyCompactStronglyOmegaBounded))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0532.not_countably_compact_universal
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0532.not_countably_compact_universal)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0532.not_countably_compact_universal⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0532.not_countably_compact_universal⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0532.not_countably_compact_universal

-- TBE-OP-2253 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.QagtPartQ3.ZhaoCountablePowerJohnstoneDcpoCSigmaDetermined) ∨ (¬ TopologyByExample.OpenProblems.QagtPartQ3.ZhaoCountablePowerJohnstoneDcpoCSigmaDetermined) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.QagtPartQ3.ZhaoCountablePowerJohnstoneDcpoCSigmaDetermined)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.QagtPartQ3.ZhaoCountablePowerJohnstoneDcpoCSigmaDetermined))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2253.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2253.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp2253.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp2253.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2253.proved

-- TBE-OP-2335 (proved)
example : TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At253ZfcRegularCountablyCompactCancelSemigroupNonCcSquare := TopologyByExample.OpenProblems.Solutions.TbeOp2335.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2335.proved

-- TBE-OP-3233 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At535CompactGeneratedSubsemigroupHausdorffParaCcc) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At535CompactGeneratedSubsemigroupHausdorffParaCcc) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At535CompactGeneratedSubsemigroupHausdorffParaCcc)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At535CompactGeneratedSubsemigroupHausdorffParaCcc))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3233.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3233.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp3233.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp3233.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3233.disproved

-- TBE-OP-3408 (proved)
example : TopologyByExample.OpenProblems.Opit1SetTheoretic.WatsonComplementationGraphUniversalCountable := TopologyByExample.OpenProblems.Solutions.TbeOp3408.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3408.proved

-- TBE-OP-3457 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.GeneralAndOrdered.LSigmaCpSpaceCountableNetwork) ∨ (¬ TopologyByExample.OpenProblems.GeneralAndOrdered.LSigmaCpSpaceCountableNetwork) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.GeneralAndOrdered.LSigmaCpSpaceCountableNetwork)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.GeneralAndOrdered.LSigmaCpSpaceCountableNetwork))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3457.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3457.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp3457.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp3457.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3457.proved

-- TBE-OP-3702 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlC50ProductOfCfcSpacesIsCfc) ∨ (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlC50ProductOfCfcSpacesIsCfc) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlC50ProductOfCfcSpacesIsCfc)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlC50ProductOfCfcSpacesIsCfc))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3702.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3702.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp3702.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp3702.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3702.proved

-- TBE-OP-4800 (disproved)
example : ¬ TopologyByExample.OpenProblems.QagtPartQ2.ChatyrkoNyagahakwaVitaliTopologyInclusionImpliesSemigroup := TopologyByExample.OpenProblems.Solutions.TbeOp4800.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4800.disproved

-- TBE-OP-4877 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.FranklinRajagopalanPowerNormal := TopologyByExample.FranklinRajagopalanPower.instNormalSpace
assert_standard_axioms TopologyByExample.FranklinRajagopalanPower.instNormalSpace

-- TBE-OP-4916 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.SharpnessConnectedSecondCountableCdhHomogeneousNoBaire := TopologyByExample.OpenProblems.Solutions.TbeOp4916.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4916.proved

-- TBE-OP-4988 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.CompactConnectedCwComplexesRowMUA2x027NotAsphericalAndAcyclic := TopologyByExample.Presentation.tbe_op_4988
assert_standard_axioms TopologyByExample.Presentation.tbe_op_4988

-- TBE-OP-5043 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x030HomogeneousAndNotBihomogeneousAndMetrizable := TopologyByExample.OpenProblems.Solutions.TbeOp5043.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5043.proved

-- TBE-OP-5265 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA5x143RegularAndNotNormalAndLocallyConnectedAndSeparaHF53372 := TopologyByExample.OpenProblems.Solutions.TbeOp5265.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5265.proved

-- TBE-OP-5331 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA8x217T2AndNotPerfectlyNormalAndConnectedAndNotLocallHC83F5B := TopologyByExample.OpenProblems.Solutions.TbeOp5331.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5331.proved

-- TBE-OP-5332 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA7x218NormalAndPathConnectedAndNotLocallyConnectedAndHE4CD55 := TopologyByExample.OpenProblems.Solutions.TbeOp5332.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5332.proved

-- TBE-OP-5361 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x006NotLocallyConnectedAndNotContractibleAndRigid := TopologyByExample.OpenProblems.Solutions.TbeOp5361.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5361.proved

-- TBE-OP-5408 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA4x056TotallyPathDisconnectedAndNotPunctiformAndHasCountH3B791E := TopologyByExample.OpenProblems.Solutions.TbeOp5408.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5408.proved

-- TBE-OP-5579 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchCountableMetricHedgehogHasContractible := TopologyByExample.OpenProblems.Solutions.TbeOp5579.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5579.proved

-- TBE-OP-5725 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchRigidCompactCombAttachmentHasCountableDimensional := TopologyByExample.OpenProblems.Solutions.TbeOp5725.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5725.proved

-- TBE-OP-6204 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00010010011100101011000 := TopologyByExample.OpenProblems.Solutions.TreeProfiles.op6204
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TreeProfiles.op6204

-- TBE-OP-6207 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00010110011100001011000 := TopologyByExample.OpenProblems.Solutions.UncountableIncidence.op6207
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.UncountableIncidence.op6207

-- TBE-OP-6254 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00110010011100001011000 := TopologyByExample.OpenProblems.Solutions.TreeProfiles.op6254
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TreeProfiles.op6254

-- TBE-OP-6603 (disproved)
example : ¬ TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00001100000111001000000 := TopologyByExample.OpenProblems.Solutions.TorsionLocalOrbits.op6603
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TorsionLocalOrbits.op6603

-- TBE-OP-6647 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00011100001110001000000 := TopologyByExample.OpenProblems.Solutions.IncidenceSums.op6647
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IncidenceSums.op6647

-- TBE-OP-6679 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6679 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6679
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6679

-- TBE-OP-6701 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6701 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6701
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6701

-- TBE-OP-6787 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6787 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op6787
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op6787

-- TBE-OP-6788 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6788 := TopologyByExample.OpenProblems.Solutions.TbeOp6663.op6788
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6663.op6788

-- TBE-OP-6828 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6828 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6828
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6828

-- TBE-OP-6845 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6845 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op6845
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op6845

-- TBE-OP-6907 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6907 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op6907
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op6907

-- TBE-OP-6959 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6959 := TopologyByExample.OpenProblems.Solutions.OrderedRigidity.op6959
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.OrderedRigidity.op6959

-- TBE-OP-6969 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6969 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6969
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6969

-- TBE-OP-7034 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7034 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.LargeFacts.op7034
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.LargeFacts.op7034

-- TBE-OP-7176 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7176 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7176
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7176

-- TBE-OP-7185 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7185 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7185
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7185

-- TBE-OP-7630 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7630 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7630
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7630

-- TBE-OP-7900 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7900 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric.op7900
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric.op7900

-- TBE-OP-8126 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8126)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8126))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.FewerThanContinuumPSpaces.independent8126⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.FewerThanContinuumPSpaces.independent8126⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.FewerThanContinuumPSpaces.independent8126
example : True := (fun _ ↦ trivial) @TopologyByExample.Forcing.chIndependentOfZFC

-- TBE-OP-8148 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8148 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8148
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8148

-- TBE-OP-8185 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8185 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op8185
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op8185

-- TBE-OP-8297 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8297 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8297
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8297

-- TBE-OP-8567 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8567 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8567
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8567

-- TBE-OP-8727 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8727 := TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.op8727
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.op8727

-- TBE-OP-8933 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8933 := TopologyByExample.OpenProblems.Solutions.TbeOp6663.op8933
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6663.op8933

-- TBE-OP-9214 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9214 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op9214
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op9214

-- TBE-OP-9217 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9217 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op9217
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op9217

-- TBE-OP-9223 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9223 := TopologyByExample.OpenProblems.Solutions.ForkPowerExamples.op9223
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ForkPowerExamples.op9223

-- TBE-OP-9319 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9319 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric.op9319
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric.op9319

-- TBE-OP-9403 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9403 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Obstructions.op9403
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Obstructions.op9403

-- TBE-OP-9463 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9463 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op9463
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op9463

-- TBE-OP-9942 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9942 := TopologyByExample.OpenProblems.Solutions.CantorSpikeSweep.op9942
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.CantorSpikeSweep.op9942
