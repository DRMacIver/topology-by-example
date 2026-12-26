/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.TinyBundle008
public import TopologyByExample.OpenProblems.Resolved.CrookedLoops
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Tactic

/-!
# A criterion for nested subcontinua

Let `X` be a compact Hausdorff space such that every continuous function with values between
`-1 / 2` and `3 / 2` is at distance less than `1 / 6` from a crooked function. Then of two
subcontinua of `X` which meet, one contains the other.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.ConvexPieces

open CrookedLoops

/-- A connected set on which the function is at most `2 / 3` does not leave the first sheet. -/
theorem mem_first_sheet {X : Type*} [TopologicalSpace X] {A : Fin 3 → Set X} {v : X → ℝ}
    (hA : ∀ i, IsClosed (A i)) (hcov : ∀ x, ∃ i, x ∈ A i)
    (h01 : ∀ x ∈ A 0, x ∈ A 1 → 2 / 3 < v x) (h02 : ∀ x ∈ A 0, x ∉ A 2) {K : Set X}
    (hK : IsPreconnected K) (hv : ∀ x ∈ K, v x ≤ 2 / 3) {a c : X} (ha : a ∈ K) (hc : c ∈ K)
    (ha0 : a ∈ A 0) : c ∈ A 0 := by
  by_contra hc0
  have h : ∀ x, x ∈ A 0 ∨ x ∈ A 1 ∪ A 2 := fun x ↦ by
    obtain ⟨j, hj⟩ := hcov x
    fin_cases j
    exacts [.inl hj, .inr (.inl hj), .inr (.inr hj)]
  obtain ⟨x, hxK, hx0, hx⟩ := isPreconnected_closed_iff.1 hK (A 0) (A 1 ∪ A 2) (hA 0)
    ((hA 1).union (hA 2)) (fun x _ ↦ h x) ⟨a, ha, ha0⟩ ⟨c, hc, (h c).resolve_left hc0⟩
  rcases hx with hx | hx
  · exact absurd (h01 x hx0 hx) (not_lt.2 (hv x hxK))
  · exact h02 x hx0 hx

/-- If the functions with values between `-1 / 2` and `3 / 2` can be approximated by crooked
functions, then subcontinua which meet are nested. -/
theorem nested_of_crooked {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (h : ∀ w : C(X, ℝ), (∀ x, -(1 / 2) ≤ w x ∧ w x ≤ 3 / 2) →
      ∃ v : X → ℝ, Crooked v ∧ ∀ x, |v x - w x| < 1 / 6) : HasNestedSubcontinua X := by
  intro K L hK hKc hL hLc ⟨c, hcK, hcL⟩
  by_contra! hcon
  obtain ⟨⟨a, haK, haL⟩, ⟨b, hbL, hbK⟩⟩ := hcon.imp not_subset.1 not_subset.1
  obtain ⟨f₁, h1a, h1L, h1I⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_singleton (x := a)) hL.isClosed (disjoint_singleton_left.2 haL)
  obtain ⟨f₂, h2K, h2b, h2I⟩ := exists_continuous_zero_one_of_isClosed hK.isClosed
    (isClosed_singleton (x := b)) (disjoint_singleton_right.2 hbK)
  have e1 : f₁ a = 0 := h1a rfl
  have e2 : ∀ x ∈ L, f₁ x = 1 := fun x hx ↦ h1L hx
  have e3 : f₂ b = 1 := h2b rfl
  have e4 : ∀ x ∈ K, f₂ x = 0 := fun x hx ↦ h2K hx
  let w : C(X, ℝ) := ⟨fun x ↦ f₁ x + f₂ x - 1 / 2, by fun_prop⟩
  have hwe : ∀ x, w x = f₁ x + f₂ x - 1 / 2 := fun _ ↦ rfl
  obtain ⟨v, ⟨A, hA, hcov, hA0, hA1, hA2, hA01, hA12, hA02⟩, hw⟩ := h w fun x ↦ by
    rw [hwe]
    constructor <;> linarith [(h1I x).1, (h1I x).2, (h2I x).1, (h2I x).2]
  have hw' : ∀ x, w x - 1 / 6 < v x ∧ v x < w x + 1 / 6 := fun x ↦ by
    have := abs_lt.1 (hw x)
    constructor <;> linarith
  have ha0 : a ∈ A 0 := by
    have hva : v a ≤ 0 := by
      have := (hw' a).2
      rw [hwe, e1, e4 a haK] at this
      linarith
    obtain ⟨j, hj⟩ := hcov a
    fin_cases j
    exacts [hj, absurd (hA1 a hj).1 (not_lt.2 hva), absurd (hA2 a hj) (not_lt.2 hva)]
  have hb2 : b ∈ A 2 := by
    have hvb : 1 ≤ v b := by
      have := (hw' b).1
      rw [hwe, e3, e2 b hbL] at this
      linarith
    obtain ⟨j, hj⟩ := hcov b
    fin_cases j
    exacts [absurd (hA0 b hj) (not_lt.2 hvb), absurd (hA1 b hj).2 (not_lt.2 hvb), hj]
  have hc0 : c ∈ A 0 := mem_first_sheet hA hcov hA01 hA02 hKc (fun x hx ↦ by
    have := (hw' x).2
    rw [hwe, e4 x hx] at this
    linarith [(h1I x).2]) haK hcK ha0
  have hc2 : c ∈ A (Equiv.swap 0 2 0) := mem_first_sheet (A := fun i ↦ A (Equiv.swap 0 2 i))
    (v := fun x ↦ 1 - v x) (fun i ↦ hA _) (fun x ↦ by
      obtain ⟨j, hj⟩ := hcov x
      exact ⟨Equiv.swap 0 2 j, by rwa [Equiv.swap_apply_self]⟩)
    (fun x (h0 : x ∈ A 2) (h1 : x ∈ A 1) ↦ by linarith [hA12 x h1 h0])
    (fun x (h0 : x ∈ A 2) (h2 : x ∈ A 0) ↦ hA02 x h2 h0) hLc (fun x hx ↦ by
      have := (hw' x).1
      rw [hwe, e2 x hx] at this
      linarith [(h2I x).1]) hbL hcL hb2
  exact hA02 c hc0 hc2

end TopologyByExample.OpenProblems.Resolved.ConvexPieces
