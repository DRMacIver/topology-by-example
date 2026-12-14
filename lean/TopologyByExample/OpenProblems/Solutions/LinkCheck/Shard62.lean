/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Axioms.Independence.CH
import TopologyByExample.Axioms.Independence.PFA
import TopologyByExample.Forcing.Bridge.Basic
import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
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
import TopologyByExample.OpenProblems.FrontierMined.NamedABC
import TopologyByExample.OpenProblems.FrontierMined.NamedTUVWXYZ
import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.OpenProblems.Opit1SetTheoretic
import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.OpenProblems.SetTheoreticFlagship
import TopologyByExample.OpenProblems.Solutions.AlexManifolds
import TopologyByExample.OpenProblems.Solutions.CantorSpikeSweep
import TopologyByExample.OpenProblems.Solutions.IndependentSpaceCells
import TopologyByExample.OpenProblems.Solutions.OrbitReuse
import TopologyByExample.OpenProblems.Solutions.RealLayeredSpace
import TopologyByExample.OpenProblems.Solutions.RigidDispersion
import TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact
import TopologyByExample.OpenProblems.Solutions.SorgenfreyQuotient
import TopologyByExample.OpenProblems.Solutions.TbeOp0023
import TopologyByExample.OpenProblems.Solutions.TbeOp0306
import TopologyByExample.OpenProblems.Solutions.TbeOp0311
import TopologyByExample.OpenProblems.Solutions.TbeOp0555
import TopologyByExample.OpenProblems.Solutions.TbeOp0607
import TopologyByExample.OpenProblems.Solutions.TbeOp0941
import TopologyByExample.OpenProblems.Solutions.TbeOp0980
import TopologyByExample.OpenProblems.Solutions.TbeOp1150
import TopologyByExample.OpenProblems.Solutions.TbeOp1237
import TopologyByExample.OpenProblems.Solutions.TbeOp1440
import TopologyByExample.OpenProblems.Solutions.TbeOp1522
import TopologyByExample.OpenProblems.Solutions.TbeOp1785
import TopologyByExample.OpenProblems.Solutions.TbeOp1835
import TopologyByExample.OpenProblems.Solutions.TbeOp2340
import TopologyByExample.OpenProblems.Solutions.TbeOp2719
import TopologyByExample.OpenProblems.Solutions.TbeOp3104
import TopologyByExample.OpenProblems.Solutions.TbeOp3677
import TopologyByExample.OpenProblems.Solutions.TbeOp4990
import TopologyByExample.OpenProblems.Solutions.TbeOp5293
import TopologyByExample.OpenProblems.Solutions.TbeOp5471
import TopologyByExample.OpenProblems.Solutions.TbeOp5495
import TopologyByExample.OpenProblems.Solutions.TbeOp5540
import TopologyByExample.OpenProblems.Solutions.TbeOp5764
import TopologyByExample.OpenProblems.Solutions.TbeOp5792
import TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete
import TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric
import TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup
import TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone
import TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant
import TopologyByExample.OpenProblems.Solutions.TbeOp6698.Component
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaBouquetFacts
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.LargeFacts
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.SolomonFacts
import TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi
import TopologyByExample.OpenProblems.Solutions.UncountableIncidence
import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.OpenProblems.TkachukCpOpenProblems
meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Open-problem solution records against their statements (shard 62)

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

-- TBE-OP-0023 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.EncyclopediaAndHandbook.TopologicalVaughtConjectureSInfinity) ∨ (¬ TopologyByExample.OpenProblems.EncyclopediaAndHandbook.TopologicalVaughtConjectureSInfinity) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.EncyclopediaAndHandbook.TopologicalVaughtConjectureSInfinity)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.EncyclopediaAndHandbook.TopologicalVaughtConjectureSInfinity))) := by
  first
  | exact Or.inl TopologyByExample.TierS.Op0023.not_vaught
  | exact Or.inr (Or.inl TopologyByExample.TierS.Op0023.not_vaught)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.TierS.Op0023.not_vaught⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.TierS.Op0023.not_vaught⟩)))
assert_standard_axioms TopologyByExample.TierS.Op0023.not_vaught

