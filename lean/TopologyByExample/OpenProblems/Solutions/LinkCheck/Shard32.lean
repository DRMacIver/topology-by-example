/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Forcing.Bridge.Basic
import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import TopologyByExample.OpenProblems.FrontierMined.CWComplexes
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.OpenProblems.FrontierMined.Implications
import TopologyByExample.OpenProblems.FrontierMined.NamedABC
import TopologyByExample.OpenProblems.FrontierMined.NamedDEF
import TopologyByExample.OpenProblems.FrontierMined.NamedRS
import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessLongLine
import TopologyByExample.OpenProblems.Solutions.HSpaceObstruction.Conclusion
import TopologyByExample.OpenProblems.Solutions.IncidenceSums
import TopologyByExample.OpenProblems.Solutions.LargeRealcompact
import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Independence
import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Nonseparable
import TopologyByExample.OpenProblems.Solutions.RealcompactBetaBouquet
import TopologyByExample.OpenProblems.Solutions.SigmaGroup.SigmaCases
import TopologyByExample.OpenProblems.Solutions.TbeOp0122
import TopologyByExample.OpenProblems.Solutions.TbeOp0219
import TopologyByExample.OpenProblems.Solutions.TbeOp0412
import TopologyByExample.OpenProblems.Solutions.TbeOp0467
import TopologyByExample.OpenProblems.Solutions.TbeOp0473
import TopologyByExample.OpenProblems.Solutions.TbeOp0660
import TopologyByExample.OpenProblems.Solutions.TbeOp1487
import TopologyByExample.OpenProblems.Solutions.TbeOp1498
import TopologyByExample.OpenProblems.Solutions.TbeOp3496
import TopologyByExample.OpenProblems.Solutions.TbeOp3534
import TopologyByExample.OpenProblems.Solutions.TbeOp4244
import TopologyByExample.OpenProblems.Solutions.TbeOp4868
import TopologyByExample.OpenProblems.Solutions.TbeOp4906
import TopologyByExample.OpenProblems.Solutions.TbeOp4928
import TopologyByExample.OpenProblems.Solutions.TbeOp5183
import TopologyByExample.OpenProblems.Solutions.TbeOp5260
import TopologyByExample.OpenProblems.Solutions.TbeOp5264
import TopologyByExample.OpenProblems.Solutions.TbeOp5365
import TopologyByExample.OpenProblems.Solutions.TbeOp5410
import TopologyByExample.OpenProblems.Solutions.TbeOp5416
import TopologyByExample.OpenProblems.Solutions.TbeOp5497
import TopologyByExample.OpenProblems.Solutions.TbeOp5530
import TopologyByExample.OpenProblems.Solutions.TbeOp5604
import TopologyByExample.OpenProblems.Solutions.TbeOp5709
import TopologyByExample.OpenProblems.Solutions.TbeOp5739
import TopologyByExample.OpenProblems.Solutions.TbeOp5759
import TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree
import TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete
import TopologyByExample.OpenProblems.Solutions.TbeOp6663
import TopologyByExample.OpenProblems.Solutions.TbeOp6663.PunctureCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6664
import TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase
import TopologyByExample.OpenProblems.Solutions.TbeOp6680
import TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6683.UltraCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists
import TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star
import TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi
import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.OpenProblems.TkachukCpOpenProblems
meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Open-problem solution records against their statements (shard 32)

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

-- TBE-OP-0122 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.CookIngramLelekTreeLikePeriodicPoint) ∨ (¬ TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.CookIngramLelekTreeLikePeriodicPoint) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.CookIngramLelekTreeLikePeriodicPoint)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.CookIngramLelekTreeLikePeriodicPoint))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0122.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0122.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0122.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0122.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0122.disproved

-- TBE-OP-0219 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlD40CountableProductSorgenfreyLineIsDSpace) ∨ (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlD40CountableProductSorgenfreyLineIsDSpace) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlD40CountableProductSorgenfreyLineIsDSpace)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlD40CountableProductSorgenfreyLineIsDSpace))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0219.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0219.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0219.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0219.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0219.proved

-- TBE-OP-0412 (disproved)
example : ¬ TopologyByExample.OpenProblems.QagtPartQ3.ChatyrkoKarassevSorgenfreyPowersBelowContinuumCdh := TopologyByExample.OpenProblems.Solutions.TbeOp0412.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0412.disproved

-- TBE-OP-0467 (disproved)
example : ¬ TopologyByExample.OpenProblems.QagtPartQ3.ArhangelskiiVanMillHilbertCubeProperClosedGroupwise := TopologyByExample.OpenProblems.Solutions.TbeOp0467.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0467.disproved

