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
import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ
import TopologyByExample.OpenProblems.FrontierMined.NamedRS
import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.OpenProblems.Opit2Ch57To70
import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.OpenProblems.RecentProgress3Part1
import TopologyByExample.OpenProblems.Solutions.CountableSupportExtension
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessContinuumSequentialFan
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval
import TopologyByExample.OpenProblems.Solutions.FewerThanContinuumCountablyMetacompact
import TopologyByExample.OpenProblems.Solutions.IncidenceSums
import TopologyByExample.OpenProblems.Solutions.LargeRealcompact
import TopologyByExample.OpenProblems.Solutions.RealcompactBetaBouquet
import TopologyByExample.OpenProblems.Solutions.RigidDispersion
import TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact
import TopologyByExample.OpenProblems.Solutions.SigmaGroup.SigmaCases
import TopologyByExample.OpenProblems.Solutions.TbeOp0427
import TopologyByExample.OpenProblems.Solutions.TbeOp0562.Resolution
import TopologyByExample.OpenProblems.Solutions.TbeOp0641
import TopologyByExample.OpenProblems.Solutions.TbeOp0891
import TopologyByExample.OpenProblems.Solutions.TbeOp1231
import TopologyByExample.OpenProblems.Solutions.TbeOp1579
import TopologyByExample.OpenProblems.Solutions.TbeOp2350
import TopologyByExample.OpenProblems.Solutions.TbeOp2408
import TopologyByExample.OpenProblems.Solutions.TbeOp2447
import TopologyByExample.OpenProblems.Solutions.TbeOp2482
import TopologyByExample.OpenProblems.Solutions.TbeOp2507
import TopologyByExample.OpenProblems.Solutions.TbeOp2900
import TopologyByExample.OpenProblems.Solutions.TbeOp3175
import TopologyByExample.OpenProblems.Solutions.TbeOp4128
import TopologyByExample.OpenProblems.Solutions.TbeOp4340
import TopologyByExample.OpenProblems.Solutions.TbeOp4381
import TopologyByExample.OpenProblems.Solutions.TbeOp4967
import TopologyByExample.OpenProblems.Solutions.TbeOp5029
import TopologyByExample.OpenProblems.Solutions.TbeOp5084
import TopologyByExample.OpenProblems.Solutions.TbeOp5098
import TopologyByExample.OpenProblems.Solutions.TbeOp5105
import TopologyByExample.OpenProblems.Solutions.TbeOp5242
import TopologyByExample.OpenProblems.Solutions.TbeOp5245
import TopologyByExample.OpenProblems.Solutions.TbeOp5278
import TopologyByExample.OpenProblems.Solutions.TbeOp5282
import TopologyByExample.OpenProblems.Solutions.TbeOp5288
import TopologyByExample.OpenProblems.Solutions.TbeOp5291
import TopologyByExample.OpenProblems.Solutions.TbeOp5311
import TopologyByExample.OpenProblems.Solutions.TbeOp5476
import TopologyByExample.OpenProblems.Solutions.TbeOp5680
import TopologyByExample.OpenProblems.Solutions.TbeOp5687
import TopologyByExample.OpenProblems.Solutions.TbeOp5702
import TopologyByExample.OpenProblems.Solutions.TbeOp5733
import TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree
import TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Cocountable
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single
import TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric
import TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone
import TopologyByExample.OpenProblems.Solutions.TbeOp6680
import TopologyByExample.OpenProblems.Solutions.TbeOp6680.Powers
import TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant
import TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star
import TopologyByExample.OpenProblems.Solutions.TorsionLocalOrbits
import TopologyByExample.OpenProblems.Solutions.TreeProfiles
import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.OpenProblems.TkachukCpVol4
meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Open-problem solution records against their statements (shard 01)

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

-- TBE-OP-0427 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoWellFilteredDcpoNotSober) ∨ (¬ TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoWellFilteredDcpoNotSober) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoWellFilteredDcpoNotSober)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoWellFilteredDcpoNotSober))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0427.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0427.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0427.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0427.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0427.proved

