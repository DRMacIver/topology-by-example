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
import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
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
import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
import TopologyByExample.OpenProblems.Opit1SetTheoretic
import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.RecentProgress3Part2
import TopologyByExample.OpenProblems.SetTheoreticFlagship
import TopologyByExample.OpenProblems.Solutions.AlexManifolds
import TopologyByExample.OpenProblems.Solutions.CorsonCcc
import TopologyByExample.OpenProblems.Solutions.DiscreteGeneratingSubgroups
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessLongLine
import TopologyByExample.OpenProblems.Solutions.FewerThanContinuumCountablyMetacompact
import TopologyByExample.OpenProblems.Solutions.FewerThanContinuumDisconnected
import TopologyByExample.OpenProblems.Solutions.HomogeneousCellularity
import TopologyByExample.OpenProblems.Solutions.IndependentSpaceCells
import TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.Cases
import TopologyByExample.OpenProblems.Solutions.MarkovContinuum
import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Independence
import TopologyByExample.OpenProblems.Solutions.PolLight
import TopologyByExample.OpenProblems.Solutions.RigidDispersion
import TopologyByExample.OpenProblems.Solutions.StationaryProduct
import TopologyByExample.OpenProblems.Solutions.TbeOp0018
import TopologyByExample.OpenProblems.Solutions.TbeOp0223.Consequences
import TopologyByExample.OpenProblems.Solutions.TbeOp0306
import TopologyByExample.OpenProblems.Solutions.TbeOp0473
import TopologyByExample.OpenProblems.Solutions.TbeOp0640
import TopologyByExample.OpenProblems.Solutions.TbeOp0654
import TopologyByExample.OpenProblems.Solutions.TbeOp0673
import TopologyByExample.OpenProblems.Solutions.TbeOp0780
import TopologyByExample.OpenProblems.Solutions.TbeOp1264
import TopologyByExample.OpenProblems.Solutions.TbeOp1596
import TopologyByExample.OpenProblems.Solutions.TbeOp2254
import TopologyByExample.OpenProblems.Solutions.TbeOp2616
import TopologyByExample.OpenProblems.Solutions.TbeOp2878
import TopologyByExample.OpenProblems.Solutions.TbeOp3848
import TopologyByExample.OpenProblems.Solutions.TbeOp3938
import TopologyByExample.OpenProblems.Solutions.TbeOp4160
import TopologyByExample.OpenProblems.Solutions.TbeOp4915
import TopologyByExample.OpenProblems.Solutions.TbeOp5032
import TopologyByExample.OpenProblems.Solutions.TbeOp5047
import TopologyByExample.OpenProblems.Solutions.TbeOp5109
import TopologyByExample.OpenProblems.Solutions.TbeOp5174
import TopologyByExample.OpenProblems.Solutions.TbeOp5241
import TopologyByExample.OpenProblems.Solutions.TbeOp5269.Solution
import TopologyByExample.OpenProblems.Solutions.TbeOp5305
import TopologyByExample.OpenProblems.Solutions.TbeOp5314
import TopologyByExample.OpenProblems.Solutions.TbeOp5429
import TopologyByExample.OpenProblems.Solutions.TbeOp5455
import TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree
import TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex
import TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone
import TopologyByExample.OpenProblems.Solutions.TbeOp6674.Punctures
import TopologyByExample.OpenProblems.Solutions.TbeOp6680
import TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant
import TopologyByExample.OpenProblems.Solutions.TbeOp6698.Cells
import TopologyByExample.OpenProblems.Solutions.TbeOp6698.Component
import TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star
import TopologyByExample.OpenProblems.Solutions.TotallySeparatedProfiles
import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.OpenProblems.TopologicalGroups
meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Open-problem solution records against their statements (shard 19)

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

-- TBE-OP-0018 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions.TodorcevicConjectureMSquareCountableSpread) ∨ (¬ TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions.TodorcevicConjectureMSquareCountableSpread) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions.TodorcevicConjectureMSquareCountableSpread)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions.TodorcevicConjectureMSquareCountableSpread))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0018.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0018.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0018.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0018.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0018.disproved

-- TBE-OP-0021 (disproved)
example : ¬ TopologyByExample.OpenProblems.SetTheoreticFlagship.VanDouwenHomogeneousCellularity := TopologyByExample.OpenProblems.Solutions.HomogeneousCellularity.not_vanDouwenHomogeneousCellularity
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.HomogeneousCellularity.not_vanDouwenHomogeneousCellularity

-- TBE-OP-0306 (proved)
example : TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpEmbedsInAnalyticImpliesSigmaCompact := TopologyByExample.OpenProblems.AnalyticHost.sigmaCompact_of_analytic_host
assert_standard_axioms TopologyByExample.OpenProblems.AnalyticHost.sigmaCompact_of_analytic_host

