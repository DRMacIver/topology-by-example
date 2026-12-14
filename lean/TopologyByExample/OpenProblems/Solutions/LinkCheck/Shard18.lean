/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Axioms.Independence.CardinalCharacteristics
import TopologyByExample.Axioms.Independence.PFA
import TopologyByExample.Forcing.Bridge.Basic
import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.OpenProblems.FrontierMined.NamedABC
import TopologyByExample.OpenProblems.FrontierMined.NamedDEF
import TopologyByExample.OpenProblems.FrontierMined.NamedRS
import TopologyByExample.OpenProblems.FrontierMined.NamedTUVWXYZ
import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.OpenProblems.GeneralAndOrdered
import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.OpenProblems.Opit1SetTheoretic
import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.RecentProgress3Part2
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedHomogeneousCellularity
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessContinuumSequentialFan
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessUltrafilterGroup
import TopologyByExample.OpenProblems.Solutions.IncidenceSums
import TopologyByExample.OpenProblems.Solutions.IndependentSpaceCells
import TopologyByExample.OpenProblems.Solutions.RealcompactBetaBouquet
import TopologyByExample.OpenProblems.Solutions.RigidDispersion
import TopologyByExample.OpenProblems.Solutions.TbeOp0297
import TopologyByExample.OpenProblems.Solutions.TbeOp0532
import TopologyByExample.OpenProblems.Solutions.TbeOp0568
import TopologyByExample.OpenProblems.Solutions.TbeOp0930
import TopologyByExample.OpenProblems.Solutions.TbeOp1059
import TopologyByExample.OpenProblems.Solutions.TbeOp2326
import TopologyByExample.OpenProblems.Solutions.TbeOp2660
import TopologyByExample.OpenProblems.Solutions.TbeOp2699
import TopologyByExample.OpenProblems.Solutions.TbeOp2801
import TopologyByExample.OpenProblems.Solutions.TbeOp2893
import TopologyByExample.OpenProblems.Solutions.TbeOp3157
import TopologyByExample.OpenProblems.Solutions.TbeOp3279
import TopologyByExample.OpenProblems.Solutions.TbeOp4036
import TopologyByExample.OpenProblems.Solutions.TbeOp4148
import TopologyByExample.OpenProblems.Solutions.TbeOp4281
import TopologyByExample.OpenProblems.Solutions.TbeOp4407
import TopologyByExample.OpenProblems.Solutions.TbeOp4774
import TopologyByExample.OpenProblems.Solutions.TbeOp5165
import TopologyByExample.OpenProblems.Solutions.TbeOp5202
import TopologyByExample.OpenProblems.Solutions.TbeOp5209
import TopologyByExample.OpenProblems.Solutions.TbeOp5212
import TopologyByExample.OpenProblems.Solutions.TbeOp5318
import TopologyByExample.OpenProblems.Solutions.TbeOp5347
import TopologyByExample.OpenProblems.Solutions.TbeOp5514
import TopologyByExample.OpenProblems.Solutions.TbeOp5515
import TopologyByExample.OpenProblems.Solutions.TbeOp5522
import TopologyByExample.OpenProblems.Solutions.TbeOp5596
import TopologyByExample.OpenProblems.Solutions.TbeOp5722
import TopologyByExample.OpenProblems.Solutions.TbeOp5774
import TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Obstructions
import TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup
import TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone
import TopologyByExample.OpenProblems.Solutions.TbeOp6680.Powers
import TopologyByExample.OpenProblems.Solutions.TbeOp6691.Split
import TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaBouquetFacts
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts
import TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star
import TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi
import TopologyByExample.OpenProblems.Solutions.TsabanDSpace
import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.OpenProblems.TkachukCpVol4
meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Open-problem solution records against their statements (shard 18)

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

