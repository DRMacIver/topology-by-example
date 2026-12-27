/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.GoodMaps
import TopologyByExample.OpenProblems.Resolved.WordMaps
import Mathlib.Tactic

/-!
# Crooked maps of the circle

A real function `v` is called crooked if its domain is the union of three closed sets `X₀`, `X₁`,
`X₂` such that `v` is at most `0` only on `X₀` and at least `1` only on `X₂`, the sets `X₀` and `X₂`
are disjoint, `v > 2 / 3` on `X₀ ∩ X₁`, and `v < 1 / 3` on `X₁ ∩ X₂`. So whenever the function goes
from `0` to `1`, it first comes close to `1`, then goes back until it is close to `0`, and only then
reaches `1`. We show that each real function `v` on the circle becomes crooked after composition
with a map of the circle of degree one: we run around the circle, and each time before the function
reaches the other extreme value we go back to the last place where it was close to the old one.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.CrookedLoops

open GoodMaps

/-- The function first comes close to the other extreme value and then goes back, each time before
it reaches this value. -/
@[expose] public def Crooked {X : Type*} [TopologicalSpace X] (v : X → ℝ) : Prop :=
  ∃ A : Fin 3 → Set X, (∀ i, IsClosed (A i)) ∧ (∀ x, ∃ i, x ∈ A i) ∧
    (∀ x ∈ A 0, v x < 1) ∧ (∀ x ∈ A 1, 0 < v x ∧ v x < 1) ∧ (∀ x ∈ A 2, 0 < v x) ∧
    (∀ x ∈ A 0, x ∈ A 1 → 2 / 3 < v x) ∧ (∀ x ∈ A 1, x ∈ A 2 → v x < 1 / 3) ∧ ∀ x ∈ A 0, x ∉ A 2

/-- The values which are allowed on the three sheets. -/
def Sheet : Fin 3 → ℝ → Prop := ![fun x ↦ x < 1, fun x ↦ 0 < x ∧ x < 1, fun x ↦ 0 < x]

/-- The values at which one may change from one sheet to another. -/
def Join (i j : Fin 3) (x : ℝ) : Prop :=
  i = j ∨ ((i = 0 ∧ j = 1 ∨ i = 1 ∧ j = 0) ∧ 2 / 3 < x) ∨
    ((i = 1 ∧ j = 2 ∨ i = 2 ∧ j = 1) ∧ x < 1 / 3)

