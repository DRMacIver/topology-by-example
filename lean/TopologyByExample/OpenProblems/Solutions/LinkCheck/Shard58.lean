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
import TopologyByExample.OpenProblems.ContinuaAndDimension
import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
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
import TopologyByExample.OpenProblems.FrontierMined.NamedGHI
import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ
import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.OpenProblems.Opit2Ch57To70
import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.RecentProgress3Part1
import TopologyByExample.OpenProblems.RecentProgress3Part2
import TopologyByExample.OpenProblems.Solutions.CantorSpikeSweep
import TopologyByExample.OpenProblems.Solutions.CompleteErdos.Homogeneity
import TopologyByExample.OpenProblems.Solutions.DimensionGap.Example
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval
import TopologyByExample.OpenProblems.Solutions.FewerThanContinuumPSpaces
import TopologyByExample.OpenProblems.Solutions.FixedPointWedges
import TopologyByExample.OpenProblems.Solutions.FortissimoRestrictionNotNormal
import TopologyByExample.OpenProblems.Solutions.IncidenceSums
import TopologyByExample.OpenProblems.Solutions.OrderedRigidity
import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Independence
import TopologyByExample.OpenProblems.Solutions.PerfectOrder
import TopologyByExample.OpenProblems.Solutions.RigidDispersion
import TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact
import TopologyByExample.OpenProblems.Solutions.SigmaGroup.SigmaCases
import TopologyByExample.OpenProblems.Solutions.TbeOp0421
import TopologyByExample.OpenProblems.Solutions.TbeOp0548
import TopologyByExample.OpenProblems.Solutions.TbeOp0810
import TopologyByExample.OpenProblems.Solutions.TbeOp0903
import TopologyByExample.OpenProblems.Solutions.TbeOp1158
import TopologyByExample.OpenProblems.Solutions.TbeOp2268
import TopologyByExample.OpenProblems.Solutions.TbeOp2656.Obstruction
import TopologyByExample.OpenProblems.Solutions.TbeOp2722
import TopologyByExample.OpenProblems.Solutions.TbeOp2959
import TopologyByExample.OpenProblems.Solutions.TbeOp3110
import TopologyByExample.OpenProblems.Solutions.TbeOp3296
import TopologyByExample.OpenProblems.Solutions.TbeOp3468
import TopologyByExample.OpenProblems.Solutions.TbeOp3927
import TopologyByExample.OpenProblems.Solutions.TbeOp4110
import TopologyByExample.OpenProblems.Solutions.TbeOp4165
import TopologyByExample.OpenProblems.Solutions.TbeOp4412
import TopologyByExample.OpenProblems.Solutions.TbeOp4658
import TopologyByExample.OpenProblems.Solutions.TbeOp4668
import TopologyByExample.OpenProblems.Solutions.TbeOp4737
import TopologyByExample.OpenProblems.Solutions.TbeOp4937
import TopologyByExample.OpenProblems.Solutions.TbeOp5101
import TopologyByExample.OpenProblems.Solutions.TbeOp5238
import TopologyByExample.OpenProblems.Solutions.TbeOp5511
import TopologyByExample.OpenProblems.Solutions.TbeOp5678
import TopologyByExample.OpenProblems.Solutions.TbeOp5691
import TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree
import TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric
import TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup
import TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut
import TopologyByExample.OpenProblems.Solutions.TbeOp6680.Integers
import TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists
import TopologyByExample.OpenProblems.Solutions.TbeOp6720.Small
import TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star
import TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi
import TopologyByExample.OpenProblems.SpmAndArxivSurveys
meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Open-problem solution records against their statements (shard 58)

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

-- TBE-OP-0030 (proved)
example : TopologyByExample.OpenProblems.ContinuaAndDimension.MetricSpaceDimMinusIndGtOne := TopologyByExample.OpenProblems.DimensionGap.proved_0030
assert_standard_axioms TopologyByExample.OpenProblems.DimensionGap.proved_0030

-- TBE-OP-0421 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.MichaelSelectionConvexGDelta) ∨ (¬ TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.MichaelSelectionConvexGDelta) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.MichaelSelectionConvexGDelta)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.MichaelSelectionConvexGDelta))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0421.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0421.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0421.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0421.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0421.disproved