-- TBE-OP-0297 (literature_resolution, consistent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.ConsistentWithZFC TopologyByExample.OpenProblems.GeneralAndOrdered.EisworthSubparacompactNonDSpace)) ∨ (Nonempty (TopologyByExample.Forcing.ConsistentRelativeToSupercompact TopologyByExample.OpenProblems.GeneralAndOrdered.EisworthSubparacompactNonDSpace)) ∨ (∃ H : Prop, (H → TopologyByExample.OpenProblems.GeneralAndOrdered.EisworthSubparacompactNonDSpace) ∧ (Nonempty (TopologyByExample.Forcing.ConsistentWithZFC H) ∨ Nonempty (TopologyByExample.Forcing.ConsistentRelativeToSupercompact H))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0297.eisworthSubparacompactNonDSpace_of_ch⟩
  | exact Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0297.eisworthSubparacompactNonDSpace_of_ch⟩)
  | exact Or.inr (Or.inr (⟨_, TopologyByExample.OpenProblems.Solutions.TbeOp0297.eisworthSubparacompactNonDSpace_of_ch, Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TsabanDSpace.chConsistent⟩⟩))
  | exact Or.inr (Or.inr (⟨_, TopologyByExample.OpenProblems.Solutions.TbeOp0297.eisworthSubparacompactNonDSpace_of_ch, Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TsabanDSpace.chConsistent.toConsistentWithZFC⟩⟩))
  | exact Or.inr (Or.inr (⟨_, TopologyByExample.OpenProblems.Solutions.TbeOp0297.eisworthSubparacompactNonDSpace_of_ch, Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TsabanDSpace.chConsistent.consistentNot⟩⟩))
  | exact Or.inr (Or.inr (⟨_, TopologyByExample.OpenProblems.Solutions.TbeOp0297.eisworthSubparacompactNonDSpace_of_ch, Or.inr ⟨TopologyByExample.OpenProblems.Solutions.TsabanDSpace.chConsistent⟩⟩))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0297.eisworthSubparacompactNonDSpace_of_ch
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TsabanDSpace.chConsistent

-- TBE-OP-0763 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.EncyclopediaAndHandbook.CZeroBorelReducibleToMeasureEquiv) ∨ (¬ TopologyByExample.OpenProblems.EncyclopediaAndHandbook.CZeroBorelReducibleToMeasureEquiv) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.EncyclopediaAndHandbook.CZeroBorelReducibleToMeasureEquiv)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.EncyclopediaAndHandbook.CZeroBorelReducibleToMeasureEquiv))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0568.cZero_disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0568.cZero_disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0568.cZero_disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0568.cZero_disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0568.cZero_disproved

-- TBE-OP-10015 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10015 := TopologyByExample.OpenProblems.Solutions.ForkPowerExamples.op10015
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ForkPowerExamples.op10015

-- TBE-OP-10059 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10059 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op10059
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op10059

-- TBE-OP-10093 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10093 := TopologyByExample.OpenProblems.Solutions.RealcompactBetaBouquet.op10093
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RealcompactBetaBouquet.op10093

-- TBE-OP-10562 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10562 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessContinuumSequentialFan.op10562
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessContinuumSequentialFan.op10562

-- TBE-OP-1059 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.QagtPartQ3.ArhangelskiiBuzyakovaLocallyCompactOntoSeparableOntoSeparableCompact) ∨ (¬ TopologyByExample.OpenProblems.QagtPartQ3.ArhangelskiiBuzyakovaLocallyCompactOntoSeparableOntoSeparableCompact) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.QagtPartQ3.ArhangelskiiBuzyakovaLocallyCompactOntoSeparableOntoSeparableCompact)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.QagtPartQ3.ArhangelskiiBuzyakovaLocallyCompactOntoSeparableOntoSeparableCompact))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1059.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1059.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1059.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1059.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1059.disproved

-- TBE-OP-10707 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10707 := TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op10707
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op10707

-- TBE-OP-10730 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10730 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessContinuumSequentialFan.op10730
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessContinuumSequentialFan.op10730

-- TBE-OP-2326 (disproved)
example : ¬ TopologyByExample.OpenProblems.TkachukCpVol4.EberleinCpSigmaCompactImageCosmic := TopologyByExample.OpenProblems.Solutions.TbeOp2326.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2326.disproved

-- TBE-OP-2660 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.GeneralAndOrdered.LSigmaFiniteGroupCountableNetwork) ∨ (¬ TopologyByExample.OpenProblems.GeneralAndOrdered.LSigmaFiniteGroupCountableNetwork) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.GeneralAndOrdered.LSigmaFiniteGroupCountableNetwork)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.GeneralAndOrdered.LSigmaFiniteGroupCountableNetwork))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2660.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2660.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp2660.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp2660.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2660.proved

-- TBE-OP-2699 (proved)
example : TopologyByExample.OpenProblems.QagtPartQ2.CaoCompletelyMetrizableWijsmanStronglyAlphaFavorable := TopologyByExample.OpenProblems.Solutions.TbeOp2699.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2699.proved

-- TBE-OP-2801 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.FirstCountableHausdorffParatopologicalGroupConstantReals) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.FirstCountableHausdorffParatopologicalGroupConstantReals) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.FirstCountableHausdorffParatopologicalGroupConstantReals)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.FirstCountableHausdorffParatopologicalGroupConstantReals))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2801.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2801.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp2801.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp2801.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2801.disproved