-- TBE-OP-0562 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlC52CompactContainsBetaNatOrPiCharOrConvSeq)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlC52CompactContainsBetaNatOrPiCharOrConvSeq))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0562.independent0562⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0562.independent0562⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0562.independent0562
example : True := (fun _ ↦ trivial) @TopologyByExample.OpenProblems.Solutions.TbeOp0562.models0562

-- TBE-OP-0641 (proved)
example : TopologyByExample.OpenProblems.TkachukCpVol4.ATEquivPreservesCoveringDim := TopologyByExample.OpenProblems.Solutions.TbeOp0641.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0641.proved

-- TBE-OP-0891 (proved)
example : TopologyByExample.OpenProblems.QagtPartQ3.HrusakShibakovFirstCountableRegularNotEmbedInSeqGroupZfc := TopologyByExample.OpenProblems.Solutions.TbeOp0891.solution
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0891.solution

-- TBE-OP-10460 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10460 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op10460
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op10460

-- TBE-OP-11012 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11012 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Cocountable.op11012
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Cocountable.op11012

-- TBE-OP-11063 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11063 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op11063
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op11063

-- TBE-OP-1231 (proved)
example : TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlP26HyperspaceCompactImageOfBaireCompCov := TopologyByExample.OpenProblems.Solutions.TbeOp1231.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1231.proved

-- TBE-OP-1579 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.RecentProgress3Part1.MetabelianTotallyMinimalGroupIsPrecompact) ∨ (¬ TopologyByExample.OpenProblems.RecentProgress3Part1.MetabelianTotallyMinimalGroupIsPrecompact) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.RecentProgress3Part1.MetabelianTotallyMinimalGroupIsPrecompact)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.RecentProgress3Part1.MetabelianTotallyMinimalGroupIsPrecompact))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1579.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1579.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1579.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1579.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1579.disproved

-- TBE-OP-2350 (disproved)
example : ¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At532LindelofSigmaGroupDeltaTight := TopologyByExample.OpenProblems.Solutions.TbeOp2350.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2350.disproved

-- TBE-OP-2408 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit2Ch38To55.MegrelishviliPolishGroupMetricGCompletionSameDim) ∨ (¬ TopologyByExample.OpenProblems.Opit2Ch38To55.MegrelishviliPolishGroupMetricGCompletionSameDim) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit2Ch38To55.MegrelishviliPolishGroupMetricGCompletionSameDim)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit2Ch38To55.MegrelishviliPolishGroupMetricGCompletionSameDim))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2408.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2408.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp2408.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp2408.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2408.disproved

-- TBE-OP-2447 (proved)
example : TopologyByExample.OpenProblems.SpmAndArxivSurveys.SpmChRothbergerBoundedGroupSquareNotMengerBounded := TopologyByExample.OpenProblems.Solutions.TbeOp2447.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2447.proved

-- TBE-OP-2482 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit2Ch01To17.GutevNoguraOddSymmetricProductSelectionImpliesNextEven) ∨ (¬ TopologyByExample.OpenProblems.Opit2Ch01To17.GutevNoguraOddSymmetricProductSelectionImpliesNextEven) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit2Ch01To17.GutevNoguraOddSymmetricProductSelectionImpliesNextEven)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit2Ch01To17.GutevNoguraOddSymmetricProductSelectionImpliesNextEven))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2482.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2482.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp2482.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp2482.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2482.proved

-- TBE-OP-2507 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit2Ch57To70.NorthBayGutevLscPerfectCompactValuedProperUscSelection) ∨ (¬ TopologyByExample.OpenProblems.Opit2Ch57To70.NorthBayGutevLscPerfectCompactValuedProperUscSelection) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit2Ch57To70.NorthBayGutevLscPerfectCompactValuedProperUscSelection)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit2Ch57To70.NorthBayGutevLscPerfectCompactValuedProperUscSelection))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2507.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2507.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp2507.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp2507.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2507.proved

-- TBE-OP-2900 (proved)
example : TopologyByExample.OpenProblems.Opit2Ch18To37.CharatonikSamulewiczSphereOpenDiameterMap := TopologyByExample.OpenProblems.Solutions.TbeOp2900.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2900.proved