theorem Join.symm {i j : Fin 3} {x : ℝ} (h : Join i j x) : Join j i x := by
  rcases h with rfl | ⟨h, h'⟩ | ⟨h, h'⟩
  · exact .inl rfl
  · exact .inr (.inl ⟨h.symm.imp And.symm And.symm, h'⟩)
  · exact .inr (.inr ⟨h.symm.imp And.symm And.symm, h'⟩)

/-- A path on the line from `s` to `t` together with a choice of sheets, which ends on the sheet
`j`. -/
def Route (v : ℝ → ℝ) (s t : ℝ) (j : Fin 3) : Prop :=
  ∃ (L : ℝ) (γ : ℝ → ℝ) (A : Fin 3 → Set ℝ), 0 < L ∧ Continuous γ ∧ γ 0 = s ∧ γ L = t ∧
    (∀ i, IsClosed (A i)) ∧ (∀ i, A i ⊆ Icc 0 L) ∧ (∀ r ∈ Icc 0 L, ∃ i, r ∈ A i) ∧
    (∀ i, L ∈ A i → i = j) ∧ (∀ i, ∀ r ∈ A i, Sheet i (v (γ r))) ∧
    ∀ i k, ∀ r ∈ A i, r ∈ A k → Join i k (v (γ r))

theorem Route.refl {v : ℝ → ℝ} {t : ℝ} {j : Fin 3} (h : Sheet j (v t)) : Route v t t j := by
  classical
  refine ⟨1, fun _ ↦ t, fun i ↦ if i = j then Icc 0 1 else ∅, one_pos, continuous_const, rfl, rfl,
    fun i ↦ ?_, fun i ↦ ?_, fun r hr ↦ ⟨j, by simpa using hr⟩, fun i hi ↦ ?_, fun i r hr ↦ ?_,
    fun i k r hr hr' ↦ ?_⟩
  · beta_reduce
    split_ifs
    exacts [isClosed_Icc, isClosed_empty]
  · beta_reduce
    split_ifs
    exacts [Subset.rfl, empty_subset _]
  · by_contra hij
    simp [hij] at hi
  · by_cases hij : i = j
    · rwa [hij]
    · simp [hij] at hr
  · by_cases hij : i = j
    · by_cases hkj : k = j
      · exact .inl (hij.trans hkj.symm)
      · simp [hkj] at hr'
    · simp [hij] at hr

/-- A route can be continued by a segment on one sheet. -/
theorem Route.step {v : ℝ → ℝ} {s t u : ℝ} {j i : Fin 3} (h : Route v s t j)
    (hi : ∀ r ∈ uIcc t u, Sheet i (v r)) (hj : Join j i (v t)) : Route v s u i := by
  classical
  obtain ⟨L, γ, A, hL, hγ, h0, hLt, hA, hAL, hcov, hend, hsh, hjoin⟩ := h
  let γ' : ℝ → ℝ := fun r ↦ γ (min r L) + max 0 (r - L) * (u - t)
  have h1 : ∀ r ≤ L, γ' r = γ r := fun r hr ↦ by
    change γ (min r L) + max 0 (r - L) * (u - t) = _
    rw [min_eq_left hr, max_eq_left (by linarith), zero_mul, add_zero]
  have h2 : ∀ r, L ≤ r → γ' r = t + (r - L) * (u - t) := fun r hr ↦ by
    change γ (min r L) + max 0 (r - L) * (u - t) = _
    rw [min_eq_right hr, max_eq_right (by linarith), hLt]
  have h3 : ∀ r ∈ Icc L (L + 1), γ' r ∈ uIcc t u := fun r hr ↦ by
    rw [h2 r hr.1]
    have h4 : 0 ≤ r - L := by linarith [hr.1]
    have h5 : r - L ≤ 1 := by linarith [hr.2]
    rcases le_total t u with h | h
    · rw [uIcc_of_le h]
      constructor <;> nlinarith
    · rw [uIcc_of_ge h]
      constructor <;> nlinarith
  let A' : Fin 3 → Set ℝ := fun k ↦ A k ∪ if k = i then Icc L (L + 1) else ∅
  have hA' : ∀ k r, r ∈ A' k → r ∈ A k ∨ (k = i ∧ r ∈ Icc L (L + 1)) := fun k r hr ↦ by
    rcases hr with hr | hr
    · exact .inl hr
    · by_cases hk : k = i
      · exact .inr ⟨hk, by simpa [hk] using hr⟩
      · simp [hk] at hr
  have hmix : ∀ k r, r ∈ A k → r ∈ Icc L (L + 1) → Join k i (v (γ' r)) := fun k r hr hr' ↦ by
    have h4 : r = L := le_antisymm (hAL k hr).2 hr'.1
    subst h4
    rw [h1 r le_rfl, hLt, hend k hr]
    exact hj
  refine ⟨L + 1, γ', A', by linarith, by fun_prop, (h1 0 hL.le).trans h0, ?_, fun k ↦ ?_,
    fun k r hr ↦ ?_, fun r hr ↦ ?_, fun k hk ↦ ?_, fun k r hr ↦ ?_, fun k l r hr hr' ↦ ?_⟩
  · rw [h2 _ (by linarith)]
    ring
  · refine (hA k).union ?_
    split_ifs
    exacts [isClosed_Icc, isClosed_empty]
  · rcases hA' k r hr with h | ⟨-, h⟩
    · exact ⟨(hAL k h).1, by linarith [(hAL k h).2]⟩
    · exact ⟨by linarith [h.1], h.2⟩
  · rcases le_total r L with h | h
    · obtain ⟨k, hk⟩ := hcov r ⟨hr.1, h⟩
      exact ⟨k, .inl hk⟩
    · exact ⟨i, .inr (by simpa using ⟨h, hr.2⟩)⟩
  · rcases hA' k _ hk with h | ⟨h, -⟩
    · linarith [(hAL k h).2]
    · exact h
  · rcases hA' k r hr with h | ⟨rfl, h⟩
    · rw [h1 r (hAL k h).2]
      exact hsh k r h
    · exact hi _ (h3 r h)
  · rcases hA' k r hr with h | ⟨rfl, h⟩ <;> rcases hA' l r hr' with h' | ⟨rfl, h'⟩
    · rw [h1 r (hAL k h).2]
      exact hjoin k l r h h'
    · exact hmix k r h h'
    · exact (hmix l r h' h).symm
    · exact .inl rfl

/-- The last place at which a function has a given value. -/
theorem exists_last {v : ℝ → ℝ} (hv : Continuous v) {q t c : ℝ} (hqt : q ≤ t) (hq : v q ≤ c)
    (ht : c ≤ v t) : ∃ p, q ≤ p ∧ p ≤ t ∧ v p = c ∧ ∀ r ∈ Icc p t, c ≤ v r := by
  let S : Set ℝ := Icc q t ∩ {r | v r ≤ c}
  have hS : IsCompact S := isCompact_Icc.inter_right (isClosed_le hv continuous_const)
  obtain ⟨p, ⟨⟨hp1, hp2⟩, hp3⟩, hp⟩ := hS.exists_isGreatest ⟨q, ⟨le_rfl, hqt⟩, hq⟩
  have h1 : ∀ r ∈ Icc p t, p < r → c < v r := fun r hr hpr ↦ by
    by_contra! h
    exact absurd (hp ⟨⟨hp1.trans hr.1, hr.2⟩, h⟩) (not_le.2 hpr)
  have h2 : v p = c := by
    refine le_antisymm hp3 ?_
    by_contra! h
    obtain ⟨r, hr, hrc⟩ := intermediate_value_Icc hp2 hv.continuousOn ⟨h.le, ht⟩
    rcases hr.1.eq_or_lt with h3 | h3
    · rw [← h3] at hrc
      linarith
    · linarith [h1 r hr h3]
  refine ⟨p, hp1, hp2, h2, fun r hr ↦ ?_⟩
  rcases hr.1.eq_or_lt with h3 | h3
  · rw [← h3, h2]
  · exact (h1 r hr h3).le

/-- A route on the first sheet, after a place where the function is close to `0`. -/
def Low (v : ℝ → ℝ) (s t : ℝ) : Prop :=
  Route v s t 0 ∧ ∃ q ≤ t, v q ≤ 1 / 4 ∧ ∀ r ∈ Icc q t, v r < 1

/-- A route on the last sheet, after a place where the function is close to `1`. -/
def High (v : ℝ → ℝ) (s t : ℝ) : Prop :=
  Route v s t 2 ∧ ∃ q ≤ t, 3 / 4 ≤ v q ∧ ∀ r ∈ Icc q t, 0 < v r

theorem Low.high {v : ℝ → ℝ} (hv : Continuous v) {s t : ℝ} (h : Low v s t) (ht : 3 / 4 < v t) :
    High v s t := by
  obtain ⟨hR, q, hqt, hq, h1⟩ := h
  obtain ⟨p, hqp, hpt, hp, h2⟩ := exists_last hv hqt hq (by linarith : (1 / 4 : ℝ) ≤ v t)
  have h3 : Route v s p 1 := hR.step (i := 1) (by
    rw [uIcc_of_ge hpt]
    exact fun r hr ↦ ⟨by linarith [h2 r hr], h1 r ⟨hqp.trans hr.1, hr.2⟩⟩)
    (.inr (.inl ⟨.inl ⟨rfl, rfl⟩, by linarith⟩))
  refine ⟨h3.step (i := 2) (by
    rw [uIcc_of_le hpt]
    exact fun r hr ↦ show 0 < v r by linarith [h2 r hr])
    (.inr (.inr ⟨.inl ⟨rfl, rfl⟩, by linarith⟩)), t, le_rfl, ht.le, fun r hr ↦ ?_⟩
  rw [le_antisymm hr.2 hr.1]
  linarith

theorem High.low {v : ℝ → ℝ} (hv : Continuous v) {s t : ℝ} (h : High v s t) (ht : v t < 1 / 4) :
    Low v s t := by
  obtain ⟨hR, q, hqt, hq, h1⟩ := h
  obtain ⟨p, hqp, hpt, hp, h2⟩ := exists_last (v := fun r ↦ -v r) hv.neg hqt (c := -(3 / 4))
    (by linarith) (by linarith)
  have h3 : Route v s p 1 := hR.step (i := 1) (by
    rw [uIcc_of_ge hpt]
    exact fun r hr ↦ ⟨h1 r ⟨hqp.trans hr.1, hr.2⟩, by linarith [h2 r hr]⟩)
    (.inr (.inr ⟨.inr ⟨rfl, rfl⟩, by linarith⟩))
  refine ⟨h3.step (i := 0) (by
    rw [uIcc_of_le hpt]
    exact fun r hr ↦ show v r < 1 by linarith [h2 r hr])
    (.inr (.inl ⟨.inr ⟨rfl, rfl⟩, by linarith⟩)), t, le_rfl, ht.le, fun r hr ↦ ?_⟩
  rw [le_antisymm hr.2 hr.1]
  linarith

theorem Low.extend {v : ℝ → ℝ} {s t u : ℝ} (h : Low v s t) (htu : t ≤ u)
    (h1 : ∀ r ∈ Icc t u, v r < 1) : Low v s u := by
  obtain ⟨hR, q, hqt, hq, h2⟩ := h
  refine ⟨hR.step (by rw [uIcc_of_le htu]; exact h1) (.inl rfl), q, hqt.trans htu, hq,
    fun r hr ↦ ?_⟩
  rcases le_total r t with h | h
  exacts [h2 r ⟨hr.1, h⟩, h1 r ⟨h, hr.2⟩]

theorem High.extend {v : ℝ → ℝ} {s t u : ℝ} (h : High v s t) (htu : t ≤ u)
    (h1 : ∀ r ∈ Icc t u, 0 < v r) : High v s u := by
  obtain ⟨hR, q, hqt, hq, h2⟩ := h
  refine ⟨hR.step (by rw [uIcc_of_le htu]; exact h1) (.inl rfl), q, hqt.trans htu, hq,
    fun r hr ↦ ?_⟩
  rcases le_total r t with h | h
  exacts [h2 r ⟨hr.1, h⟩, h1 r ⟨h, hr.2⟩]

/-- One can go on by a short distance. -/
theorem low_or_high {v : ℝ → ℝ} (hv : Continuous v) {s t u : ℝ} (htu : t ≤ u)
    (hosc : ∀ r ∈ Icc t u, |v r - v t| < 1 / 4) (h : Low v s t ∨ High v s t) :
    Low v s u ∨ High v s u := by
  rcases h with h | h
  · by_cases h1 : ∀ r ∈ Icc t u, v r < 1
    · exact .inl (h.extend htu h1)
    push Not at h1
    obtain ⟨r, hr, hr1⟩ := h1
    have h2 : 3 / 4 < v t := by linarith [(abs_lt.1 (hosc r hr)).2]
    exact .inr ((h.high hv h2).extend htu fun r hr ↦ by linarith [(abs_lt.1 (hosc r hr)).1])
  · by_cases h1 : ∀ r ∈ Icc t u, 0 < v r
    · exact .inr (h.extend htu h1)
    push Not at h1
    obtain ⟨r, hr, hr1⟩ := h1
    have h2 : v t < 1 / 4 := by linarith [(abs_lt.1 (hosc r hr)).1]
    exact .inl ((h.low hv h2).extend htu fun r hr ↦ by linarith [(abs_lt.1 (hosc r hr)).2])

/-- There is a closed route around the circle. -/
theorem exists_route {v : ℝ → ℝ} (hv : Continuous v) {s : ℝ} (hs : v s ≤ 0) (h1 : v (s + 1) ≤ 0) :
    Route v s (s + 1) 0 := by
  obtain ⟨δ, hδ, h2⟩ := Metric.uniformContinuousOn_iff.1
    (isCompact_Icc.uniformContinuousOn_of_continuous (s := Icc s (s + 1)) hv.continuousOn)
    (1 / 4) (by norm_num)
  obtain ⟨m, hm⟩ := exists_nat_gt (1 / δ)
  have hm0 : (0 : ℝ) < m := (by positivity : 0 < 1 / δ).trans hm
  have hmδ : 1 / (m : ℝ) < δ := by
    rw [div_lt_iff₀ hδ] at hm
    rw [div_lt_iff₀ hm0]
    linarith
  have key : ∀ n : ℕ, n ≤ m → Low v s (s + n / m) ∨ High v s (s + n / m) := fun n ↦ by
    induction n with
    | zero =>
      intro _
      rw [Nat.cast_zero, zero_div, add_zero]
      refine .inl ⟨.refl (show v s < 1 by linarith), s, le_rfl, by linarith, fun r hr ↦ ?_⟩
      rw [le_antisymm hr.2 hr.1]
      linarith
    | succ n ih =>
      intro hn
      have h3 : ((n + 1 : ℕ) : ℝ) / m = n / m + 1 / m := by push_cast; ring
      have h4 : (0 : ℝ) ≤ n / m := by positivity
      have h5 : ((n + 1 : ℕ) : ℝ) / m ≤ 1 := (div_le_one hm0).2 (by exact_mod_cast hn)
      have h6 : 0 < 1 / (m : ℝ) := by positivity
      refine low_or_high hv (by linarith) (fun r hr ↦ ?_) (ih (by omega))
      refine h2 r ⟨by linarith [hr.1], by linarith [hr.2]⟩ _ ⟨by linarith, by linarith⟩ ?_
      rw [Real.dist_eq, abs_of_nonneg (by linarith [hr.1])]
      linarith [hr.2]
  have h3 := key m le_rfl
  rw [div_self hm0.ne'] at h3
  rcases h3 with h | ⟨-, q, hq, -, h⟩
  · exact h.1
  · linarith [h (s + 1) ⟨hq, le_rfl⟩]

/-- Each real function on the circle becomes crooked after a map of degree one. -/
public theorem exists_crooked {V : Circle → ℝ} (hV : Continuous V) :
    ∃ h : Circle → Circle, DegOne h ∧ Crooked (V ∘ h) := by
  have hid : DegOne id := ⟨fun _ ↦ 0, continuous_const, fun z ↦ by simp⟩
  by_cases h1 : ∀ z, V z < 1
  · exact ⟨id, hid, ![univ, ∅, ∅], fun i ↦ by fin_cases i <;> simp, fun x ↦ ⟨0, mem_univ x⟩,
      fun x _ ↦ h1 x, by simp, by simp, by simp, by simp, by simp⟩
  by_cases h2 : ∀ z, 0 < V z
  · exact ⟨id, hid, ![∅, ∅, univ], fun i ↦ by fin_cases i <;> simp, fun x ↦ ⟨2, mem_univ x⟩,
      by simp, by simp, fun x _ ↦ h2 x, by simp, by simp, by simp⟩
  push Not at h2
  obtain ⟨z₀, hz₀⟩ := h2
  obtain ⟨s, -, -, rfl⟩ := exists_wrap one_pos z₀ 0
  let v : ℝ → ℝ := fun t ↦ V (wrap 1 t)
  have hv : Continuous v := by fun_prop
  obtain ⟨L, γ, A, hL, hγ, h0, hLt, hA, hAL, hcov, -, hsh, hjoin⟩ :=
      exists_route hv (s := s) hz₀ (by
    change V (wrap 1 (s + 1)) ≤ 0
    rwa [wrap_add one_ne_zero])
  obtain ⟨p, hp, hp1⟩ := exists_descend hL (q := fun r ↦ 2 * Real.pi * (γ r - r / L)) (by fun_prop)
    (by rw [h0, hLt, div_self hL.ne']; ring)
  let h : Circle → Circle := fun z ↦ z * Circle.exp (p z)
  have hh : ∀ r ∈ Icc 0 L, h (wrap L r) = wrap 1 (γ r) := fun r hr ↦ by
    change wrap L r * Circle.exp (p (wrap L r)) = _
    rw [hp1 r hr]
    unfold wrap
    rw [← Circle.exp_add]
    congr 1
    ring
  have hends : ∀ i k r r', r ∈ A i → r' ∈ A k → wrap L r = wrap L r' → i ≠ k → r = r' := by
    intro i k r r' hr hr' hw hik
    obtain ⟨m, hm⟩ := (wrap_eq_iff hL.ne').1 hw
    have h3 := hAL i hr
    have h4 := hAL k hr'
    by_contra hne
    have h5 : ∀ t ∈ Icc 0 L, t = 0 ∨ t = L → ∀ l, t ∈ A l → l = 0 := fun t _ ht l hl ↦ by
      have h6 : v (γ t) ≤ 0 := by
        rcases ht with rfl | rfl
        · rw [h0]; exact hz₀
        · rw [hLt]
          change V (wrap 1 (s + 1)) ≤ 0
          rwa [wrap_add one_ne_zero]
      have h7 := hsh l t hl
      fin_cases l
      · rfl
      · exact absurd h7.1 (not_lt.2 h6)
      · exact absurd h7 (not_lt.2 h6)
    have h6 : m = 1 ∨ m = -1 := by
      have h7 : (m : ℝ) ≤ 1 := by
        by_contra! h7
        nlinarith [h3.2, h4.1]
      have h8 : (-1 : ℝ) ≤ m := by
        by_contra! h8
        nlinarith [h3.1, h4.2]
      have h9 : m ≤ 1 := by exact_mod_cast h7
      have h10 : -1 ≤ m := by exact_mod_cast h8
      have h11 : m ≠ 0 := by
        rintro rfl
        exact hne (by simpa using hm)
      omega
    have h7 : (r = 0 ∨ r = L) ∧ (r' = 0 ∨ r' = L) := by
      rcases h6 with rfl | rfl <;> push_cast at hm
      · exact ⟨.inr (by linarith [h3.2, h4.1]), .inl (by linarith [h3.2, h4.1])⟩
      · exact ⟨.inl (by linarith [h3.1, h4.2]), .inr (by linarith [h3.1, h4.2])⟩
    exact hik ((h5 r h3 h7.1 i hr).trans (h5 r' h4 h7.2 k hr').symm)
  have hVh : ∀ r ∈ Icc 0 L, (V ∘ h) (wrap L r) = v (γ r) := fun r hr ↦ by
    rw [comp_apply, hh r hr]
  refine ⟨h, ⟨p, hp, fun z ↦ rfl⟩, fun i ↦ wrap L '' A i, fun i ↦ ?_, fun z ↦ ?_, ?_, ?_, ?_, ?_,
    ?_, ?_⟩
  · exact ((isCompact_Icc.of_isClosed_subset (hA i) (hAL i)).image (continuous_wrap L)).isClosed
  · obtain ⟨r, hr0, hrL, rfl⟩ := exists_wrap hL z 0
    obtain ⟨i, hi⟩ := hcov r ⟨hr0, by linarith⟩
    exact ⟨i, r, hi, rfl⟩
  · rintro _ ⟨r, hr, rfl⟩
    rw [hVh r (hAL 0 hr)]
    exact hsh 0 r hr
  · rintro _ ⟨r, hr, rfl⟩
    rw [hVh r (hAL 1 hr)]
    exact hsh 1 r hr
  · rintro _ ⟨r, hr, rfl⟩
    rw [hVh r (hAL 2 hr)]
    exact hsh 2 r hr
  · rintro _ ⟨r, hr, rfl⟩ ⟨r', hr', hrr⟩
    obtain rfl := hends 1 0 r' r hr' hr hrr (by decide)
    rw [hVh r' (hAL 0 hr)]
    rcases hjoin 0 1 r' hr hr' with h | ⟨-, h⟩ | ⟨h, -⟩
    · exact absurd h (by decide)
    · exact h
    · exact absurd h (by decide)
  · rintro _ ⟨r, hr, rfl⟩ ⟨r', hr', hrr⟩
    obtain rfl := hends 2 1 r' r hr' hr hrr (by decide)
    rw [hVh r' (hAL 1 hr)]
    rcases hjoin 1 2 r' hr hr' with h | ⟨h, -⟩ | ⟨-, h⟩
    · exact absurd h (by decide)
    · exact absurd h (by decide)
    · exact h
  · rintro _ ⟨r, hr, rfl⟩ ⟨r', hr', hrr⟩
    obtain rfl := hends 2 0 r' r hr' hr hrr (by decide)
    rcases hjoin 0 2 r' hr hr' with h | ⟨h, -⟩ | ⟨h, -⟩ <;> exact absurd h (by decide)

end TopologyByExample.OpenProblems.Resolved.CrookedLoops
