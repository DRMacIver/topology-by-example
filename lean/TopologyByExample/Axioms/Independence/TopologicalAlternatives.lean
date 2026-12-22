/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.Cichon
public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
public import TopologyByExample.Axioms.Independence.MartinAxiomAleph1
public import TopologyByExample.Theorems.TopologicalAlternatives
import TopologyByExample.Forcing.Sacks.Model

/-!
# Opposite topological conclusions at the same continuum

Keep both powers 2^ℵ₀ and 2^ℵ₁ fixed at ℵ₂. Two joint hypotheses give opposite answers
to seven questions. Even fixing three cardinal characteristics and a Souslin tree,
the answers about Rothberger spaces and meagreness vary independently.

Each certificate concerns the set-theoretic hypothesis. The implications from those
hypotheses are theorems in the ambient theory, as in `SplitByConsistentHypotheses`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.Forcing

open CardinalCharacteristics SetTheory TopologicalAlternatives
open scoped Cardinal

/- For conjunctions keep the witnessing model fixed until the last step. -/
private def Witnessed (M : CTM.{0}) (P : Prop) : Prop :=
  ∃ h : ConsistentWithZFC P, Satisfies M.carrier h.sentence

private theorem Witnessed.and {M : CTM.{0}} {P Q : Prop}
    (hp : Witnessed M P) (hq : Witnessed M Q) : Witnessed M (P ∧ Q) := by
  obtain ⟨p, h⟩ := hp
  obtain ⟨q, k⟩ := hq
  exact ⟨p.and q ⟨M, h, k⟩, h, k⟩

private theorem Witnessed.consistent {M : CTM.{0}} {P : Prop} (hp : Witnessed M P) :
    Nonempty (ConsistentWithZFC P) :=
  hp.elim fun h _ ↦ ⟨h⟩

