/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Forcing.Bridge.Basic
import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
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
import TopologyByExample.OpenProblems.FrontierMined.Domains
import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
import TopologyByExample.OpenProblems.FrontierMined.Implications
import TopologyByExample.OpenProblems.FrontierMined.NamedABC
import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ
import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.OpenProblems.Opit2Ch57To70
import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.OpenProblems.RecentProgress3Part1
import TopologyByExample.OpenProblems.Solutions.AbelianZariski
import TopologyByExample.OpenProblems.Solutions.CantorSpikeSweep
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessUltrafilterGroup
import TopologyByExample.OpenProblems.Solutions.HomogeneousCellularity
import TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.Cases
import TopologyByExample.OpenProblems.Solutions.OrderedRigidity
import TopologyByExample.OpenProblems.Solutions.PerfectNormalSequences
import TopologyByExample.OpenProblems.Solutions.RigidDispersion
import TopologyByExample.OpenProblems.Solutions.SeparableProfiles
import TopologyByExample.OpenProblems.Solutions.SigmaGroup.SigmaCases
import TopologyByExample.OpenProblems.Solutions.TbeOp0172
import TopologyByExample.OpenProblems.Solutions.TbeOp0284
import TopologyByExample.OpenProblems.Solutions.TbeOp0442
import TopologyByExample.OpenProblems.Solutions.TbeOp0473
import TopologyByExample.OpenProblems.Solutions.TbeOp0898
import TopologyByExample.OpenProblems.Solutions.TbeOp1071
import TopologyByExample.OpenProblems.Solutions.TbeOp1139
import TopologyByExample.OpenProblems.Solutions.TbeOp1418
import TopologyByExample.OpenProblems.Solutions.TbeOp1952
import TopologyByExample.OpenProblems.Solutions.TbeOp2021
import TopologyByExample.OpenProblems.Solutions.TbeOp2411
import TopologyByExample.OpenProblems.Solutions.TbeOp2421
import TopologyByExample.OpenProblems.Solutions.TbeOp2656.Profiles
import TopologyByExample.OpenProblems.Solutions.TbeOp3185
import TopologyByExample.OpenProblems.Solutions.TbeOp3570
import TopologyByExample.OpenProblems.Solutions.TbeOp3585
import TopologyByExample.OpenProblems.Solutions.TbeOp3880
import TopologyByExample.OpenProblems.Solutions.TbeOp3948
import TopologyByExample.OpenProblems.Solutions.TbeOp4780
import TopologyByExample.OpenProblems.Solutions.TbeOp4857
import TopologyByExample.OpenProblems.Solutions.TbeOp4902
import TopologyByExample.OpenProblems.Solutions.TbeOp5025
import TopologyByExample.OpenProblems.Solutions.TbeOp5079
import TopologyByExample.OpenProblems.Solutions.TbeOp5253
import TopologyByExample.OpenProblems.Solutions.TbeOp5262
import TopologyByExample.OpenProblems.Solutions.TbeOp5326
import TopologyByExample.OpenProblems.Solutions.TbeOp5354
import TopologyByExample.OpenProblems.Solutions.TbeOp5490
import TopologyByExample.OpenProblems.Solutions.TbeOp5521
import TopologyByExample.OpenProblems.Solutions.TbeOp5576
import TopologyByExample.OpenProblems.Solutions.TbeOp5673
import TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree
import TopologyByExample.OpenProblems.Solutions.TbeOp6663
import TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup
import TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone
import TopologyByExample.OpenProblems.Solutions.TbeOp6680
import TopologyByExample.OpenProblems.Solutions.TbeOp6680.Powers
import TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded
import TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included
import TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant
import TopologyByExample.OpenProblems.Solutions.TbeOp6698.Cells
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists
import TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star
import TopologyByExample.OpenProblems.Solutions.UncountableIncidence
import TopologyByExample.OpenProblems.TopologicalGroups
meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Open-problem solution records against their statements (shard 15)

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

-- TBE-OP-0284 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.EncyclopediaAndHandbook.KunenInvariantCccBorelIdealClassification) ∨ (¬ TopologyByExample.OpenProblems.EncyclopediaAndHandbook.KunenInvariantCccBorelIdealClassification) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.EncyclopediaAndHandbook.KunenInvariantCccBorelIdealClassification)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.EncyclopediaAndHandbook.KunenInvariantCccBorelIdealClassification))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0284.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0284.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0284.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0284.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0284.disproved