-- TBE-OP-2893 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit2Ch01To17.GutevNoguraFnAndExactNPlusOneSelectionImpliesFnPlusOne) ∨ (¬ TopologyByExample.OpenProblems.Opit2Ch01To17.GutevNoguraFnAndExactNPlusOneSelectionImpliesFnPlusOne) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit2Ch01To17.GutevNoguraFnAndExactNPlusOneSelectionImpliesFnPlusOne)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit2Ch01To17.GutevNoguraFnAndExactNPlusOneSelectionImpliesFnPlusOne))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2893.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2893.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp2893.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp2893.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2893.proved

-- TBE-OP-2926 (proved)
example : TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis135BellamyCurveHiEmbedsThreePseudoArcs := TopologyByExample.OpenProblems.Bellamy.lewis135
assert_standard_axioms TopologyByExample.OpenProblems.Bellamy.lewis135

-- TBE-OP-2963 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit1SetTheoretic.NyikosOmegaBoundedFirstCountableStronglyOmegaBounded) ∨ (¬ TopologyByExample.OpenProblems.Opit1SetTheoretic.NyikosOmegaBoundedFirstCountableStronglyOmegaBounded) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit1SetTheoretic.NyikosOmegaBoundedFirstCountableStronglyOmegaBounded)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit1SetTheoretic.NyikosOmegaBoundedFirstCountableStronglyOmegaBounded))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0532.not_universal
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0532.not_universal)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0532.not_universal⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0532.not_universal⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0532.not_universal

-- TBE-OP-3157 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.QagtPartQ3.TkachukCrowdedCountablyCompactCpBanakh) ∨ (¬ TopologyByExample.OpenProblems.QagtPartQ3.TkachukCrowdedCountablyCompactCpBanakh) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.QagtPartQ3.TkachukCrowdedCountablyCompactCpBanakh)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.QagtPartQ3.TkachukCrowdedCountablyCompactCpBanakh))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3157.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3157.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp3157.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp3157.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3157.disproved

-- TBE-OP-3279 (proved)
example : TopologyByExample.OpenProblems.QagtPartQ2.BuzyakovaWestSubgroupRealsInvolutionConjugateNegation := TopologyByExample.OpenProblems.Solutions.TbeOp3279.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3279.proved

-- TBE-OP-4036 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis157BellamyDendroidStrictPointTAsymmetryImpliesSmooth) ∨ (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis157BellamyDendroidStrictPointTAsymmetryImpliesSmooth) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis157BellamyDendroidStrictPointTAsymmetryImpliesSmooth)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis157BellamyDendroidStrictPointTAsymmetryImpliesSmooth))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4036.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4036.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp4036.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp4036.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4036.disproved

-- TBE-OP-4148 (disproved)
example : ¬ TopologyByExample.OpenProblems.TkachukCpOpenProblems.CompactCpHereditarilySigmaMetacompactImpliesHereditarilyLindelof := TopologyByExample.OpenProblems.Solutions.TbeOp4148.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4148.disproved

-- TBE-OP-4281 (disproved)
example : ¬ TopologyByExample.OpenProblems.RecentProgress3Part2.CostantiniGutevCompleteMetricTotallyDDisconnectedProximalSelection := TopologyByExample.OpenProblems.Solutions.TbeOp4281.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4281.disproved

-- TBE-OP-4407 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At468SigmaProductRealsOmegaOneLocallyCompactSelfGrasp)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At468SigmaProductRealsOmegaOneLocallyCompactSelfGrasp))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp4407.independentOfZFC⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp4407.independentOfZFC⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4407.independentOfZFC
example : True := (fun _ ↦ trivial) @TopologyByExample.Forcing.dominatingNumberEqAleph1IndependentOfZFC

-- TBE-OP-4774 (proved)
example : TopologyByExample.OpenProblems.QagtPartQ3.GeorgiouAlexandroffT0ExactCoveringAndQuasiDim := TopologyByExample.OpenProblems.Solutions.TbeOp4774.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4774.proved

-- TBE-OP-5165 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA5x020CompletelyNormalAndConnectedAndSeparableAndNotLHBCBFA6 := TopologyByExample.OpenProblems.Solutions.TbeOp5165.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5165.proved

-- TBE-OP-5202 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA6x067T1AndConnectedAndSeparableAndNotLindelofAndCounH9646D6 := TopologyByExample.OpenProblems.Solutions.TbeOp5202.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5202.proved

