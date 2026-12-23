/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperTreeAxiom.Bridge
public import TopologyByExample.Forcing.ProperTreeAxiom.Model
public import TopologyByExample.Axioms.Independence.CH
import TopologyByExample.Forcing.LindelofCones.Syntax

/-!
# Consistency of the proper forcing axiom for a Souslin tree

The axiom is expressed by a sentence of set theory, and it is consistent relative to a supercompact
cardinal, together with `2^ℵ₁ = 𝔠` and `𝔠 = ℵ₂`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

private def KeepsAt (T : Set ZFSet.{u}) (w P le W : ZFSet.{u}) : Prop :=
  ∀ A ∈ T, ((∀ z ∈ A, ∃ p ∈ P, ∃ s ∈ W, z = ZFSet.pair p s) ∧
    ∀ p ∈ P, ∀ q ∈ P, ∀ s ∈ W, ∀ t ∈ W, ZFSet.pair p s ∈ A → ZFSet.pair q t ∈ A →
      (∃ r ∈ P, ZFSet.pair r p ∈ le ∧ ZFSet.pair r q ∈ le) → ¬ s = t → ¬ s ⊆ t) →
    ∀ p ∈ P, ∃ q ∈ P, ZFSet.pair q p ∈ le ∧ ∃ C ∈ T, HasInjectionIn T C w ∧
      ∀ r ∈ P, ∀ s ∈ W, ZFSet.pair r s ∈ A →
        (∃ u ∈ P, ZFSet.pair u r ∈ le ∧ ZFSet.pair u q ∈ le) → s ∈ C

private theorem keepsAt_def (w P le W : ℕ) : PureFormula fun (T : Set ZFSet.{u}) ρ ↦
    KeepsAt T (ρ w) (ρ P) (ρ le) (ρ W) :=
  .all ((PureDelta0.and (.ball 0 (.bex (P + 2) (.bex (W + 3) (.isPair 1 0 2))))
    (.ball (P + 1) (.ball (P + 2) (.ball (W + 3) (.ball (W + 4) ((PureDelta0.pair_mem 3 1 4).imp
      ((PureDelta0.pair_mem 2 0 4).imp ((PureDelta0.bex (P + 5)
        ((PureDelta0.pair_mem 0 4 (le + 6)).and (.pair_mem 0 3 (le + 6)))).imp
          ((PureDelta0.eq 1 0).not.imp (PureDelta0.subset 1 0).not))))))))).toPureFormula.imp
    (.ball (P + 1) (.bex (P + 2) ((PureDelta0.pair_mem 0 1 (le + 3)).toPureFormula.and
      (.ex ((PureFormula.hasInjectionIn 0 (w + 4)).and
        (PureDelta0.ball (P + 4) (.ball (W + 5) ((PureDelta0.pair_mem 1 0 5).imp
          ((PureDelta0.bex (P + 6) ((PureDelta0.pair_mem 0 2 (le + 7)).and
            (.pair_mem 0 4 (le + 7)))).imp (.mem 0 2))))).toPureFormula))))))

private def FiltersAt (T : Set ZFSet.{u}) (a P le one : ZFSet.{u}) : Prop :=
  ∀ D ∈ T, HasInjectionIn T D a → (∀ d ∈ D, ∀ p ∈ P, ∃ q ∈ d, ZFSet.pair q p ∈ le) →
    ∃ H ∈ T, H ⊆ P ∧ one ∈ H ∧ (∀ p ∈ H, ∀ q ∈ P, ZFSet.pair p q ∈ le → q ∈ H) ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, ZFSet.pair r p ∈ le ∧ ZFSet.pair r q ∈ le) ∧
      ∀ d ∈ D, ∃ p ∈ H, p ∈ d