-- TBE-OP-0898 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.TopologicalGroups.DikranjanHePengMinimalCountablyCompactSquareMinimal) ∨ (¬ TopologyByExample.OpenProblems.TopologicalGroups.DikranjanHePengMinimalCountablyCompactSquareMinimal) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.TopologicalGroups.DikranjanHePengMinimalCountablyCompactSquareMinimal)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.TopologicalGroups.DikranjanHePengMinimalCountablyCompactSquareMinimal))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0898.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0898.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0898.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0898.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0898.proved

-- TBE-OP-10123 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10123 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op10123
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op10123

-- TBE-OP-1014 (proved)
example : TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlH32TwoHomogeneousCompactCellularityGtC := TopologyByExample.OpenProblems.Solutions.HomogeneousCellularity.pearlH32TwoHomogeneousCompactCellularityGtC
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.HomogeneousCellularity.pearlH32TwoHomogeneousCompactCellularityGtC

-- TBE-OP-10489 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10489 := TopologyByExample.OpenProblems.Solutions.PerfectNormalSequences.op10489
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.PerfectNormalSequences.op10489

-- TBE-OP-10559 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10559 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op10559
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op10559

-- TBE-OP-1071 (disproved)
example : ¬ TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin.EveryLindelofClosedInLindelofTvs := TopologyByExample.OpenProblems.Solutions.TbeOp1071.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1071.disproved

-- TBE-OP-10930 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10930 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op10930
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op10930

-- TBE-OP-10955 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10955 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op10955
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op10955

-- TBE-OP-1139 (disproved)
example : ¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.FreeAbelianGroupSorgenfreyLindelofTopologyClosed := TopologyByExample.OpenProblems.Solutions.TbeOp1139.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1139.disproved

-- TBE-OP-1225 (disproved)
example : ¬ TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlF21IndecompCyclicHomogCurveSolenoidDecomp := TopologyByExample.OpenProblems.Solutions.TbeOp0172.disproved1225
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0172.disproved1225

-- TBE-OP-1418 (disproved)
example : ¬ TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.IsbellTopologyRegular := TopologyByExample.OpenProblems.Solutions.TbeOp1418.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1418.disproved

-- TBE-OP-1952 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.ProductTwoCccRFactorizableGroupsRFactorizable) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.ProductTwoCccRFactorizableGroupsRFactorizable) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.ProductTwoCccRFactorizableGroupsRFactorizable)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.ProductTwoCccRFactorizableGroupsRFactorizable))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1952.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1952.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1952.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1952.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1952.disproved

-- TBE-OP-2021 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.HoustonAndNadlerContinua.BellamyContinuousJonesTNonemptyInteriorIndecomposable) ∨ (¬ TopologyByExample.OpenProblems.HoustonAndNadlerContinua.BellamyContinuousJonesTNonemptyInteriorIndecomposable) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.HoustonAndNadlerContinua.BellamyContinuousJonesTNonemptyInteriorIndecomposable)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.HoustonAndNadlerContinua.BellamyContinuousJonesTNonemptyInteriorIndecomposable))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2021.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2021.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp2021.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp2021.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2021.proved

-- TBE-OP-2411 (disproved)
example : ¬ TopologyByExample.OpenProblems.Opit2Ch57To70.LvivCountablyTightGroupIsAdSpace := TopologyByExample.OpenProblems.Solutions.TbeOp2411.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2411.disproved

-- TBE-OP-2421 (disproved)
example : ¬ TopologyByExample.OpenProblems.QagtPartQ2.ArhangelskiiQuotientImageDugundjiCompact := TopologyByExample.OpenProblems.Solutions.TbeOp2421.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2421.disproved

-- TBE-OP-3185 (disproved)
example : ¬ TopologyByExample.OpenProblems.QagtPartQ3.TkachukSimpleSpaceCpIDiscretelySelectiveIffNotPSpace := TopologyByExample.OpenProblems.Solutions.TbeOp3185.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3185.disproved

-- TBE-OP-3503 (disproved)
example : ¬ TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin.CpSpreadHigherCardFinitePowers := TopologyByExample.OpenProblems.Solutions.TbeOp0442.disproved3503
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0442.disproved3503

