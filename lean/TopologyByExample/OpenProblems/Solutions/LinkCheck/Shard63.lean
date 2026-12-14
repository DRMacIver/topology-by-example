/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Axioms.Independence.CardinalCharacteristics
import TopologyByExample.Forcing.Bridge.Basic
import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.OpenProblems.CompactOpenQuestions
import TopologyByExample.OpenProblems.ContinuaAndDimension
import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
import TopologyByExample.OpenProblems.FrontierMined.NamedABC
import TopologyByExample.OpenProblems.FrontierMined.NamedDEF
import TopologyByExample.OpenProblems.FrontierMined.NamedGHI
import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
import TopologyByExample.OpenProblems.FrontierMined.NamedTUVWXYZ
import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.OpenProblems.Opit2Ch57To70
import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.RecentProgress3Part1
import TopologyByExample.OpenProblems.RecentProgress3Part2
import TopologyByExample.OpenProblems.Solutions.DispersionDimension
import TopologyByExample.OpenProblems.Solutions.ErdosInversion
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedUltrafilterDiscreteExt
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessContinuumSequentialFan
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval
import TopologyByExample.OpenProblems.Solutions.IncidenceSums
import TopologyByExample.OpenProblems.Solutions.IndependentSpaceCells
import TopologyByExample.OpenProblems.Solutions.OrderedRigidity
import TopologyByExample.OpenProblems.Solutions.PseudoArcExtension.Swaps
import TopologyByExample.OpenProblems.Solutions.RealPowerCech
import TopologyByExample.OpenProblems.Solutions.RigidDispersion
import TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact
import TopologyByExample.OpenProblems.Solutions.SigmaGroup.SigmaCases
import TopologyByExample.OpenProblems.Solutions.SingularFibers.Example
import TopologyByExample.OpenProblems.Solutions.TbeOp0027
import TopologyByExample.OpenProblems.Solutions.TbeOp0049
import TopologyByExample.OpenProblems.Solutions.TbeOp0172
import TopologyByExample.OpenProblems.Solutions.TbeOp0224
import TopologyByExample.OpenProblems.Solutions.TbeOp0229
import TopologyByExample.OpenProblems.Solutions.TbeOp0263
import TopologyByExample.OpenProblems.Solutions.TbeOp0322
import TopologyByExample.OpenProblems.Solutions.TbeOp0535
import TopologyByExample.OpenProblems.Solutions.TbeOp0587
import TopologyByExample.OpenProblems.Solutions.TbeOp0855
import TopologyByExample.OpenProblems.Solutions.TbeOp1049
import TopologyByExample.OpenProblems.Solutions.TbeOp1083
import TopologyByExample.OpenProblems.Solutions.TbeOp1608
import TopologyByExample.OpenProblems.Solutions.TbeOp2431
import TopologyByExample.OpenProblems.Solutions.TbeOp2810
import TopologyByExample.OpenProblems.Solutions.TbeOp3236
import TopologyByExample.OpenProblems.Solutions.TbeOp3920
import TopologyByExample.OpenProblems.Solutions.TbeOp4284
import TopologyByExample.OpenProblems.Solutions.TbeOp4779
import TopologyByExample.OpenProblems.Solutions.TbeOp5062
import TopologyByExample.OpenProblems.Solutions.TbeOp5155
import TopologyByExample.OpenProblems.Solutions.TbeOp5180
import TopologyByExample.OpenProblems.Solutions.TbeOp5232
import TopologyByExample.OpenProblems.Solutions.TbeOp5302
import TopologyByExample.OpenProblems.Solutions.TbeOp5334
import TopologyByExample.OpenProblems.Solutions.TbeOp5447
import TopologyByExample.OpenProblems.Solutions.TbeOp5462
import TopologyByExample.OpenProblems.Solutions.TbeOp5466
import TopologyByExample.OpenProblems.Solutions.TbeOp5482
import TopologyByExample.OpenProblems.Solutions.TbeOp5561
import TopologyByExample.OpenProblems.Solutions.TbeOp5659
import TopologyByExample.OpenProblems.Solutions.TbeOp5787
import TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree
import TopologyByExample.OpenProblems.Solutions.TbeOp6663.PunctureCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric
import TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut
import TopologyByExample.OpenProblems.Solutions.TbeOp6674
import TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists
import TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi
import TopologyByExample.OpenProblems.Solutions.UncountableIncidence
import TopologyByExample.OpenProblems.TkachukCpVol4
meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Open-problem solution records against their statements (shard 63)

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

-- TBE-OP-0027 (proved)
example : TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.TEquivPreservesCoveringDimCompact := TopologyByExample.OpenProblems.Solutions.TbeOp0027.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0027.proved