-- TBE-OP-0548 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.RecentProgress3Part2.HrusakPlusRamseyMadFamilyZfc) ∨ (¬ TopologyByExample.OpenProblems.RecentProgress3Part2.HrusakPlusRamseyMadFamilyZfc) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.RecentProgress3Part2.HrusakPlusRamseyMadFamilyZfc)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.RecentProgress3Part2.HrusakPlusRamseyMadFamilyZfc))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0548.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0548.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0548.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0548.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0548.proved

-- TBE-OP-0810 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.QagtPartQ3.ZhaoCompleteLatticeCSigmaDetermined) ∨ (¬ TopologyByExample.OpenProblems.QagtPartQ3.ZhaoCompleteLatticeCSigmaDetermined) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.QagtPartQ3.ZhaoCompleteLatticeCSigmaDetermined)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.QagtPartQ3.ZhaoCompleteLatticeCSigmaDetermined))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0810.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0810.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0810.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0810.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0810.disproved

-- TBE-OP-0903 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ContinuaAndDimension.ConeOverDendroidFPP) ∨ (¬ TopologyByExample.OpenProblems.ContinuaAndDimension.ConeOverDendroidFPP) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ContinuaAndDimension.ConeOverDendroidFPP)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ContinuaAndDimension.ConeOverDendroidFPP))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0903.coneOverDendroidFPP
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0903.coneOverDendroidFPP)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0903.coneOverDendroidFPP⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0903.coneOverDendroidFPP⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0903.coneOverDendroidFPP

-- TBE-OP-10033 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10033 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op10033
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op10033

-- TBE-OP-10265 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10265 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op10265
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op10265

-- TBE-OP-10286 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10286 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases.op10286
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases.op10286

-- TBE-OP-10689 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10689 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op10689
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op10689

-- TBE-OP-10831 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10831 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op10831
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op10831

-- TBE-OP-1158 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlP41ProductTwoStarLindelofGroupsNotStarLin) ∨ (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlP41ProductTwoStarLindelofGroupsNotStarLin) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlP41ProductTwoStarLindelofGroupsNotStarLin)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlP41ProductTwoStarLindelofGroupsNotStarLin))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1158.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1158.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1158.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1158.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1158.proved

-- TBE-OP-2204 (disproved)
example : ¬ TopologyByExample.OpenProblems.RecentProgress3Part1.HomogeneousTychonoffCosetOfSemitopologicalGroup := TopologyByExample.OpenProblems.Solutions.TbeOp2656.notCoset
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2656.notCoset

-- TBE-OP-2268 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoClosedSetLatticeNonSoberScott) ∨ (¬ TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoClosedSetLatticeNonSoberScott) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoClosedSetLatticeNonSoberScott)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoClosedSetLatticeNonSoberScott))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2268.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2268.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp2268.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp2268.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2268.proved

-- TBE-OP-2722 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.TychonoffRHarmonicNotLocallyCompact) ∨ (¬ TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.TychonoffRHarmonicNotLocallyCompact) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.TychonoffRHarmonicNotLocallyCompact)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.TychonoffRHarmonicNotLocallyCompact))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2722.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2722.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp2722.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp2722.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2722.proved

-- TBE-OP-2959 (disproved)
example : ¬ TopologyByExample.OpenProblems.QagtPartQ2.BellaHLindelofULindelof := TopologyByExample.OpenProblems.Solutions.TbeOp2959.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2959.disproved

-- TBE-OP-3110 (disproved)
example : ¬ TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.GreatestSplittingTopologyRegular := TopologyByExample.OpenProblems.Solutions.TbeOp3110.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3110.disproved

-- TBE-OP-3296 (disproved)
example : ¬ TopologyByExample.OpenProblems.RecentProgress3Part1.AffineGroupBanachSpaceIsMinimal := TopologyByExample.OpenProblems.Solutions.TbeOp3296.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3296.disproved