-- TBE-OP-0893 (proved)
example : TopologyByExample.OpenProblems.RecentProgress2.ShakhmatovZfcFrechetAlpha1GroupNonFrechetSquare := TopologyByExample.OpenProblems.Solutions.TbeOp0473.alpha1_nonfrechet_square
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0473.alpha1_nonfrechet_square

-- TBE-OP-10017 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10017 := TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op10017
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op10017

-- TBE-OP-10075 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10075 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.UltraCases.op10075
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.UltraCases.op10075

-- TBE-OP-10195 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10195 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op10195
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op10195

-- TBE-OP-10281 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10281 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases.op10281
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases.op10281

-- TBE-OP-10987 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10987 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessLongLine.op10987
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessLongLine.op10987

-- TBE-OP-1487 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At144InfiniteGroupAllClosedSubgroupsConnected) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At144InfiniteGroupAllClosedSubgroupsConnected) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At144InfiniteGroupAllClosedSubgroupsConnected)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At144InfiniteGroupAllClosedSubgroupsConnected))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1487.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1487.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1487.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1487.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1487.proved

-- TBE-OP-1498 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At452CompactSubspaceExtremallyDisconnectedRegularParaFinite) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At452CompactSubspaceExtremallyDisconnectedRegularParaFinite) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At452CompactSubspaceExtremallyDisconnectedRegularParaFinite)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At452CompactSubspaceExtremallyDisconnectedRegularParaFinite))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1498.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1498.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1498.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1498.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1498.proved

-- TBE-OP-1934 (proved)
example : TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At537HausdorffOpenImageOfGroup := TopologyByExample.OpenProblems.Solutions.Op0660.hausdorff_open_image
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.Op0660.hausdorff_open_image

-- TBE-OP-3496 (proved)
example : TopologyByExample.OpenProblems.SpmAndArxivSurveys.LinZhangSeparableRegularSigmaCompactFiniteWeakBaseCountable := TopologyByExample.OpenProblems.Solutions.TbeOp3496.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3496.proved

-- TBE-OP-3534 (proved)
example : TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpOrthocompactImpliesMetacompact := TopologyByExample.OpenProblems.Solutions.TbeOp3534.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3534.proved

-- TBE-OP-4244 (disproved)
example : ¬ TopologyByExample.OpenProblems.QagtPartQ2.MegaritisUnmetrizableWeightGtAlephZeroKernelFSigma := TopologyByExample.OpenProblems.Solutions.TbeOp4244.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4244.disproved

-- TBE-OP-4827 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.OtherPropsFrontier18T6AndNotSeparableAndCountCompact)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.OtherPropsFrontier18T6AndNotSeparableAndCountCompact))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.PerfectNormal.independent4827⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.PerfectNormal.independent4827⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.PerfectNormal.independent4827
example : True := (fun _ ↦ trivial) @TopologyByExample.OpenProblems.Solutions.PerfectNormal.models4827

-- TBE-OP-4864 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.OtherPropsFrontier10T6AndNotCompactAndCountCompact)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.OtherPropsFrontier10T6AndNotCompactAndCountCompact))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.PerfectNormal.independent4864⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.PerfectNormal.independent4864⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.PerfectNormal.independent4864
example : True := (fun _ ↦ trivial) @TopologyByExample.OpenProblems.Solutions.PerfectNormal.models4864

-- TBE-OP-4868 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropsFrontier15RegularAndNotT35AndC1 := TopologyByExample.OpenProblems.Solutions.TbeOp4868.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4868.proved

-- TBE-OP-4906 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishFrontierFppNowhereLocallyCompact := TopologyByExample.OpenProblems.Solutions.TbeOp4906.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4906.proved

-- TBE-OP-4928 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.ImplicationT0HomogeneousHfppBihomogeneous := TopologyByExample.OpenProblems.Solutions.TbeOp4928.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4928.disproved

-- TBE-OP-4971 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.CompactConnectedCwComplexesRowMUA3x010HSpaceAndNotAcyclicAndNotEulerCharaH57C081 := TopologyByExample.OpenProblems.Solutions.HSpaceObstruction.solve4971
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.HSpaceObstruction.solve4971

-- TBE-OP-5183 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x043RegularAndNotCompletelyRegularAndFirstCountableHE41737 := TopologyByExample.OpenProblems.Solutions.TbeOp5183.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5183.proved

-- TBE-OP-5260 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA6x134RegularAndCompletelyNormalAndLocallyPathConnectHA93F0C := TopologyByExample.OpenProblems.Solutions.TbeOp5260.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5260.proved