-- TBE-OP-0049 (proved)
example : TopologyByExample.OpenProblems.EncyclopediaAndHandbook.SchauderConjectureHausdorffTvs := TopologyByExample.OpenProblems.Schauder.schauder
assert_standard_axioms TopologyByExample.OpenProblems.Schauder.schauder

-- TBE-OP-0224 (proved)
example : TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.MetrizableConsonantNotCompletelyMetrizableZFC := TopologyByExample.OpenProblems.Solutions.TbeOp0224.solution
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0224.solution

-- TBE-OP-0229 (proved)
example : TopologyByExample.OpenProblems.TkachukCpVol4.TEquivPreservesLindelofDegree := TopologyByExample.OpenProblems.Solutions.TbeOp0229.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0229.proved

-- TBE-OP-0263 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlClassic4ClosedIrreducibleImageOfM1IsM1) ∨ (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlClassic4ClosedIrreducibleImageOfM1IsM1) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlClassic4ClosedIrreducibleImageOfM1IsM1)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlClassic4ClosedIrreducibleImageOfM1IsM1))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Op0263.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Op0263.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Op0263.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Op0263.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Op0263.proved

-- TBE-OP-0535 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlC30PseudocompactMetaLindelofNoncompactZfc) ∨ (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlC30PseudocompactMetaLindelofNoncompactZfc) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlC30PseudocompactMetaLindelofNoncompactZfc)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlC30PseudocompactMetaLindelofNoncompactZfc))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0535.solution
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0535.solution)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0535.solution⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0535.solution⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0535.solution

-- TBE-OP-0587 (disproved)
example : ¬ TopologyByExample.OpenProblems.Opit2Ch57To70.LvivShchepinNormalBicommutativeFunctorIsOpen := TopologyByExample.OpenProblems.Solutions.TbeOp0587.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0587.disproved

-- TBE-OP-0721 (disproved)
example : ¬ TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis91RogersCyclicIndecomposableHomogeneousCurveSolenoidQuotient := TopologyByExample.OpenProblems.Solutions.TbeOp0172.disproved0721
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0172.disproved0721

-- TBE-OP-0855 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At425CountablyCompactGroupDenseSequentialSubspace) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At425CountablyCompactGroupDenseSequentialSubspace) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At425CountablyCompactGroupDenseSequentialSubspace)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At425CountablyCompactGroupDenseSequentialSubspace))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0855.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0855.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0855.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0855.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0855.disproved

-- TBE-OP-10198 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10198 := TopologyByExample.OpenProblems.Solutions.TbeOp6663.op10198
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6663.op10198

-- TBE-OP-1049 (proved)
example : TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlNewClassicWatsonLinearLowerBoundFiniteT0 := TopologyByExample.OpenProblems.Solutions.TbeOp1049.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1049.proved

-- TBE-OP-10984 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10984 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op10984
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op10984

-- TBE-OP-10985 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10985 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op10985
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op10985

-- TBE-OP-11113 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11113 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op11113
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op11113

-- TBE-OP-1176 (disproved)
example : ¬ TopologyByExample.OpenProblems.ContinuaAndDimension.CompactMetricOneDimSubsetImpliesCompactOneDimSubset := TopologyByExample.OpenProblems.SingularFibers.not_1176
assert_standard_axioms TopologyByExample.OpenProblems.SingularFibers.not_1176

-- TBE-OP-1578 (disproved)
example : ¬ TopologyByExample.OpenProblems.RecentProgress3Part1.LocallyCompactGroupRetractOfMinimalLocallyCompactGroup := TopologyByExample.OpenProblems.Solutions.TbeOp0322.not_retract_rp
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0322.not_retract_rp

-- TBE-OP-2073 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis17ContinuousPlaneDecompositionHasHiElement) ∨ (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis17ContinuousPlaneDecompositionHasHiElement) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis17ContinuousPlaneDecompositionHasHiElement)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis17ContinuousPlaneDecompositionHasHiElement))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1608.lewis_disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1608.lewis_disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1608.lewis_disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1608.lewis_disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1608.lewis_disproved

-- TBE-OP-2431 (disproved)
example : ¬ TopologyByExample.OpenProblems.RecentProgress3Part1.AffineGroupSeparableHilbertSpaceIsMinimal := TopologyByExample.OpenProblems.Solutions.AffineRotations.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.AffineRotations.disproved

-- TBE-OP-2810 (proved)
example : TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.InfiniteAbelianBohrLeftSeparated := TopologyByExample.OpenProblems.Solutions.TbeOp2810.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2810.proved