-- TBE-OP-3468 (proved)
example : TopologyByExample.OpenProblems.Opit2Ch01To17.OkunevOnePointCompactificationPsiSquareDegreeThree := TopologyByExample.OpenProblems.Solutions.TbeOp3468.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3468.proved

-- TBE-OP-3877 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlL41FortissimoRestrictionCpNormal) ∨ (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlL41FortissimoRestrictionCpNormal) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlL41FortissimoRestrictionCpNormal)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlL41FortissimoRestrictionCpNormal))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.not_pearlL41FortissimoRestrictionCpNormal
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.not_pearlL41FortissimoRestrictionCpNormal)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.not_pearlL41FortissimoRestrictionCpNormal⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.not_pearlL41FortissimoRestrictionCpNormal⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.not_pearlL41FortissimoRestrictionCpNormal

-- TBE-OP-3927 (disproved)
example : ¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At522DenseKappaNarrowSubgroupHausdorffQuasiIsKappaNarrow := TopologyByExample.OpenProblems.Solutions.TbeOp3927.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3927.disproved

-- TBE-OP-4110 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit2Ch57To70.BstSemispectralSIfiableIsHSpectralifiable) ∨ (¬ TopologyByExample.OpenProblems.Opit2Ch57To70.BstSemispectralSIfiableIsHSpectralifiable) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit2Ch57To70.BstSemispectralSIfiableIsHSpectralifiable)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit2Ch57To70.BstSemispectralSIfiableIsHSpectralifiable))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4110.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4110.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp4110.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp4110.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4110.proved

-- TBE-OP-4165 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.FreeParatopologicalGroupBoundedCharacterization) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.FreeParatopologicalGroupBoundedCharacterization) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.FreeParatopologicalGroupBoundedCharacterization)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.FreeParatopologicalGroupBoundedCharacterization))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4165.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4165.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp4165.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp4165.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4165.disproved

-- TBE-OP-4412 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.GDeltaDenseSubgroupRFactorizableParatopologicalGroupCEmbedded) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.GDeltaDenseSubgroupRFactorizableParatopologicalGroupCEmbedded) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.GDeltaDenseSubgroupRFactorizableParatopologicalGroupCEmbedded)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.GDeltaDenseSubgroupRFactorizableParatopologicalGroupCEmbedded))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4412.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4412.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp4412.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp4412.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4412.proved

-- TBE-OP-4658 (proved)
example : TopologyByExample.OpenProblems.QagtPartQ2.GeorgiouExistsZCompactOpenDistinctCompactOpen := TopologyByExample.OpenProblems.Solutions.TbeOp4658.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4658.proved

-- TBE-OP-4668 (disproved)
example : ¬ TopologyByExample.OpenProblems.QagtPartQ2.ChatyrkoNyagahakwaHomeoImagesVitaliUnionNoBaireProperty := TopologyByExample.OpenProblems.Solutions.TbeOp4668.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4668.disproved

-- TBE-OP-4737 (proved)
example : TopologyByExample.OpenProblems.QagtPartQ1.FedorchukHomotopyDominatedMonotoneTrLInd := TopologyByExample.OpenProblems.Solutions.TbeOp4737.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4737.proved

-- TBE-OP-4871 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.OtherPropsFrontier20T6AndCountCompactAndNotWlc)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.OtherPropsFrontier20T6AndCountCompactAndNotWlc))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.PerfectNormal.independent4871⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.PerfectNormal.independent4871⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.PerfectNormal.independent4871
example : True := (fun _ ↦ trivial) @TopologyByExample.OpenProblems.Solutions.PerfectNormal.models4864

-- TBE-OP-4937 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.FrontierMined.TransferProductBaire) ∨ (¬ TopologyByExample.OpenProblems.FrontierMined.TransferProductBaire) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.TransferProductBaire)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.TransferProductBaire))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4937.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4937.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp4937.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp4937.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4937.disproved

-- TBE-OP-5101 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x088NotCompactOpenHomeoGroupAndT2AndNotMetrizable := TopologyByExample.OpenProblems.Solutions.TbeOp5101.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5101.proved

-- TBE-OP-5238 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA7x110NormalAndConnectedAndNotPathConnectedAndNotLocaH44DBC2 := TopologyByExample.OpenProblems.Solutions.TbeOp5238.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5238.proved

