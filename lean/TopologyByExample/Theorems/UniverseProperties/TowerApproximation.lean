/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompletelyNormalTightness
public import TopologyByExample.Theorems.MillerProductPrinciples
import TopologyByExample.Theorems.UniverseProperties.SmallPredictors
import TopologyByExample.Theorems.UniverseProperties.TowerIntervals

/-!
# Miller approximation and countable tightness

Fix a tower and a sequence of proposed approximations to a set of integers. Starting anywhere
on the tower we can find two consecutive intervals such that each approximation differs from
the required colouring, zero on the first and one on the second, at a point beyond its index.

When the continuum is `ℵ₂`, Miller approximation gives at most `ℵ₁` sequences which suffice to
approximate all sets at the lengths given by these discrepancies. Give each sequence its own
pair of intervals, with no overlaps. Complete normality of the tower space would realize all
the colour requirements up to finite exceptions, defeating every sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Set

namespace TopologyByExample.SelectionPrinciples

open OrdinalCombinatorics GammaNSpace

variable {A : OmegaOne → Set ℕ}

private theorem discrepancy (hA : IsIncreasingOmega1Tower A) (a : ℕ → Set ℕ) (s : OmegaOne) :
    ∃ t > s, ∀ n, ∃ k ≥ n,
      (k ∈ A t \ A s ∧ k ∈ a n) ∨ (k ∈ A (Order.succ t) \ A t ∧ k ∉ a n) := by
  classical
  let bad (n : ℕ) : Set OmegaOne := {t | s < t ∧ ¬∃ k ≥ n,
    (k ∈ A t \ A s ∧ k ∈ a n) ∨ (k ∈ A (Order.succ t) \ A t ∧ k ∉ a n)}
  have hs (n : ℕ) : (bad n).Subsingleton := by
    have hne {t u : OmegaOne} (ht : t ∈ bad n) (hu : u ∈ bad n) (hlt : t < u) : False := by
      have hf := (tower_almostSubset_le hA (Order.succ_le_of_lt hlt)).union (hA.2 s t ht.1).1
      obtain ⟨k, hk, h⟩ := ((hA.2 t _ (Order.lt_succ t)).2.sdiff
        (hf.union (finite_Iio n))).nonempty
      have hkn : n ≤ k := not_lt.mp fun hlt ↦ h (Or.inr hlt)
      have hku : k ∈ A u \ A s :=
        ⟨by_contra fun hku ↦ h (Or.inl (Or.inl ⟨hk.1, hku⟩)),
          fun hks ↦ h (Or.inl (Or.inr ⟨hks, hk.2⟩))⟩
      exact ht.2 ⟨k, hkn, Or.inr ⟨hk, fun ha ↦ hu.2 ⟨k, hkn, Or.inl ⟨hku, ha⟩⟩⟩⟩
    exact fun _ ht _ hu ↦ le_antisymm (not_lt.mp (hne hu ht)) (not_lt.mp (hne ht hu))
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_iUnion fun n ↦ (hs n).countable)
  have hst : s < Order.succ (max b s) := Order.lt_succ_of_le (le_max_right ..)
  refine ⟨_, hst, fun n ↦ by_contra fun h ↦ ?_⟩
  exact (Order.lt_succ_of_le (le_max_left b s)).not_ge
    (hb (mem_iUnion.mpr ⟨n, hst, h⟩))