-- TBE-OP-3570 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.ParatopologicalGroupCompactCountableCharMoscow) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.ParatopologicalGroupCompactCountableCharMoscow) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.ParatopologicalGroupCompactCountableCharMoscow)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.ParatopologicalGroupCompactCountableCharMoscow))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3570.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3570.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp3570.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp3570.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3570.proved

-- TBE-OP-3574 (disproved)
example : ¬ TopologyByExample.OpenProblems.Opit2Ch38To55.DikranjanShakhmatovRealisingAbelianZariskiClosuresLargeFamily := TopologyByExample.OpenProblems.Solutions.AbelianZariski.not_realising_abelian_zariski_closures_large_family
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.AbelianZariski.not_realising_abelian_zariski_closures_large_family

-- TBE-OP-3585 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.RecentProgress3Part1.CountablyCompactGroupRetractOfCountablyCompactTotallyMinimal) ∨ (¬ TopologyByExample.OpenProblems.RecentProgress3Part1.CountablyCompactGroupRetractOfCountablyCompactTotallyMinimal) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.RecentProgress3Part1.CountablyCompactGroupRetractOfCountablyCompactTotallyMinimal)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.RecentProgress3Part1.CountablyCompactGroupRetractOfCountablyCompactTotallyMinimal))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3585.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3585.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp3585.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp3585.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3585.disproved

-- TBE-OP-3880 (proved)
example : TopologyByExample.OpenProblems.PearlTopologyProceedings2.ArhangelskiiS44MetacompactNonparacompactEgSpace := TopologyByExample.OpenProblems.Solutions.TbeOp3880.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3880.proved

-- TBE-OP-3948 (proved)
example : TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlL05CompactQuasigroupJointMulSeparateDiv := TopologyByExample.OpenProblems.Solutions.TbeOp3948.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3948.proved

-- TBE-OP-4188 (disproved)
example : ¬ TopologyByExample.OpenProblems.RecentProgress2.ArhangelskiiProductCountablyTightGroupsCountableOTightness := TopologyByExample.OpenProblems.Solutions.TbeOp0473.not_product_countably_tight_groups
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0473.not_product_countably_tight_groups

-- TBE-OP-4780 (disproved)
example : ¬ TopologyByExample.OpenProblems.QagtPartQ3.GeorgiouAlexandroffT0LargeIndExactKernelCard := TopologyByExample.OpenProblems.Solutions.TbeOp4780.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4780.disproved

-- TBE-OP-4857 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.SharpnessRegularFiniteCbRankZdDropNormal := TopologyByExample.OpenProblems.Solutions.TbeOp4857.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4857.disproved

-- TBE-OP-4902 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.FrontierMined.NonHausdorffFrontierFirstCountableScottNotCoreCompact) ∨ (¬ TopologyByExample.OpenProblems.FrontierMined.NonHausdorffFrontierFirstCountableScottNotCoreCompact) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.NonHausdorffFrontierFirstCountableScottNotCoreCompact)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.NonHausdorffFrontierFirstCountableScottNotCoreCompact))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4902.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4902.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp4902.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp4902.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4902.proved

-- TBE-OP-5025 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x012AbelianHomeomorphismGroupAndNotTorsionHomeoH331AF2 := TopologyByExample.OpenProblems.Solutions.TbeOp5025.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5025.proved

-- TBE-OP-5079 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA4x066NotAbelianHomeomorphismGroupAndCompactOpenHH857A1E := TopologyByExample.OpenProblems.Solutions.TbeOp5079.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5079.proved

-- TBE-OP-5253 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA7x125NotRegularAndNormalAndConnectedAndNotPathConnecH1897A8 := TopologyByExample.OpenProblems.Solutions.TbeOp5253.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5253.proved

-- TBE-OP-5262 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA7x140T1AndCompletelyNormalAndConnectedAndNotLocallyCHE8BB93 := TopologyByExample.OpenProblems.Solutions.TbeOp5262.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5262.proved

-- TBE-OP-5326 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA10x212NotRegularAndNormalAndNotCompletelyNormalAndNoHB74309 := TopologyByExample.OpenProblems.Solutions.TbeOp5326.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5326.proved

-- TBE-OP-5354 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA9x244T0AndNotT1AndConnectedAndNotPathConnectedAndNotH3983AE := TopologyByExample.OpenProblems.Solutions.TbeOp5354.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5354.proved

-- TBE-OP-5490 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA4x139LocallyConnectedAndNotHomogeneousAndCountableDenseH6C4CC2 := TopologyByExample.OpenProblems.Solutions.TbeOp5490.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5490.proved