-- TBE-OP-0158 (disproved)
example : ¬ TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpIrrationalsEmbedsInAnalytic := TopologyByExample.OpenProblems.AnalyticHost.no_cp_irrationals_host
assert_standard_axioms TopologyByExample.OpenProblems.AnalyticHost.no_cp_irrationals_host

-- TBE-OP-0555 (literature_resolution, consistent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.ConsistentWithZFC TopologyByExample.OpenProblems.SetTheoreticFlagship.SimonExtremallyDisconnectedGroupAlephOne)) ∨ (Nonempty (TopologyByExample.Forcing.ConsistentRelativeToSupercompact TopologyByExample.OpenProblems.SetTheoreticFlagship.SimonExtremallyDisconnectedGroupAlephOne)) ∨ (∃ H : Prop, (H → TopologyByExample.OpenProblems.SetTheoreticFlagship.SimonExtremallyDisconnectedGroupAlephOne) ∧ (Nonempty (TopologyByExample.Forcing.ConsistentWithZFC H) ∨ Nonempty (TopologyByExample.Forcing.ConsistentRelativeToSupercompact H))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0555.consistent⟩
  | exact Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0555.consistent⟩)
  | exact Or.inr (Or.inr (⟨_, TopologyByExample.OpenProblems.Solutions.TbeOp0555.consistent, Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0555.sentence_model⟩⟩))
  | exact Or.inr (Or.inr (⟨_, TopologyByExample.OpenProblems.Solutions.TbeOp0555.consistent, Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0555.sentence_model.toConsistentWithZFC⟩⟩))
  | exact Or.inr (Or.inr (⟨_, TopologyByExample.OpenProblems.Solutions.TbeOp0555.consistent, Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0555.sentence_model.consistentNot⟩⟩))
  | exact Or.inr (Or.inr (⟨_, TopologyByExample.OpenProblems.Solutions.TbeOp0555.consistent, Or.inr ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0555.sentence_model⟩⟩))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0555.consistent
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0555.sentence_model

-- TBE-OP-0607 (disproved)
example : ¬ TopologyByExample.OpenProblems.QagtPartQ3.ChatyrkoKarassevOnlySevenCdhHattoriSpaces := TopologyByExample.OpenProblems.Solutions.TbeOp0607.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0607.disproved

-- TBE-OP-0941 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.CofUltrafilterNumberCountableConsistent) ∨ (¬ TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.CofUltrafilterNumberCountableConsistent) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.CofUltrafilterNumberCountableConsistent)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.CofUltrafilterNumberCountableConsistent))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0941.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0941.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0941.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0941.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0941.disproved

-- TBE-OP-0980 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.BetaNatAndUltrafilters.AxiomOmegaImpliesNontrivialAutohomeoBetaNatRemainder) ∨ (¬ TopologyByExample.OpenProblems.BetaNatAndUltrafilters.AxiomOmegaImpliesNontrivialAutohomeoBetaNatRemainder) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.BetaNatAndUltrafilters.AxiomOmegaImpliesNontrivialAutohomeoBetaNatRemainder)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.BetaNatAndUltrafilters.AxiomOmegaImpliesNontrivialAutohomeoBetaNatRemainder))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0980.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0980.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0980.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0980.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0980.proved

-- TBE-OP-10552 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10552 := TopologyByExample.OpenProblems.Solutions.TbeOp6698.Component.op10552
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6698.Component.op10552

-- TBE-OP-10809 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10809 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op10809
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op10809

-- TBE-OP-1150 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit2Ch38To55.MegrelishviliReflexivelyRepresentableClosedUnderQuotients) ∨ (¬ TopologyByExample.OpenProblems.Opit2Ch38To55.MegrelishviliReflexivelyRepresentableClosedUnderQuotients) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit2Ch38To55.MegrelishviliReflexivelyRepresentableClosedUnderQuotients)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit2Ch38To55.MegrelishviliReflexivelyRepresentableClosedUnderQuotients))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1150.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1150.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1150.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1150.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1150.disproved