-- TBE-OP-3175 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.QagtPartQ3.TkachukNonmetrizableLocallyConvexDisjointShrinking) ∨ (¬ TopologyByExample.OpenProblems.QagtPartQ3.TkachukNonmetrizableLocallyConvexDisjointShrinking) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.QagtPartQ3.TkachukNonmetrizableLocallyConvexDisjointShrinking)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.QagtPartQ3.TkachukNonmetrizableLocallyConvexDisjointShrinking))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3175.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3175.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp3175.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp3175.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3175.proved

-- TBE-OP-4128 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.RecentProgress2.BennettLutzerSorgenfreyLotsExtensionContinuousSeparatingFamily) ∨ (¬ TopologyByExample.OpenProblems.RecentProgress2.BennettLutzerSorgenfreyLotsExtensionContinuousSeparatingFamily) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.RecentProgress2.BennettLutzerSorgenfreyLotsExtensionContinuousSeparatingFamily)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.RecentProgress2.BennettLutzerSorgenfreyLotsExtensionContinuousSeparatingFamily))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4128.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4128.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp4128.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp4128.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4128.disproved

-- TBE-OP-4340 (disproved)
example : ¬ TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlH15ExpansiveGageExtendsToFullGage := TopologyByExample.OpenProblems.Solutions.TbeOp4340.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4340.disproved

-- TBE-OP-4381 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoKernelImageCoSober) ∨ (¬ TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoKernelImageCoSober) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoKernelImageCoSober)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoKernelImageCoSober))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4381.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4381.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp4381.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp4381.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4381.disproved

-- TBE-OP-4956 (proved)
example : TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.SeparableRFactorizableCountableExtentNonLindelofZFC := TopologyByExample.OpenProblems.Solutions.CountableSupportExtension.op4956
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.CountableSupportExtension.op4956

-- TBE-OP-4967 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.CompactConnectedCwComplexesRowMUA2x006NotAsphericalAndNotHSpace := TopologyByExample.OpenProblems.Solutions.TbeOp4967.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4967.proved

-- TBE-OP-5029 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x016NotCompactOpenHomeoGroupAndNotConnectedAndNHC278E7 := TopologyByExample.OpenProblems.Solutions.TbeOp5029.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5029.proved

-- TBE-OP-5084 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x071HomeomorphismFixedPointPropertyAndNotConnecH83A94F := TopologyByExample.OpenProblems.Solutions.TbeOp5084.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5084.proved

-- TBE-OP-5098 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x085HomogeneousAndHomeomorphismFixedPointProperHF3C4D3 := TopologyByExample.OpenProblems.Solutions.TbeOp5098.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5098.proved

-- TBE-OP-5105 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x092HomogeneousAndHomeomorphismFixedPointProperH24AD42 := TopologyByExample.OpenProblems.Solutions.TbeOp5105.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5105.proved

-- TBE-OP-5242 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA8x114NormalAndNotCompletelyNormalAndConnectedAndNotPH727ABF := TopologyByExample.OpenProblems.Solutions.TbeOp5242.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5242.proved

-- TBE-OP-5245 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA9x117T0AndNotT1AndNormalAndNotConnectedAndLocallyConHDCDDAD := TopologyByExample.OpenProblems.Solutions.TbeOp5245.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5245.proved

-- TBE-OP-5278 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA8x156NormalAndPathConnectedAndLocallyConnectedAndNotH0A017D := TopologyByExample.OpenProblems.Solutions.TbeOp5278.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5278.proved

-- TBE-OP-5282 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA9x160NotRegularAndNormalAndNotCompletelyNormalAndNotHEAE1E6 := TopologyByExample.OpenProblems.Solutions.TbeOp5282.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5282.proved

-- TBE-OP-5288 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA7x166T0AndCompletelyNormalAndLocallyConnectedAndNotFH3CC9A9 := TopologyByExample.OpenProblems.Solutions.TbeOp5288.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5288.proved

-- TBE-OP-5291 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA9x169T0AndNotT1AndConnectedAndNotPathConnectedAndNotH06714F := TopologyByExample.OpenProblems.Solutions.TbeOp5291.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5291.proved

-- TBE-OP-5311 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA7x197NormalAndConnectedAndNotLocallyConnectedAndSepaHA13DFC := TopologyByExample.OpenProblems.Solutions.TbeOp5311.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5311.proved