-- TBE-OP-5264 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x142LocallyConnectedAndNotLocallyPathConnectedAndMeH640FAB := TopologyByExample.OpenProblems.Solutions.TbeOp5264.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5264.proved

-- TBE-OP-5365 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x010NotLocallyConnectedAndNotFixedPointPropertyAndRigid := TopologyByExample.OpenProblems.Solutions.TbeOp5365.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5365.proved

-- TBE-OP-5410 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x058NotLocallyConnectedAndNotLinearlyOrderableAndEmbedHA6A0DB := TopologyByExample.OpenProblems.Solutions.TbeOp5410.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5410.proved

-- TBE-OP-5416 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x064TotallyPathDisconnectedAndFixedPointPropertyAndNotHA0F084 := TopologyByExample.OpenProblems.Solutions.TbeOp5416.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5416.proved

-- TBE-OP-5497 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA4x146NotLocallyConnectedAndContractibleAndNotFixedPointH5E5455 := TopologyByExample.OpenProblems.Solutions.TbeOp5497.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5497.proved

-- TBE-OP-5530 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchAttachedDispersionFanHasScott := TopologyByExample.OpenProblems.Solutions.TbeOp5530.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5530.disproved

-- TBE-OP-5604 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchErdosNormExtensionHasCountableDimensional := TopologyByExample.OpenProblems.Solutions.TbeOp5604.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5604.proved

-- TBE-OP-5709 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchRealDirectSumHasStrongly2Homogeneous := TopologyByExample.OpenProblems.Solutions.TbeOp5709.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5709.proved

-- TBE-OP-5739 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchRudinArcSpaceHasSeparable := TopologyByExample.OpenProblems.Solutions.TbeOp5739.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5739.disproved

-- TBE-OP-5759 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchSplitIntervalPseudoArcHasSeparable := TopologyByExample.OpenProblems.Solutions.TbeOp5759.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5759.proved

-- TBE-OP-6587 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00001000001110001000000 := TopologyByExample.OpenProblems.Solutions.IncidenceSums.op6587
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IncidenceSums.op6587

-- TBE-OP-6589 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00001000001110101000000 := TopologyByExample.OpenProblems.Solutions.IncidenceSums.op6589
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IncidenceSums.op6589

-- TBE-OP-6664 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6664 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.op6664
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.op6664

-- TBE-OP-6762 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6762 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op6762
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op6762

-- TBE-OP-6764 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6764 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6764
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6764

-- TBE-OP-7121 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7121 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase.op7121
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase.op7121

-- TBE-OP-7179 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7179 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7179
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7179

-- TBE-OP-7292 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7292 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7292
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7292

-- TBE-OP-7413 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7413 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7413
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7413

-- TBE-OP-7750 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7750 := TopologyByExample.OpenProblems.Solutions.SigmaGroup.op7750
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SigmaGroup.op7750

-- TBE-OP-7872 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7872 := TopologyByExample.OpenProblems.Solutions.TbeOp6663.op7872
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6663.op7872

-- TBE-OP-8019 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8019 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op8019
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op8019

-- TBE-OP-8023 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8023 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase.op8023
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase.op8023

-- TBE-OP-8094 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8094 := TopologyByExample.OpenProblems.Solutions.TbeOp6680.op8094
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6680.op8094

-- TBE-OP-8104 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8104 := TopologyByExample.OpenProblems.Solutions.TbeOp6680.op8104
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6680.op8104

-- TBE-OP-8112 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8112 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op8112
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op8112

-- TBE-OP-8142 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8142 := TopologyByExample.OpenProblems.Solutions.RealcompactBetaBouquet.op8142
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RealcompactBetaBouquet.op8142

-- TBE-OP-8298 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8298 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8298
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8298

-- TBE-OP-8627 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8627 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8627
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8627

-- TBE-OP-8808 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8808 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8808
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8808

-- TBE-OP-8809 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8809 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases.op8809
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases.op8809

-- TBE-OP-9063 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9063 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval.op9063
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval.op9063

-- TBE-OP-9352 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9352 := TopologyByExample.OpenProblems.Solutions.TbeOp6663.op9352
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6663.op9352

-- TBE-OP-9358 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9358 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op9358
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op9358

-- TBE-OP-9464 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9464 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op9464
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op9464

-- TBE-OP-9703 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9703 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op9703
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op9703

-- TBE-OP-9983 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9983 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9983
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9983

-- TBE-OP-9990 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9990) ∨ (¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9990) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9990)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9990))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.LargeRealcompact.op9990
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.LargeRealcompact.op9990)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.LargeRealcompact.op9990⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.LargeRealcompact.op9990⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.LargeRealcompact.op9990