-- TBE-OP-1237 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis151BellamyTContinuousImpliesTAdditive) ∨ (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis151BellamyTContinuousImpliesTAdditive) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis151BellamyTContinuousImpliesTAdditive)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis151BellamyTContinuousImpliesTAdditive))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1237.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1237.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1237.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1237.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1237.proved

-- TBE-OP-1440 (proved)
example : TopologyByExample.OpenProblems.QagtPartQ3.TkachukNonScatteredCompactCpIDiscretelyGSelective := TopologyByExample.OpenProblems.Solutions.TbeOp1440.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1440.proved

-- TBE-OP-1492 (disproved)
example : ¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At332OpenHomImageMetrizableParaMetrizable := TopologyByExample.OpenProblems.Solutions.SorgenfreyQuotient.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SorgenfreyQuotient.disproved

-- TBE-OP-1522 (proved)
example : TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.NormalRFactorizableCountableExtentNonLindelofZFC := TopologyByExample.OpenProblems.Solutions.TbeOp1522.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1522.proved

-- TBE-OP-1565 (proved)
example : TopologyByExample.OpenProblems.RecentProgress2.ArhangelskiiCompactGroupDenseFrechetSubspace := TopologyByExample.OpenProblems.Solutions.TbeOp0311.denseFrechet
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0311.denseFrechet

-- TBE-OP-1785 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.PearlTopologyProceedings2.ArhangelskiiS13ProductCompactRadialIsPseudoradial) ∨ (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings2.ArhangelskiiS13ProductCompactRadialIsPseudoradial) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.PearlTopologyProceedings2.ArhangelskiiS13ProductCompactRadialIsPseudoradial)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings2.ArhangelskiiS13ProductCompactRadialIsPseudoradial))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1785.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1785.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1785.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1785.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1785.proved

-- TBE-OP-1835 (proved)
example : TopologyByExample.OpenProblems.QagtPartQ2.CaoZsilinszkyAllWijsmanBaireImpliesBaire := TopologyByExample.OpenProblems.Solutions.TbeOp1835.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1835.proved

-- TBE-OP-2340 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At374ParaHomeoUncountableIntPowerIsGroup) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At374ParaHomeoUncountableIntPowerIsGroup) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At374ParaHomeoUncountableIntPowerIsGroup)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At374ParaHomeoUncountableIntPowerIsGroup))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2340.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2340.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp2340.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp2340.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2340.proved

-- TBE-OP-2719 (proved)
example : TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CpOmegaOnePlusOneDenseMetacompactSubspace := TopologyByExample.OpenProblems.Solutions.TbeOp2719.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2719.proved

-- TBE-OP-2938 (disproved)
example : ¬ TopologyByExample.OpenProblems.QagtPartQ1.TodorovValovHomogeneousMetricContinuumIsAlexandroffWidManifold := TopologyByExample.OpenProblems.Solutions.AlexManifolds.not_2938
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.AlexManifolds.not_2938

-- TBE-OP-3104 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoCoSoberReflectiveInTop0) ∨ (¬ TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoCoSoberReflectiveInTop0) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoCoSoberReflectiveInTop0)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoCoSoberReflectiveInTop0))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3104.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3104.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp3104.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp3104.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3104.disproved

-- TBE-OP-3677 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit1SetTheoretic.ReedLocallyCompactSeparableMooreDenseInPseudocompactMoore) ∨ (¬ TopologyByExample.OpenProblems.Opit1SetTheoretic.ReedLocallyCompactSeparableMooreDenseInPseudocompactMoore) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit1SetTheoretic.ReedLocallyCompactSeparableMooreDenseInPseudocompactMoore)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit1SetTheoretic.ReedLocallyCompactSeparableMooreDenseInPseudocompactMoore))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3677.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3677.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp3677.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp3677.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3677.proved

-- TBE-OP-4907 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeoGroupsFrontierUncountableUniquelyHomogeneous := TopologyByExample.OpenProblems.Solutions.RealLayeredSpace.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RealLayeredSpace.proved

-- TBE-OP-4990 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.CompactConnectedCwComplexesRowMUA3x029NotFiniteFundamentalGroupAndNotAsphHB56800 := TopologyByExample.OpenProblems.Solutions.TbeOp4990.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4990.proved