private theorem filtersAt_def (a P le one : ℕ) : PureFormula fun (T : Set ZFSet.{u}) ρ ↦
    FiltersAt T (ρ a) (ρ P) (ρ le) (ρ one) :=
  .all ((PureFormula.hasInjectionIn 0 (a + 1)).imp ((PureDelta0.ball 0 (.ball (P + 2)
    (.bex 1 (.pair_mem 0 1 (le + 4))))).toPureFormula.imp (.ex
      ((PureDelta0.subset 0 (P + 2)).and ((PureDelta0.mem (one + 2) 0).and
        ((PureDelta0.ball 0 (.ball (P + 3) ((PureDelta0.pair_mem 1 0 (le + 4)).imp
          (.mem 0 2)))).and
        ((PureDelta0.ball 0 (.ball 1 (.bex 2 ((PureDelta0.pair_mem 0 2 (le + 5)).and
          (.pair_mem 0 1 (le + 5)))))).and
        (PureDelta0.ball 1 (.bex 1 (.mem 0 1))))))).toPureFormula)))

private def PrincipleAt (T : Set ZFSet.{u}) (a w : ZFSet.{u}) : Prop :=
  ∃ e ∈ T, (∀ x ∈ e, ¬ x = x) ∧ ∃ W ∈ T, Realize T souslinF (envCons W fun _ ↦ e) ∧
    ∀ P ∈ T, ∀ le ∈ T, ∀ one ∈ T,
      Realize T (isProperPosetF 0 1 2) (envCons P (envCons le (envCons one fun _ ↦ e))) →
        KeepsAt T w P le W → FiltersAt T a P le one

private theorem principleAt_def : PureFormula fun (T : Set ZFSet.{u}) ρ ↦
    PrincipleAt T (ρ 0) (ρ 1) := by
  refine PureFormula.of_iff (.ex ((PureDelta0.ball 0 (PureDelta0.eq 0 0).not).toPureFormula.and
    (.ex ((PureFormula.realize souslinF (fun | 0 => 0 | _ => 1)).and (.all (.all (.all
      ((PureFormula.realize (isProperPosetF 0 1 2) (fun | 0 => 2 | 1 => 1 | 2 => 0 | _ => 4)).imp
        ((keepsAt_def 6 2 1 3).imp (filtersAt_def 5 2 1 0)))))))))) fun T _ ρ _ ↦ ?_
  refine exists_congr fun e ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ exists_congr fun W ↦
    and_congr_right fun _ ↦ and_congr ?_ (forall₂_congr fun P _ ↦ forall₂_congr fun le _ ↦
      forall₂_congr fun one _ ↦ imp_congr ?_ Iff.rfl)
  · refine iff_of_eq (congrArg _ (funext fun i ↦ ?_))
    rcases i with _ | i <;> rfl
  · refine iff_of_eq (congrArg _ (funext fun i ↦ ?_))
    rcases i with _ | _ | _ | i <;> rfl

private theorem principleAt_iff {N : Set ZFSet.{u}} [TransitiveModel N] :
    PrincipleAt N (aleph1In N) ZFSet.omega ↔ ProperTreePrincipleIn N := by
  have keeps {P le W : ZFSet.{u}} : KeepsAt N ZFSet.omega P le W ↔ KeepsTreeIn N P le W := by
    refine forall₂_congr fun A _ ↦ imp_congr (and_congr ⟨fun h z hz ↦ ?_, fun h z hz ↦ ?_⟩
      Iff.rfl) Iff.rfl
    · obtain ⟨p, hp, s, hs, rfl⟩ := h z hz
      exact ZFSet.pair_mem_prod.mpr ⟨hp, hs⟩
    · obtain ⟨p, hp, s, hs, rfl⟩ := ZFSet.mem_prod.mp (h hz)
      exact ⟨p, hp, s, hs, rfl⟩
  constructor
  · rintro ⟨e, -, he, W, hW, hT, h⟩
    obtain rfl : e = ∅ := (ZFSet.eq_empty e).mpr fun x hx ↦ he x hx rfl
    exact ⟨W, hW, (holds_souslinF_iff hW).mp hT, fun Q hQ hk ↦ h Q.P Q.P_mem Q.le Q.le_mem Q.one
      Q.one_mem ((realize_isProperPosetF Q.P_mem Q.le_mem Q.one_mem).mpr ⟨⟨Q.one_mem_P,
        Q.le_subset, Q.le_refl, fun _ _ _ _ _ _ h1 h2 ↦ Q.le_trans h1 h2, Q.le_one⟩, hQ⟩)
      (keeps.mpr hk)⟩
  · rintro ⟨W, hW, hT, h⟩
    refine ⟨∅, TransitiveModel.empty_mem N, fun x hx ↦ (ZFSet.notMem_empty x hx).elim, W, hW,
      (holds_souslinF_iff hW).mpr hT, fun P hP le hle one hone hQ hk ↦ ?_⟩
    obtain ⟨hr, hQ⟩ := (realize_isProperPosetF hP hle hone).mp hQ
    exact h _ hQ (keeps.mp hk)