private theorem arithmetic {M : CTM.{0}} (hc : ContinuumEqAleph2In M.carrier)
    (hp : PowerAleph1EqContinuumIn M.carrier) :
    Witnessed M ((𝔠 : Cardinal.{0}) = Cardinal.aleph 2 ∧ (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) := by
  apply Witnessed.and
  · exact ⟨continuumEqAleph2IndependentOfZFC.toConsistentWithZFC,
      satisfies_continuumEqAleph2Sentence_iff.mpr hc⟩
  exact ⟨powerAleph1EqContinuumIndependentOfZFC.toConsistentWithZFC,
    satisfies_powerAleph1EqContinuumSentence_iff.mpr hp⟩

/-- Model 4 witnesses the common arithmetic and Martin's axiom at ℵ₁ together. -/
public def maTopologicalHypotheses :
    ConsistentWithZFC (((𝔠 : Cardinal.{0}) = Cardinal.aleph 2 ∧ (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) ∧
      MartinsAxiomKappa ℵ₁) :=
  Classical.choice (by
    obtain ⟨M, -, hc, -, -, -, hp, -, -, -, -, -, -, h⟩ := exists_ctm_model4_ma_aleph1_profile.{0}
    exact ((arithmetic (M := M) hc hp).and ⟨martinAxiomAleph1IndependentOfZFC.toConsistentWithZFC,
      satisfies_martinAxiomAleph1Sentence_iff.mpr h⟩).consistent)

/-- Model B witnesses the same arithmetic and the hypotheses for eight failures together. -/
public def sacksTopologicalHypotheses :
    ConsistentWithZFC (((𝔠 : Cardinal.{0}) = Cardinal.aleph 2 ∧ (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) ∧
      dominatingNumber = ℵ₁ ∧ ExistsLuzinSet ∧ SuslinLine.ExistsBinarySouslinTree) :=
  Classical.choice (by
    obtain ⟨M, -, hc, hp, -, hd, -, -, -, -, -, hl, -, hs⟩ := exists_ctm_modelB_sacks.{0}
    apply Witnessed.consistent (M := M)
    refine (arithmetic hc hp).and (Witnessed.and ?_ (Witnessed.and ?_ ?_))
    · exact ⟨dominatingNumberEqAleph1IndependentOfZFC.toConsistentWithZFC,
        satisfies_dominatingNumberEqAleph1Sentence_iff.mpr hd⟩
    · exact ⟨existsLuzinSetIndependentOfZFC.toConsistentWithZFC,
        satisfies_existsLuzinSetSentence_iff.mpr hl⟩
    exact ⟨binarySouslinTreeIndependentOfZFC.toConsistentWithZFC,
      satisfies_existsBinarySouslinTreeSentence_iff.mpr hs⟩)

/-- The same arithmetic permits opposite answers about compact Hausdorff spaces of
cardinality at most the continuum. -/
public def continuumSizeSequencesSplit : SplitByConsistentHypotheses ContinuumSizeSequences where
  pos := ((𝔠 : Cardinal.{0}) = Cardinal.aleph 2 ∧ (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) ∧
    MartinsAxiomKappa ℵ₁
  neg := ((𝔠 : Cardinal.{0}) = Cardinal.aleph 2 ∧ (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) ∧
    dominatingNumber = ℵ₁ ∧ ExistsLuzinSet ∧ SuslinLine.ExistsBinarySouslinTree
  posConsistent := maTopologicalHypotheses
  negConsistent := sacksTopologicalHypotheses
  of_pos := by
    rintro ⟨⟨hc, -⟩, h⟩
    obtain ⟨-, -, -, -, -, -, ht⟩ := of_maAlephOne_continuum h hc
    exact ht
  not_of_neg := by
    rintro ⟨⟨-, hp⟩, hd, hl, hs⟩
    obtain ⟨-, -, -, -, -, -, -, ht, -⟩ := of_dominatingNumber_eq_luzin hd hl hp hs
    exact ht

/-- The common arithmetic and small cardinal characteristics of the four category models.
The two parameters specify whether the covering and uniformity numbers should be large.
In the small covering case we retain the stronger conclusion about domination. -/
public def CategoryHypotheses (coveringLarge uniformityLarge : Bool) : Prop :=
  ((𝔠 : Cardinal.{0}) = Cardinal.aleph 2 ∧ (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) ∧
  boundingNumber = ℵ₁ ∧ splittingNumber = ℵ₁ ∧ towerNumber = ℵ₁ ∧
  SuslinLine.ExistsBinarySouslinTree ∧
  (if coveringLarge then meagreCoveringNumber ≠ ℵ₁ else dominatingNumber = ℵ₁) ∧
  (if uniformityLarge then meagreUniformityNumber ≠ ℵ₁ else meagreUniformityNumber = ℵ₁)

private theorem category_witness {M : CTM.{0}} {r m : Bool}
    (hc : ContinuumEqAleph2In M.carrier) (hp : PowerAleph1EqContinuumIn M.carrier)
    (hs : SplittingNumberEqAleph1In M.carrier) (hb : BoundingNumberEqAleph1In M.carrier)
    (ht : TowerNumberEqAleph1In M.carrier) (ho : ExistsBinarySouslinTreeIn M.carrier)
    (hr : if r then ¬MeagreCoveringEqAleph1In M.carrier else DominatingNumberEqAleph1In M.carrier)
    (hm : if m then ¬MeagreUniformityEqAleph1In M.carrier
      else MeagreUniformityEqAleph1In M.carrier) :
    Nonempty (ConsistentWithZFC (CategoryHypotheses r m)) := by
  apply Witnessed.consistent (M := M)
  refine (arithmetic hc hp).and (Witnessed.and ?_ (Witnessed.and ?_
    (Witnessed.and ?_ (Witnessed.and ?_ (Witnessed.and ?_ ?_)))))
  · exact ⟨boundingNumberEqAleph1IndependentOfZFC.toConsistentWithZFC,
      satisfies_boundingNumberEqAleph1Sentence_iff.mpr hb⟩
  · exact ⟨splittingNumberEqAleph1IndependentOfZFC.toConsistentWithZFC,
      satisfies_splittingNumberEqAleph1Sentence_iff.mpr hs⟩
  · exact ⟨towerNumberEqAleph1IndependentOfZFC.toConsistentWithZFC,
      satisfies_towerNumberEqAleph1Sentence_iff.mpr ht⟩
  · exact ⟨binarySouslinTreeIndependentOfZFC.toConsistentWithZFC,
      satisfies_existsBinarySouslinTreeSentence_iff.mpr ho⟩
  · cases r
    · exact ⟨dominatingNumberEqAleph1IndependentOfZFC.toConsistentWithZFC,
        satisfies_dominatingNumberEqAleph1Sentence_iff.mpr hr⟩
    exact ⟨meagreCoveringEqAleph1IndependentOfZFC.consistentNot,
      fun h ↦ hr (satisfies_meagreCoveringEqAleph1Sentence_iff.mp h)⟩
  cases m
  · exact ⟨meagreUniformityEqAleph1IndependentOfZFC.toConsistentWithZFC,
      satisfies_meagreUniformityEqAleph1Sentence_iff.mpr hm⟩
  exact ⟨meagreUniformityEqAleph1IndependentOfZFC.consistentNot,
    fun h ↦ hm (satisfies_meagreUniformityEqAleph1Sentence_iff.mp h)⟩

/-- Cohen, random, the finite-support random iteration and the Sacks iteration supply
the four combinations of the two hypotheses at the same cardinal arithmetic. -/
public def categoryHypothesesConsistent (r m : Bool) :
    ConsistentWithZFC (CategoryHypotheses r m) :=
  Classical.choice (by
    obtain ⟨cohen, random, fs, sacks⟩ := four_models_diagonal_regrouping.{0}
    cases r <;> cases m
    · obtain ⟨M, -, hc, hp, -, hs, hb, ht, ho, hd, -, hn, -⟩ := sacks
      exact category_witness (M := M) hc hp hs hb ht ho hd hn
    · obtain ⟨M, -, hc, hp, -, hs, hb, ht, ho, hd, -, hn, -⟩ := random
      exact category_witness (M := M) hc hp hs hb ht ho hd hn
    · obtain ⟨M, -, hc, hp, -, hs, hb, ht, ho, -, hv, hn, -⟩ := cohen
      exact category_witness (M := M) hc hp hs hb ht ho hv hn
    obtain ⟨M, -, hc, hp, -, hs, hb, ht, ho, -, hv, hn, -⟩ := fs
    exact category_witness (M := M) hc hp hs hb ht ho hv hn)

/-- Each combination has the same six negative conclusions and the dyadic metrization
theorem. The two category conclusions take exactly the specified values. -/
public theorem CategoryHypotheses.topology {r m : Bool} (h : CategoryHypotheses r m) :
    DyadicMetrizability ∧ ¬SmallWeightSequences ∧ ¬SmallNormalCompactness ∧
      ¬HereditarilySeparablePerfectlyNormal ∧ ¬OrderedSeparable ∧ ¬ContinuumSizeSequences ∧
      ¬MetrizableRothbergerCountable ∧ (SmallLindelofRothberger ↔ r = true) ∧
      (SmallCrowdedMeagre ↔ m = true) := by
  obtain ⟨⟨-, hp⟩, hb, hs, -, ho, hr, hm⟩ := h
  obtain ⟨d, w, c, k, o, t⟩ := of_small_characteristics hb hs hp ho
  refine ⟨d, w, c, k, o, t, not_metrizableRothbergerCountable_of_bounding hb, ?_, ?_⟩
  · cases r
    · exact iff_of_false (not_smallLindelofRothberger_of_dominating hr) (by decide)
    exact iff_of_true (smallLindelofRothberger_of_covering hr) rfl
  rw [smallCrowdedMeagre_iff]
  cases m
  · exact iff_of_false (fun hn ↦ hn hm) (by decide)
  exact iff_of_true hm rfl

end TopologyByExample.Forcing