-- TBE-OP-5521 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchAppertSpaceHasFiniteHomeomorphismGroup := TopologyByExample.OpenProblems.Solutions.TbeOp5521.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5521.disproved

-- TBE-OP-5576 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchConvergingSequenceNonHausdorffHasSober := TopologyByExample.OpenProblems.Solutions.TbeOp5576.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5576.proved

-- TBE-OP-5673 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchNestedAnglesHasRigid := TopologyByExample.OpenProblems.Solutions.TbeOp5673.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5673.disproved

-- TBE-OP-6181 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00000110011100101101000 := TopologyByExample.OpenProblems.Solutions.TbeOp2656.nonseparableProfile
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2656.nonseparableProfile

-- TBE-OP-6228 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00011110011100001001000 := TopologyByExample.OpenProblems.Solutions.UncountableIncidence.op6228
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.UncountableIncidence.op6228

-- TBE-OP-6297 (disproved)
example : ¬ TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00001011101110001100100 := TopologyByExample.OpenProblems.Solutions.SeparableProfiles.op6297
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SeparableProfiles.op6297

-- TBE-OP-6684 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6684 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op6684
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op6684

-- TBE-OP-6778 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6778 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included.op6778
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included.op6778

-- TBE-OP-6832 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6832 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6832
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6832

-- TBE-OP-6894 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6894 := TopologyByExample.OpenProblems.Solutions.OrderedRigidity.op6894
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.OrderedRigidity.op6894

-- TBE-OP-6916 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6916 := TopologyByExample.OpenProblems.Solutions.TbeOp6663.op6916
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6663.op6916

-- TBE-OP-6941 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6941 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6941
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6941

-- TBE-OP-6942 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6942 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op6942
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op6942

-- TBE-OP-7209 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7209 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7209
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7209

-- TBE-OP-7274 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7274 := TopologyByExample.OpenProblems.Solutions.TbeOp6698.Cells.op7274
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6698.Cells.op7274

-- TBE-OP-7302 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7302 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op7302
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op7302

-- TBE-OP-7357 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7357 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7357
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7357

-- TBE-OP-7521 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7521 := TopologyByExample.OpenProblems.Solutions.TbeOp6680.op7521
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6680.op7521

-- TBE-OP-7568 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7568 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included.op7568
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included.op7568

-- TBE-OP-7579 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7579 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7579
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7579

-- TBE-OP-7620 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7620 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7620
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7620

-- TBE-OP-7718 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7718 := TopologyByExample.OpenProblems.Solutions.CantorSpikeSweep.op7718
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.CantorSpikeSweep.op7718

-- TBE-OP-7782 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7782 := TopologyByExample.OpenProblems.Solutions.SigmaGroup.op7782
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SigmaGroup.op7782

-- TBE-OP-7915 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7915 := TopologyByExample.OpenProblems.Solutions.SigmaGroup.op7915
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SigmaGroup.op7915

-- TBE-OP-7933 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7933 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7933
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7933

-- TBE-OP-7951 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7951 := TopologyByExample.OpenProblems.Solutions.SigmaGroup.op7951
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SigmaGroup.op7951

-- TBE-OP-8082 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8082 := TopologyByExample.OpenProblems.Solutions.TbeOp6680.op8082
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6680.op8082

-- TBE-OP-8165 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8165 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8165
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8165

-- TBE-OP-8181 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8181 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8181
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8181

-- TBE-OP-8192 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8192 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op8192
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op8192

-- TBE-OP-8358 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8358 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval.op8358
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval.op8358

-- TBE-OP-8661 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8661 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8661
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8661

-- TBE-OP-8855 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8855 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op8855
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op8855

-- TBE-OP-9048 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9048 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessUltrafilterGroup.op9048
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessUltrafilterGroup.op9048

-- TBE-OP-9253 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9253 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op9253
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op9253

-- TBE-OP-9415 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9415 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9415
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9415

-- TBE-OP-9455 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9455 := TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.op9455
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.op9455

-- TBE-OP-9577 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9577 := TopologyByExample.OpenProblems.Solutions.ForkPowerExamples.op9577
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ForkPowerExamples.op9577

-- TBE-OP-9589 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9589 := TopologyByExample.OpenProblems.Solutions.TbeOp6680.op9589
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6680.op9589

-- TBE-OP-9606 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9606 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op9606
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op9606