-- TBE-OP-0640 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.TkachukCpOpenProblems.LindelofCpKAnalyticImpliesSigmaCompact) ∨ (¬ TopologyByExample.OpenProblems.TkachukCpOpenProblems.LindelofCpKAnalyticImpliesSigmaCompact) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.TkachukCpOpenProblems.LindelofCpKAnalyticImpliesSigmaCompact)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.TkachukCpOpenProblems.LindelofCpKAnalyticImpliesSigmaCompact))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0640.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0640.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0640.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0640.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0640.disproved

-- TBE-OP-0654 (disproved)
example : ¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At425CountablyCompactGroupDenseCountablyTightSubspace := TopologyByExample.OpenProblems.Solutions.TbeOp0654.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0654.disproved

-- TBE-OP-0673 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit2Ch38To55.MegrelishviliCZeroReflexivelyRepresentable) ∨ (¬ TopologyByExample.OpenProblems.Opit2Ch38To55.MegrelishviliCZeroReflexivelyRepresentable) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit2Ch38To55.MegrelishviliCZeroReflexivelyRepresentable)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit2Ch38To55.MegrelishviliCZeroReflexivelyRepresentable))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0673.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0673.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0673.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0673.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0673.disproved

-- TBE-OP-0780 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.ComfortCompactHomogeneousCountablyTightIsPSequential) ∨ (¬ TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.ComfortCompactHomogeneousCountablyTightIsPSequential) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.ComfortCompactHomogeneousCountablyTightIsPSequential)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.ComfortCompactHomogeneousCountablyTightIsPSequential))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0780.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0780.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0780.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0780.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0780.proved

-- TBE-OP-10064 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10064 := TopologyByExample.OpenProblems.Solutions.TbeOp6698.Component.op10064
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6698.Component.op10064

-- TBE-OP-10282 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10282 := TopologyByExample.OpenProblems.Solutions.TbeOp6698.Component.op10282
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6698.Component.op10282

-- TBE-OP-10879 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10879 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op10879
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op10879

-- TBE-OP-10986 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10986 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessLongLine.op10986
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessLongLine.op10986

-- TBE-OP-11043 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11043 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessLongLine.op11043
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessLongLine.op11043

-- TBE-OP-1264 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit1SetTheoretic.WatsonDowkerCardLtAlephOmega) ∨ (¬ TopologyByExample.OpenProblems.Opit1SetTheoretic.WatsonDowkerCardLtAlephOmega) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit1SetTheoretic.WatsonDowkerCardLtAlephOmega)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit1SetTheoretic.WatsonDowkerCardLtAlephOmega))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1264.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1264.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1264.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1264.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1264.proved

-- TBE-OP-1596 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.HoustonAndNadlerContinua.BellamyContinuousJonesTContinuousDecompositionLocallyConnected) ∨ (¬ TopologyByExample.OpenProblems.HoustonAndNadlerContinua.BellamyContinuousJonesTContinuousDecompositionLocallyConnected) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.HoustonAndNadlerContinua.BellamyContinuousJonesTContinuousDecompositionLocallyConnected)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.HoustonAndNadlerContinua.BellamyContinuousJonesTContinuousDecompositionLocallyConnected))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1596.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1596.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1596.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1596.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1596.proved

-- TBE-OP-2254 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.QagtPartQ3.ZhaoProductOfCSigmaDeterminedDcpos) ∨ (¬ TopologyByExample.OpenProblems.QagtPartQ3.ZhaoProductOfCSigmaDeterminedDcpos) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.QagtPartQ3.ZhaoProductOfCSigmaDeterminedDcpos)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.QagtPartQ3.ZhaoProductOfCSigmaDeterminedDcpos))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2254.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2254.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp2254.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp2254.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2254.disproved

-- TBE-OP-2336 (disproved)
example : ¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At336GroupGeneratedByTwoMetrizableSubgroupsCompactMetrizable := TopologyByExample.OpenProblems.Solutions.DiscreteGeneratingSubgroups.compact_disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.DiscreteGeneratingSubgroups.compact_disproved

-- TBE-OP-2616 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.RecentProgress3Part2.ArticoCountablyCompactHausdorffWeakSelectionWeaklyOrderable) ∨ (¬ TopologyByExample.OpenProblems.RecentProgress3Part2.ArticoCountablyCompactHausdorffWeakSelectionWeaklyOrderable) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.RecentProgress3Part2.ArticoCountablyCompactHausdorffWeakSelectionWeaklyOrderable)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.RecentProgress3Part2.ArticoCountablyCompactHausdorffWeakSelectionWeaklyOrderable))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2616.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2616.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp2616.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp2616.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2616.proved