-- TBE-OP-5476 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x125NotHasCountableDispersionSetAndRigidAndDimAtMostOne := TopologyByExample.OpenProblems.Solutions.TbeOp5476.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5476.proved

-- TBE-OP-5680 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchOmegaOneHasOpenOrbits := TopologyByExample.OpenProblems.Solutions.TbeOp5680.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5680.disproved

-- TBE-OP-5687 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchOpcHewittTelophaseHasSeparable := TopologyByExample.OpenProblems.Solutions.TbeOp5687.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5687.disproved

-- TBE-OP-5702 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchRationalAffinePlaneCoLineSpaceHasTorsionHomeomorphismGroup := TopologyByExample.OpenProblems.Solutions.TbeOp5702.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5702.disproved

-- TBE-OP-5733 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchRigidNowhereLocallyCompactPolishHasTotallySeparated := TopologyByExample.OpenProblems.Solutions.TbeOp5733.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5733.disproved

-- TBE-OP-6202 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00010010011100001011000 := TopologyByExample.OpenProblems.Solutions.TreeProfiles.op6202
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TreeProfiles.op6202

-- TBE-OP-6218 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00011010011100101011000 := TopologyByExample.OpenProblems.Solutions.TreeProfiles.op6218
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TreeProfiles.op6218

-- TBE-OP-6569 (disproved)
example : ¬ TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00001000000101101000000 := TopologyByExample.OpenProblems.Solutions.TorsionLocalOrbits.op6569
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TorsionLocalOrbits.op6569

-- TBE-OP-6578 (disproved)
example : ¬ TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00001000000111101100000 := TopologyByExample.OpenProblems.Solutions.TorsionLocalOrbits.op6578
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TorsionLocalOrbits.op6578

-- TBE-OP-6581 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00001000001100101000000 := TopologyByExample.OpenProblems.Solutions.IncidenceSums.op6581
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IncidenceSums.op6581

-- TBE-OP-6738 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6738 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op6738
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op6738

-- TBE-OP-6953 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6953 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op6953
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op6953

-- TBE-OP-6989 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6989 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op6989
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op6989

-- TBE-OP-7021 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7021 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7021
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7021

-- TBE-OP-7137 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7137 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7137
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7137

-- TBE-OP-7199 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7199 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7199
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7199

-- TBE-OP-7405 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7405 := TopologyByExample.OpenProblems.Solutions.TbeOp6680.op7405
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6680.op7405

-- TBE-OP-7752 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7752 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7752
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7752

-- TBE-OP-7908 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7908 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval.op7908
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval.op7908

-- TBE-OP-7937 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7937 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op7937
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op7937

-- TBE-OP-7946 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7946 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7946
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7946

-- TBE-OP-8146 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8146 := TopologyByExample.OpenProblems.Solutions.SigmaGroup.op8146
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SigmaGroup.op8146

-- TBE-OP-8490 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8490 := TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact.disproved8490
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact.disproved8490

-- TBE-OP-8623 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8623 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op8623
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op8623

-- TBE-OP-8671 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8671 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single.op8671
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single.op8671

-- TBE-OP-8858 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8858 := TopologyByExample.OpenProblems.Solutions.RealcompactBetaBouquet.op8858
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RealcompactBetaBouquet.op8858

-- TBE-OP-8897 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8897 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op8897
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op8897

-- TBE-OP-9171 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9171)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9171))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.FewerThanContinuumCountablyMetacompact.independent9171⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.FewerThanContinuumCountablyMetacompact.independent9171⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.FewerThanContinuumCountablyMetacompact.independent9171
example : True := (fun _ ↦ trivial) @TopologyByExample.Forcing.chIndependentOfZFC

-- TBE-OP-9321 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9321 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric.op9321
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric.op9321

-- TBE-OP-9640 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9640 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9640
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9640

-- TBE-OP-9809 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9809 := TopologyByExample.OpenProblems.Solutions.LargeRealcompact.op9809
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.LargeRealcompact.op9809

-- TBE-OP-9829 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9829 := TopologyByExample.OpenProblems.Solutions.ForkPowerExamples.op9829
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ForkPowerExamples.op9829

-- TBE-OP-9839 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9839 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessContinuumSequentialFan.op9839
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessContinuumSequentialFan.op9839