private theorem disjoint_intervals (t : OmegaOne → OmegaOne → OmegaOne)
    (ht : ∀ i s, s < t i s) :
    ∃ s : OmegaOne → OmegaOne, ∀ i j,
      Disjoint (Ioc (s i) (t i (s i))) (Ioc (t j (s j)) (Order.succ (t j (s j)))) := by
  classical
  have hstep (i : OmegaOne) (old : ∀ j, j < i → OmegaOne) :
      ∃ b : OmegaOne, ∀ j hj, Order.succ (t j (old j hj)) ≤ b := by
    have : Countable (Iio i) := (OmegaOne.countable_Iio i).to_subtype
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range
      fun j : Iio i ↦ Order.succ (t j (old j j.property)))
    exact ⟨b, fun j hj ↦ hb ⟨⟨j, hj⟩, rfl⟩⟩
  choose step hle using hstep
  let s : OmegaOne → OmegaOne := wellFounded_lt.fix step
  have hs (i : OmegaOne) : s i = step i fun j _ ↦ s j := WellFounded.fix_eq _ _ _
  have hsep (i j : OmegaOne) (h : i < j) : Order.succ (t i (s i)) ≤ s j := by
    rw [hs j]
    exact hle j (fun k _ ↦ s k) i h
  refine ⟨s, fun i j ↦ disjoint_left.mpr fun k hi hj ↦ ?_⟩
  rcases lt_trichotomy i j with h | rfl | h
  · exact hj.1.not_ge (hi.2.trans ((Order.le_succ _).trans ((hsep i j h).trans (ht j _).le)))
  · exact hj.1.not_ge hi.2
  · exact hi.1.not_ge (hj.2.trans (hsep j i h))

/-- Miller approximation with continuum `ℵ₂` excludes a completely normal tower space. -/
theorem MillerApproximation.not_completelyNormal_gammaN (h : MillerApproximation)
    (hc : 𝔠 = (ℵ_ 2 : Cardinal.{0})) (hA : IsIncreasingOmega1Tower A) :
    ¬CompletelyNormalSpace (GammaN A) := by
  classical
  intro hN
  have hω : #OmegaOne = ℵ₁ := by
    change #((Ordinal.omega 1 : Ordinal.{0}).ToType) = _
    rw [mk_toType, Ordinal.card_omega]
  choose t ht ht' using discrepancy hA
  choose r hge hr using ht'
  obtain ⟨Z, hZ, hpred⟩ := h.exists_small_predictors hc hω.le fun a s n ↦ r a s n + 1
  obtain ⟨e⟩ : Nonempty (Z ↪ OmegaOne) := (le_def _ _).mp (hZ.trans_eq hω.symm)
  obtain ⟨z, hz, -⟩ := hpred ∅
  have : Nonempty Z := ⟨⟨z, hz⟩⟩
  let a (i : OmegaOne) := (Function.invFun e i).val
  obtain ⟨s, hs⟩ := disjoint_intervals (fun i ↦ t (a i)) fun i ↦ ht (a i)
  obtain ⟨x, hx, hy⟩ := separates_intervals hA s (fun i ↦ t (a i) (s i))
    (fun i ↦ t (a i) (s i)) (fun i ↦ Order.succ (t (a i) (s i))) hs
  obtain ⟨z, hz, hmatch⟩ := hpred x
  let i := e ⟨z, hz⟩
  have hzi : a i = z := by simp only [a, i, Function.leftInverse_invFun e.injective _]
  rw [← hzi] at hmatch
  obtain ⟨m, hm⟩ := ((hx i).union (hy i)).bddAbove
  obtain ⟨n, hn, hagree⟩ := hmatch (s i) (m + 1)
  have hdiff := hagree (r (a i) (s i) n) (Nat.lt_succ_self _)
  refine (hn.trans (hge (a i) (s i) n)).not_gt (Nat.lt_succ_of_le (hm ?_))
  rcases hr (a i) (s i) n with h₁ | h₂
  · exact Or.inl ⟨h₁.1, hdiff.mpr h₁.2⟩
  · exact Or.inr ⟨h₂.1, fun hx ↦ h₂.2 (hdiff.mp hx)⟩

/-- Under Miller approximation and `𝔠 = ℵ₂`, every separable completely normal compact Hausdorff
space has countable tightness. -/
theorem MillerApproximation.separableCompletelyNormalTightness (h : MillerApproximation)
    (hc : 𝔠 = (ℵ_ 2 : Cardinal.{0})) : SeparableCompletelyNormalTightness := by
  by_contra hn
  obtain ⟨A, hA, hN⟩ := not_separableCompletelyNormalTightness_iff.mp hn
  exact h.not_completelyNormal_gammaN hc hA hN

end TopologyByExample.SelectionPrinciples