-- TBE-OP-2799 (disproved)
example : ¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.CountablyTightGroupSquareCountableOTightness := TopologyByExample.OpenProblems.Solutions.TbeOp0473.not_countably_tight_group_square
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0473.not_countably_tight_group_square

-- TBE-OP-2878 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.TopologicalGroups.ProtasovNoInvolutionCountableGroupResolvable) ∨ (¬ TopologyByExample.OpenProblems.TopologicalGroups.ProtasovNoInvolutionCountableGroupResolvable) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.TopologicalGroups.ProtasovNoInvolutionCountableGroupResolvable)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.TopologicalGroups.ProtasovNoInvolutionCountableGroupResolvable))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2878.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2878.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp2878.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp2878.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2878.proved

-- TBE-OP-3111 (proved)
example : TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.OmegaOnePlusOneEmbedsInMetacompactCp := TopologyByExample.OpenProblems.Solutions.TbeOp0223.proved3111
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0223.proved3111

-- TBE-OP-3268 (proved)
example : TopologyByExample.OpenProblems.Opit2Ch38To55.DikranjanShakhmatovMinCardZariskiNeqMarkovIsC := TopologyByExample.OpenProblems.Solutions.MarkovContinuum.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.MarkovContinuum.proved

-- TBE-OP-3323 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.PolZeroDimFiberMapNontrivialZeroDimRealFunction) ∨ (¬ TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.PolZeroDimFiberMapNontrivialZeroDimRealFunction) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.PolZeroDimFiberMapNontrivialZeroDimRealFunction)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.PolZeroDimFiberMapNontrivialZeroDimRealFunction))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.PolLight.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.PolLight.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.PolLight.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.PolLight.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.PolLight.proved

-- TBE-OP-3848 (disproved)
example : ¬ TopologyByExample.OpenProblems.QagtPartQ1.PorterMonotonicallyDuallyCountableGOCharGeAlephTwo := TopologyByExample.OpenProblems.Solutions.TbeOp3848.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3848.disproved

-- TBE-OP-3938 (proved)
example : TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.UncountableSpaceFreeAbelianImageOfSorgenfrey := TopologyByExample.OpenProblems.Solutions.TbeOp3938.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3938.proved

-- TBE-OP-4160 (disproved)
example : ¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At164OpenHomImageGDeltaPreservingGroup := TopologyByExample.OpenProblems.Solutions.TbeOp4160.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4160.disproved

-- TBE-OP-4498 (disproved)
example : ¬ TopologyByExample.OpenProblems.QagtPartQ1.TodorovValovAlexandroffCManifoldNotMazurkiewicz := TopologyByExample.OpenProblems.Solutions.AlexManifolds.not_4498
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.AlexManifolds.not_4498

-- TBE-OP-4867 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.OtherPropsFrontier13T6AndNotSigmaCompactAndSeqCompact)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.OtherPropsFrontier13T6AndNotSigmaCompactAndSeqCompact))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.PerfectNormal.independent4867⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.PerfectNormal.independent4867⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.PerfectNormal.independent4867
example : True := (fun _ ↦ trivial) @TopologyByExample.OpenProblems.Solutions.PerfectNormal.models4864

-- TBE-OP-4915 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.SharpnessCompactScatteredSeqCompactNoT2 := TopologyByExample.OpenProblems.Solutions.TbeOp4915.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4915.proved

-- TBE-OP-4961 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.FrontierMined.TransferProductTychonoffCountablyMetacompact) ∨ (¬ TopologyByExample.OpenProblems.FrontierMined.TransferProductTychonoffCountablyMetacompact) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.TransferProductTychonoffCountablyMetacompact)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.TransferProductTychonoffCountablyMetacompact))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.StationaryProduct.tychonoff
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.StationaryProduct.tychonoff)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.StationaryProduct.tychonoff⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.StationaryProduct.tychonoff⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.StationaryProduct.tychonoff

-- TBE-OP-5032 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x019FiniteHomeomorphismGroupAndT1AndNotMetrizable := TopologyByExample.OpenProblems.Solutions.TbeOp5032.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5032.proved

-- TBE-OP-5047 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x034NotFinitelyManyOrbitsAndNotHomeomorphismFixHE148E5 := TopologyByExample.OpenProblems.Solutions.TbeOp5047.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5047.proved

-- TBE-OP-5109 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x096NotFiniteHomeomorphismGroupAndCountableHomeH6EBDB2 := TopologyByExample.OpenProblems.Solutions.TbeOp5109.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5109.proved