-- TBE-OP-3145 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.QagtPartQ3.TkachukCpCompactHasDenseFuncCountableSubspace) ∨ (¬ TopologyByExample.OpenProblems.QagtPartQ3.TkachukCpCompactHasDenseFuncCountableSubspace) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.QagtPartQ3.TkachukCpCompactHasDenseFuncCountableSubspace)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.QagtPartQ3.TkachukCpCompactHasDenseFuncCountableSubspace))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1083.compact_disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1083.compact_disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1083.compact_disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1083.compact_disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1083.compact_disproved

-- TBE-OP-3236 (proved)
example : TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.CompactGDeltaInHausdorffParatopologicalGroupDyadic := TopologyByExample.OpenProblems.Solutions.TbeOp3236.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3236.proved

-- TBE-OP-3346 (disproved)
example : ¬ TopologyByExample.OpenProblems.Opit2Ch57To70.FedorchukCompactHereditarilyNonWidIsStrongly := TopologyByExample.OpenProblems.SingularFibers.not_3346
assert_standard_axioms TopologyByExample.OpenProblems.SingularFibers.not_3346

-- TBE-OP-3920 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At241HausdorffCountablyCompactParaTopologicallyPeriodic) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At241HausdorffCountablyCompactParaTopologicallyPeriodic) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At241HausdorffCountablyCompactParaTopologicallyPeriodic)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At241HausdorffCountablyCompactParaTopologicallyPeriodic))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3920.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3920.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp3920.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp3920.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3920.disproved

-- TBE-OP-3924 (disproved)
example : ¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At466RealPowerOmegaOneCechCompleteSelfGrasp := TopologyByExample.OpenProblems.Solutions.RealPowerCech.noCechCompleteSum
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RealPowerCech.noCechCompleteSum

-- TBE-OP-4284 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.RecentProgress3Part2.HrusakMartinezRuizNormalWdsImpliesDs) ∨ (¬ TopologyByExample.OpenProblems.RecentProgress3Part2.HrusakMartinezRuizNormalWdsImpliesDs) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.RecentProgress3Part2.HrusakMartinezRuizNormalWdsImpliesDs)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.RecentProgress3Part2.HrusakMartinezRuizNormalWdsImpliesDs))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4284.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4284.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp4284.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp4284.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4284.disproved

-- TBE-OP-4779 (proved)
example : TopologyByExample.OpenProblems.QagtPartQ3.GeorgiouAlexandroffT0ExactSmallIndAndQuasiDim := TopologyByExample.OpenProblems.Solutions.TbeOp4779.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4779.proved

-- TBE-OP-5062 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x049AbelianHomeomorphismGroupAndNotT1AndNotConnected := TopologyByExample.OpenProblems.Solutions.TbeOp5062.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5062.proved

-- TBE-OP-5155 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA6x006NotRegularAndNormalAndConnectedAndNotPathConnecH16148C := TopologyByExample.OpenProblems.Solutions.TbeOp5155.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5155.proved

-- TBE-OP-5180 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x039CompletelyRegularAndNotNormalAndLocallyPathConnH7D51C6 := TopologyByExample.OpenProblems.Solutions.TbeOp5180.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5180.proved

-- TBE-OP-5232 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA6x104RegularAndNotNormalAndPathConnectedAndNotLocallHCE0D66 := TopologyByExample.OpenProblems.Solutions.TbeOp5232.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5232.proved

-- TBE-OP-5302 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA5x183CompletelyNormalAndPathConnectedAndNotFirstCounH1D2856 := TopologyByExample.OpenProblems.Solutions.TbeOp5302.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5302.proved

-- TBE-OP-5334 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA5x220CompletelyRegularAndLocallyPathConnectedAndFirsH3B800E := TopologyByExample.OpenProblems.Solutions.TbeOp5334.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5334.proved

-- TBE-OP-5382 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x029TotallyPathDisconnectedAndBihomogeneousAndNotCountH2ABE74 := TopologyByExample.OpenProblems.Solutions.PseudoArcExtension.polish_witness
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.PseudoArcExtension.polish_witness

-- TBE-OP-5447 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA5x096NotLocallyConnectedAndNotTotallyPathDisconnectedAnHC6CAD6 := TopologyByExample.OpenProblems.Solutions.TbeOp5447.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5447.proved

-- TBE-OP-5462 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA4x111ConnectedAndNotBiconnectedAndNotSigmaCompactAndFinH8FF899 := TopologyByExample.OpenProblems.Solutions.TbeOp5462.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5462.proved

-- TBE-OP-5466 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA5x115LocallyConnectedAndHasCountableDispersionSetAndConH784A5C := TopologyByExample.OpenProblems.Solutions.TbeOp5466.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5466.proved

-- TBE-OP-5482 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x131PathConnectedAndNotLocallyConnectedAndNowhereLocalH6E32C1 := TopologyByExample.OpenProblems.Solutions.TbeOp5482.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5482.proved