-- TBE-OP-5093 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA4x080FinitelyManyOrbitsAndNotOpenOrbitsAndNotHomH33B117 := TopologyByExample.OpenProblems.Solutions.OrbitReuse.op5093
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.OrbitReuse.op5093

-- TBE-OP-5293 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA5x171CompletelyRegularAndLocallyPathConnectedAndSepaH3BC22A := TopologyByExample.OpenProblems.Solutions.TbeOp5293.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5293.proved

-- TBE-OP-5471 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA2x120HasDispersionPointAndNotFiniteDimensional := TopologyByExample.OpenProblems.Solutions.TbeOp5471.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5471.proved

-- TBE-OP-5495 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA4x144NotTotallySeparatedAndPunctiformAndHasCountableDisHE69F99 := TopologyByExample.OpenProblems.Solutions.TbeOp5495.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5495.proved

-- TBE-OP-5540 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchBingHBernsteinSpaceHasWeaklyLocallyCompact := TopologyByExample.OpenProblems.Solutions.TbeOp5540.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5540.disproved

-- TBE-OP-5764 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchTadpoleHasHasCountableDispersionSet := TopologyByExample.OpenProblems.Solutions.TbeOp5764.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5764.proved

-- TBE-OP-5784 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.PartialMatchTychonoffCubeOmegaOneHasContainsBetaNat)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchTychonoffCubeOmegaOneHasContainsBetaNat))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.IndependentSpaceCells.op5784⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.IndependentSpaceCells.op5784⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IndependentSpaceCells.op5784
example : True := (fun _ ↦ trivial) @TopologyByExample.Forcing.chIndependentOfZFC

-- TBE-OP-5792 (disproved)
example : ¬ TopologyByExample.OpenProblems.QagtPartQ3.ArhangelskiiVanMillHilbertCubeNowhereDenseClosedGroupwise := TopologyByExample.OpenProblems.Solutions.TbeOp5792.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5792.disproved

-- TBE-OP-6176 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00000110011100001011000 := TopologyByExample.OpenProblems.Solutions.UncountableIncidence.op6176
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.UncountableIncidence.op6176

-- TBE-OP-6726 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6726 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op6726
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op6726

-- TBE-OP-6763 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6763 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op6763
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op6763

-- TBE-OP-6873 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6873 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6873
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6873

-- TBE-OP-6973 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6973 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6973
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6973

-- TBE-OP-7020 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7020 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts.op7020
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts.op7020

-- TBE-OP-7068 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7068 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7068
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7068

-- TBE-OP-7075 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7075 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7075
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7075

-- TBE-OP-7420 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7420 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.LargeFacts.op7420
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.LargeFacts.op7420

-- TBE-OP-7532 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7532 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7532
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7532

-- TBE-OP-7836 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7836 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7836
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7836

-- TBE-OP-7866 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7866 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.SolomonFacts.op7866
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.SolomonFacts.op7866

-- TBE-OP-8662 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8662 := TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact.disproved8662
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact.disproved8662

-- TBE-OP-8747 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8747 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases.op8747
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases.op8747

-- TBE-OP-8896 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8896 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op8896
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op8896

-- TBE-OP-8995 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8995 := TopologyByExample.OpenProblems.Solutions.KnasterBetaBouquetExamples.op8995
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.KnasterBetaBouquetExamples.op8995

-- TBE-OP-9012 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9012 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op9012
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op9012

-- TBE-OP-9116 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9116 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric.op9116
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric.op9116

-- TBE-OP-9245 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9245 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases.op9245
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases.op9245

-- TBE-OP-9380 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9380 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op9380
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op9380

-- TBE-OP-9412 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9412 := TopologyByExample.OpenProblems.Solutions.CantorSpikeSweep.op9412
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.CantorSpikeSweep.op9412

-- TBE-OP-9516 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9516 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric.op9516
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric.op9516

-- TBE-OP-9722 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9722 := TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op9722
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op9722

-- TBE-OP-9836 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9836 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op9836
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op9836