-- TBE-OP-5174 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x031UrysohnAndNotRegularAndLocallyConnectedAndSigmaCompact := TopologyByExample.OpenProblems.Solutions.TbeOp5174.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5174.proved

-- TBE-OP-5241 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA8x113CompletelyNormalAndConnectedAndLocallyConnectedH004B13 := TopologyByExample.OpenProblems.Solutions.TbeOp5241.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5241.proved

-- TBE-OP-5269 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA6x147RegularAndNormalAndConnectedAndSeparableAndNotLH006B3C := TopologyByExample.OpenProblems.Solutions.TbeOp5269.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5269.proved

-- TBE-OP-5305 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA6x187PerfectlyNormalAndConnectedAndNotPathConnectedAH52540F := TopologyByExample.OpenProblems.Solutions.TbeOp5305.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5305.proved

-- TBE-OP-5314 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA8x200T0AndNormalAndNotConnectedAndNotLocallyConnecteHDC6D97 := TopologyByExample.OpenProblems.Solutions.TbeOp5314.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5314.proved

-- TBE-OP-5429 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x077RigidAndNotFiniteDimensionalAndWeaklyInfiniteDimensional := TopologyByExample.OpenProblems.Solutions.TbeOp5429.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5429.proved

-- TBE-OP-5455 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x104NotConnectedAndHomogeneousAndNotCountableDenseHomogeneous := TopologyByExample.OpenProblems.Solutions.TbeOp5455.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5455.proved

-- TBE-OP-5549 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.PartialMatchCantorCubeOmegaOneHasContainsBetaNat)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchCantorCubeOmegaOneHasContainsBetaNat))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.IndependentSpaceCells.op5549⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.IndependentSpaceCells.op5549⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IndependentSpaceCells.op5549
example : True := (fun _ ↦ trivial) @TopologyByExample.Forcing.chIndependentOfZFC

-- TBE-OP-6317 (disproved)
example : ¬ TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00001111101100011100100 := TopologyByExample.OpenProblems.Solutions.TotallySeparatedProfiles.op6317
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TotallySeparatedProfiles.op6317

-- TBE-OP-6863 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6863 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op6863
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op6863

-- TBE-OP-6872 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6872 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6872
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6872

-- TBE-OP-6946 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6946 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6946
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6946

-- TBE-OP-7109 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7109 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7109
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7109

-- TBE-OP-7147 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7147 := TopologyByExample.OpenProblems.Solutions.TbeOp6698.Cells.op7147
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6698.Cells.op7147

-- TBE-OP-7195 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7195 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op7195
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op7195

-- TBE-OP-7198 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7198)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7198))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.CorsonCcc.independent7198⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.CorsonCcc.independent7198⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.CorsonCcc.independent7198
example : True := (fun _ ↦ trivial) @TopologyByExample.Forcing.existsCccComplexIndependentOfZFC

-- TBE-OP-7376 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7376 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op7376
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op7376

-- TBE-OP-8178 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8178 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases.op8178
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases.op8178

-- TBE-OP-8234 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8234 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8234
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8234

-- TBE-OP-8241 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8241 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8241
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8241

-- TBE-OP-8341 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8341 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval.op8341
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval.op8341

-- TBE-OP-8418 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8418 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8418
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8418

-- TBE-OP-8473 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8473 := TopologyByExample.OpenProblems.Solutions.FewerThanContinuumDisconnected.disproved8473
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.FewerThanContinuumDisconnected.disproved8473

-- TBE-OP-8480 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8480)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8480))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.FewerThanContinuumCountablyMetacompact.independent8480⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.FewerThanContinuumCountablyMetacompact.independent8480⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.FewerThanContinuumCountablyMetacompact.independent8480
example : True := (fun _ ↦ trivial) @TopologyByExample.Forcing.chIndependentOfZFC

-- TBE-OP-8606 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8606 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op8606
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op8606

-- TBE-OP-8954 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8954 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases.op8954
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases.op8954

-- TBE-OP-9071 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9071 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op9071
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op9071

-- TBE-OP-9104 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9104 := TopologyByExample.OpenProblems.Solutions.TbeOp6674.Punctures.op9104
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6674.Punctures.op9104

-- TBE-OP-9141 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9141 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op9141
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op9141

-- TBE-OP-9180 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9180 := TopologyByExample.OpenProblems.Solutions.TbeOp6680.op9180
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6680.op9180

-- TBE-OP-9348 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9348 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op9348
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op9348

-- TBE-OP-9448 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9448 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op9448
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op9448

-- TBE-OP-9595 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9595 := TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.op9595
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.op9595

-- TBE-OP-9995 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9995 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op9995
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op9995