-- TBE-OP-5561 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchCollapsedBernsteinSetHasWeaklyLocallyCompact := TopologyByExample.OpenProblems.Solutions.TbeOp5561.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5561.disproved

-- TBE-OP-5613 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.PartialMatchFranklinRajagopalanSpaceHasFirstCountable)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchFranklinRajagopalanSpaceHasFirstCountable))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.IndependentSpaceCells.op5613⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.IndependentSpaceCells.op5613⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IndependentSpaceCells.op5613
example : True := (fun _ ↦ trivial) @TopologyByExample.Forcing.towerNumberEqAleph1IndependentOfZFC

-- TBE-OP-5627 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchHighDimDispersionPolishSpaceHasCountableDimensional := TopologyByExample.OpenProblems.Solutions.DispersionDimension.op5627
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.DispersionDimension.op5627

-- TBE-OP-5659 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchMichaelLineTimesIrrationalsHasFinitelyManyOrbits := TopologyByExample.OpenProblems.Solutions.TbeOp5659.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5659.proved

-- TBE-OP-5787 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchUncountableBouquetHasLindelof := TopologyByExample.OpenProblems.Solutions.TbeOp5787.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5787.disproved

-- TBE-OP-5964 (disproved)
example : ¬ TopologyByExample.OpenProblems.CompactOpenQuestions.CompactOpenGroupCompleteErdosSpace := TopologyByExample.OpenProblems.Solutions.ErdosInversion.op5964
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ErdosInversion.op5964

-- TBE-OP-6180 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00000110011100101011000 := TopologyByExample.OpenProblems.Solutions.UncountableIncidence.op6180
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.UncountableIncidence.op6180

-- TBE-OP-6192 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00001110011100001001000 := TopologyByExample.OpenProblems.Solutions.UncountableIncidence.op6192
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.UncountableIncidence.op6192

-- TBE-OP-6635 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00011000001110001000000 := TopologyByExample.OpenProblems.Solutions.IncidenceSums.op6635
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IncidenceSums.op6635

-- TBE-OP-6674 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6674 := TopologyByExample.OpenProblems.Solutions.TbeOp6674.op6674
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6674.op6674

-- TBE-OP-6781 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6781 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6781
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6781

-- TBE-OP-6886 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6886 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6886
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6886

-- TBE-OP-6939 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6939 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op6939
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op6939

-- TBE-OP-7058 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7058 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7058
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7058

-- TBE-OP-7145 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7145 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7145
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7145

-- TBE-OP-7169 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7169 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7169
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7169

-- TBE-OP-7277 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7277 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7277
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7277

-- TBE-OP-7315 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7315 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7315
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7315

-- TBE-OP-7397 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7397 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7397
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7397

-- TBE-OP-7549 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7549 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7549
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7549

-- TBE-OP-7592 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7592 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedUltrafilterDiscreteExt.op7592
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedUltrafilterDiscreteExt.op7592

-- TBE-OP-7696 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7696 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7696
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7696

-- TBE-OP-7697 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7697 := TopologyByExample.OpenProblems.Solutions.SigmaGroup.op7697
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SigmaGroup.op7697

-- TBE-OP-7808 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7808 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7808
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7808

-- TBE-OP-7883 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7883 := TopologyByExample.OpenProblems.Solutions.OrderedRigidity.op7883
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.OrderedRigidity.op7883

-- TBE-OP-8139 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8139 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval.op8139
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval.op8139

-- TBE-OP-8166 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8166 := TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact.disproved8166
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact.disproved8166

-- TBE-OP-8492 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8492 := TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op8492
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op8492

-- TBE-OP-8546 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8546 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval.op8546
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval.op8546

-- TBE-OP-8631 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8631 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases.op8631
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases.op8631

-- TBE-OP-8792 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8792 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric.op8792
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric.op8792

-- TBE-OP-8793 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8793 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessContinuumSequentialFan.op8793
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessContinuumSequentialFan.op8793

-- TBE-OP-8827 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8827 := TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op8827
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op8827

-- TBE-OP-8853 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8853 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric.op8853
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric.op8853

-- TBE-OP-9006 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9006 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9006
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9006

-- TBE-OP-9061 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9061 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedUltrafilterDiscreteExt.op9061
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedUltrafilterDiscreteExt.op9061

-- TBE-OP-9090 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9090 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9090
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9090

-- TBE-OP-9290 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9290 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op9290
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op9290

-- TBE-OP-9567 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9567 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases.op9567
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases.op9567

-- TBE-OP-9667 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9667 := TopologyByExample.OpenProblems.Solutions.TbeOp6663.op9667
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6663.op9667