/-- The principle is expressed by a sentence. -/
theorem exists_properTree_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (N : Set ZFSet.{0}) [TransitiveModel N], Satisfies N φ ↔ ProperTreePrincipleIn N := by
  obtain ⟨φ, h, hφ⟩ := PureFormula.exists_sentence_aleph1 principleAt_def
  exact ⟨φ, h, fun N _ ↦ (hφ N).trans principleAt_iff⟩

/-- The sentence expressing the proper forcing axiom for a Souslin tree. -/
def properTreeSentence : ZFFormula := exists_properTree_sentence.choose

theorem isSentence_properTreeSentence : properTreeSentence.IsSentence :=
  exists_properTree_sentence.choose_spec.1

theorem satisfies_properTreeSentence_iff {N : Set ZFSet.{0}} [TransitiveModel N] :
    Satisfies N properTreeSentence ↔ ProperTreePrincipleIn N :=
  exists_properTree_sentence.choose_spec.2 N

/-- In the universe of sets the sentence says that the axiom holds. -/
theorem satisfies_properTreeSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) properTreeSentence ↔ SetTheory.ProperTreeAxiom :=
  satisfies_properTreeSentence_iff.trans properTreePrincipleIn_univ_iff

/-- **The proper forcing axiom for a Souslin tree is consistent** relative to a supercompact
cardinal. -/
def properTreeAxiomConsistent : ConsistentRelativeToSupercompact SetTheory.ProperTreeAxiom where
  sentence := properTreeSentence
  isSentence := isSentence_properTreeSentence
  faithful := satisfies_properTreeSentence_univ_iff
  model := fun M _ hSC ↦
    let ⟨N, _, _, _, h, _⟩ := exists_ctm_properTreeAxiom M hSC
    ⟨N, satisfies_properTreeSentence_iff.mpr h⟩

/-- **The axiom with the values of the continuum.** The proper forcing axiom for a Souslin tree,
`2^ℵ₁ = 𝔠` and `𝔠 = ℵ₂` are together consistent relative to a supercompact cardinal. -/
def properTreeAxiomAleph2Consistent : ConsistentRelativeToSupercompact
    (SetTheory.ProperTreeAxiom ∧ 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum ∧
      Cardinal.continuum.{0} = Cardinal.aleph 2) where
  sentence := .and properTreeSentence
    (.and powerAleph1EqContinuumSentence continuumEqAleph2Sentence)
  isSentence := by
    change max _ (max _ _) = 0
    rw [isSentence_properTreeSentence, isSentence_powerAleph1EqContinuumSentence,
      isSentence_continuumEqAleph2Sentence]
    rfl
  faithful := and_congr satisfies_properTreeSentence_univ_iff
    (and_congr satisfies_powerAleph1EqContinuumSentence_univ_iff
      satisfies_continuumEqAleph2Sentence_univ_iff)
  model := fun M _ hSC ↦
    let ⟨N, _, _, _, h, hc, hp, _⟩ := exists_ctm_properTreeAxiom M hSC
    ⟨N, satisfies_properTreeSentence_iff.mpr h, satisfies_powerAleph1EqContinuumSentence_iff.mpr hp,
      satisfies_continuumEqAleph2Sentence_iff.mpr hc⟩

end TopologyByExample.Forcing