-- TBE-OP-5209 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA7x076RegularAndCompletelyNormalAndConnectedAndNotLocH9B5D6F := TopologyByExample.OpenProblems.Solutions.TbeOp5209.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5209.proved

-- TBE-OP-5212 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA6x081NormalAndConnectedAndNotPathConnectedAndCountabH9E4AAB := TopologyByExample.OpenProblems.Solutions.TbeOp5212.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5212.proved

-- TBE-OP-5318 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA8x204UrysohnAndNotRegularAndConnectedAndNotPathConneHDFFA3E := TopologyByExample.OpenProblems.Solutions.TbeOp5318.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5318.proved

-- TBE-OP-5347 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA8x234T0AndNormalAndNotPathConnectedAndNotLocallyConnH2DA195 := TopologyByExample.OpenProblems.Solutions.TbeOp5347.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5347.proved

-- TBE-OP-5478 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x127PunctiformAndNotHasCountableDispersionSetAndCountaH580848 := TopologyByExample.OpenProblems.Solutions.TbeOp5478.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5478.proved

-- TBE-OP-5515 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA4x165ConnectedAndNotHasCountableDispersionSetAndNotLocaHAE4376 := TopologyByExample.OpenProblems.Solutions.TbeOp5515.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5515.proved

-- TBE-OP-5522 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchAppertSpaceHasTorsionHomeomorphismGroup := TopologyByExample.OpenProblems.Solutions.TbeOp5522.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5522.disproved

-- TBE-OP-5550 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.PartialMatchCantorCubeOmegaOneHasSequentiallyCompact)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchCantorCubeOmegaOneHasSequentiallyCompact))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.IndependentSpaceCells.op5550⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.IndependentSpaceCells.op5550⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IndependentSpaceCells.op5550
example : True := (fun _ ↦ trivial) @TopologyByExample.Forcing.splittingNumberEqAleph1IndependentOfZFC

-- TBE-OP-5596 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchDoubleSolomonRepeatedIsolatedLevelsHasCountablyCompact := TopologyByExample.OpenProblems.Solutions.TbeOp5596.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5596.disproved

-- TBE-OP-5722 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchRightOrderRationalUnitIntervalHasBaire := TopologyByExample.OpenProblems.Solutions.TbeOp5722.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5722.proved

-- TBE-OP-5770 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchTopologistsSineCurveChainHasBihomogeneous := TopologyByExample.OpenProblems.Solutions.TbeOp5770.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5770.disproved

-- TBE-OP-6617 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00001100001110101000000 := TopologyByExample.OpenProblems.Solutions.IncidenceSums.op6617
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IncidenceSums.op6617

-- TBE-OP-6712 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6712 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6712
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6712

-- TBE-OP-6758 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6758 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6758
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6758

-- TBE-OP-6814 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6814 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6814
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6814

-- TBE-OP-6875 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6875 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op6875
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op6875

-- TBE-OP-6962 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6962 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6962
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6962

-- TBE-OP-6982 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6982 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op6982
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op6982

-- TBE-OP-7084 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7084 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op7084
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op7084

-- TBE-OP-7119 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7119 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7119
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7119

-- TBE-OP-7238 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7238 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7238
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7238

-- TBE-OP-7243 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7243 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7243
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7243

-- TBE-OP-7321 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7321 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Obstructions.op7321
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Obstructions.op7321

-- TBE-OP-7429 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7429 := TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op7429
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op7429

-- TBE-OP-7483 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7483 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts.op7483
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts.op7483

-- TBE-OP-7745 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7745 := TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op7745
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op7745

-- TBE-OP-7756 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7756 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7756
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7756

-- TBE-OP-7843 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7843 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Split.op7843
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Split.op7843

-- TBE-OP-8115 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8115 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8115
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8115

-- TBE-OP-8242 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8242 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8242
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8242

-- TBE-OP-8299 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8299 := TopologyByExample.OpenProblems.Solutions.KnasterBetaBouquetExamples.op8299
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.KnasterBetaBouquetExamples.op8299

-- TBE-OP-8382 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8382 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8382
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8382

-- TBE-OP-8430 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8430 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8430
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8430

-- TBE-OP-8471 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8471 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op8471
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op8471

-- TBE-OP-8580 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8580 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8580
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8580

-- TBE-OP-8908 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8908 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedHomogeneousCellularity.op8908
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedHomogeneousCellularity.op8908

-- TBE-OP-9013 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9013 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op9013
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op9013

-- TBE-OP-9051 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9051 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessUltrafilterGroup.op9051
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessUltrafilterGroup.op9051

-- TBE-OP-9708 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9708 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op9708
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op9708