-- TBE-OP-5512 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x161NotPathConnectedAndFixedPointPropertyAndNotDimAtMostOne := TopologyByExample.OpenProblems.Solutions.TbeOp5512.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5512.proved

-- TBE-OP-5572 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.FrontierMined.PartialMatchCompleteErdosSpaceHasCountableDenseHomogeneous) ∨ (¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchCompleteErdosSpaceHasCountableDenseHomogeneous) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.PartialMatchCompleteErdosSpaceHasCountableDenseHomogeneous)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchCompleteErdosSpaceHasCountableDenseHomogeneous))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.ErdosHomogeneity.op5572
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.ErdosHomogeneity.op5572)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.ErdosHomogeneity.op5572⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.ErdosHomogeneity.op5572⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ErdosHomogeneity.op5572

-- TBE-OP-5638 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchIrrationalCoordinatePlaneHasDimAtMostOne := TopologyByExample.OpenProblems.Solutions.FixedPointWedges.op5638
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.FixedPointWedges.op5638

-- TBE-OP-5678 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchOmegaOneHasCompactOpenHomeoGroup := TopologyByExample.OpenProblems.Solutions.TbeOp5678.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5678.disproved

-- TBE-OP-5691 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchOscillatoryPunctiformGraphHasFiniteDimensional := TopologyByExample.OpenProblems.Solutions.TbeOp5691.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5691.proved

-- TBE-OP-6627 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00011000000110001000000 := TopologyByExample.OpenProblems.Solutions.IncidenceSums.op6627
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IncidenceSums.op6627

-- TBE-OP-6670 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6670 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op6670
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op6670

-- TBE-OP-6993 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6993 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6993
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6993

-- TBE-OP-7273 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7273 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7273
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7273

-- TBE-OP-7506 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7506 := TopologyByExample.OpenProblems.Solutions.SigmaGroup.op7506
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SigmaGroup.op7506

-- TBE-OP-7535 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7535 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7535
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7535

-- TBE-OP-7662 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7662 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7662
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7662

-- TBE-OP-7672 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7672 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7672
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7672

-- TBE-OP-7833 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7833 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op7833
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op7833

-- TBE-OP-8190 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8190 := TopologyByExample.OpenProblems.Solutions.OrderedRigidity.op8190
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.OrderedRigidity.op8190

-- TBE-OP-8201 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8201 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8201
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8201

-- TBE-OP-8319 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8319 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval.op8319
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval.op8319

-- TBE-OP-8442 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8442 := TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact.disproved8442
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact.disproved8442

-- TBE-OP-8507 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8507 := TopologyByExample.OpenProblems.Solutions.IntegerGroupExamples.op8507
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IntegerGroupExamples.op8507

-- TBE-OP-8521 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8521 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op8521
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op8521

-- TBE-OP-8549 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8549 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Small.op8549
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Small.op8549

-- TBE-OP-9118 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9118)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9118))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.FewerThanContinuumPSpaces.independent9118⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.FewerThanContinuumPSpaces.independent9118⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.FewerThanContinuumPSpaces.independent9118
example : True := (fun _ ↦ trivial) @TopologyByExample.Forcing.chIndependentOfZFC

-- TBE-OP-9198 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9198 := TopologyByExample.OpenProblems.Solutions.CantorSpikeSweep.op9198
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.CantorSpikeSweep.op9198

-- TBE-OP-9479 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9479 := TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op9479
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op9479

-- TBE-OP-9555 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9555 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric.op9555
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric.op9555

-- TBE-OP-9613 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9613 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases.op9613
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases.op9613

-- TBE-OP-9697 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9697 := TopologyByExample.OpenProblems.Solutions.PerfectOrder.op9697
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.PerfectOrder.op9697

-- TBE-OP-9774 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9774 := TopologyByExample.OpenProblems.Solutions.IntegerGroupExamples.op9774
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IntegerGroupExamples.op9774

-- TBE-OP-9812 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9812 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Small.op9812
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Small.op9812

-- TBE-OP-9977 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9977 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op9977
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op9977
