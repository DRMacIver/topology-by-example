/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.OpenProblems.Resolved.ZigzagSpace
import Mathlib.Tactic

/-!
# A uniformly pathwise connected continuum that is not uniformly arcwise connected

In the zigzag space of `ZigzagSpace` every point is joined to `(0,0,0)` by a Lipschitz path with
constant `8`. So any two points are joined by Lipschitz paths with constant `32` through any third
point, and these paths form a uniform family. On the other hand an arc from `(0,0,0)` to `(1,0,0)`
through the point `P n (1/8) 0` stays in the `n`-th piece, and the height in the planar graph takes
all values between `0` and `2n` along the arc. At heights which are not even the graph has only one
point, so the arc runs through these points in the order of their heights, and it oscillates `n`
times between two fixed levels. Hence no family of arcs which contains such arcs for all `n` is
uniform.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.UniformArcs

open ZigzagSpace HoustonAndNadlerContinua

private theorem P_zero (n : ℕ) (r : ℝ) : P n 0 r = 0 := by simp [P, w]

private theorem P_one (n : ℕ) (r : ℝ) : P n 1 r = (1, 0, 0) := by simp [P, w]

private theorem zero_mem : (0 : ℝ × ℝ × ℝ) ∈ Z := Or.inl ⟨0, ⟨le_rfl, zero_le_one⟩, rfl⟩

private theorem one_mem : ((1, 0, 0) : ℝ × ℝ × ℝ) ∈ Z := Or.inl ⟨1, ⟨zero_le_one, le_rfl⟩, rfl⟩

private theorem w_pos {u : ℝ} (h0 : 0 < u) (h1 : u < 1) : 0 < w u := mul_pos h0 (by linarith)

private theorem mem_Icc_of_mem {x : ℝ × ℝ × ℝ} (h : x ∈ Z) : x.1 ∈ Icc (0 : ℝ) 1 := by
  rcases h with ⟨u, hu, rfl⟩ | h
  · exact hu
  · obtain ⟨n, u, r, hG, rfl⟩ := mem_iUnion.1 h
    exact hG.mem

private theorem eq_of_first {x : ℝ × ℝ × ℝ} (h : x ∈ Z) :
    (x.1 = 0 → x = 0) ∧ (x.1 = 1 → x = (1, 0, 0)) := by
  rcases h with ⟨u, hu, rfl⟩ | h
  · exact ⟨fun h ↦ by simp only at h; rw [h]; rfl, fun h ↦ by simp only at h; rw [h]⟩
  · obtain ⟨n, u, r, hG, rfl⟩ := mem_iUnion.1 h
    exact ⟨fun h ↦ by rw [show u = 0 from h, P_zero], fun h ↦ by rw [show u = 1 from h, P_one]⟩

/-- The height in the planar graph. -/
private noncomputable def height (n : ℕ) (x : ℝ × ℝ × ℝ) : ℝ := x.2.2 * (n + 1) ^ 2 / w x.1

private theorem height_P {n : ℕ} {u : ℝ} (h0 : 0 < u) (h1 : u < 1) (r : ℝ) :
    height n (P n u r) = r := by
  have := (w_pos h0 h1).ne'
  have h2 : ((n : ℝ) + 1) ≠ 0 := by positivity
  change w u * r / (n + 1) ^ 2 * (n + 1) ^ 2 / w u = r
  field_simp

/-- A connected family of points off the two ends which meets a piece lies in the piece. -/
private theorem stay {f : ℝ → ℝ × ℝ × ℝ} (hf : Continuous f) (hZ : ∀ t ∈ Ioo (0 : ℝ) 1, f t ∈ Z)
    (hu : ∀ t ∈ Ioo (0 : ℝ) 1, 0 < (f t).1 ∧ (f t).1 < 1) {n : ℕ} {t₀ : ℝ}
    (ht₀ : t₀ ∈ Ioo (0 : ℝ) 1) (h₀ : f t₀ ∈ L n) : ∀ t ∈ Ioo (0 : ℝ) 1, f t ∈ L n := by
  have hw : Continuous fun t ↦ w (f t).1 := by unfold w; fun_prop
  have hy : Continuous fun t ↦ (f t).2.1 := by fun_prop
  let U : Set ℝ := {t | w (f t).1 < (f t).2.1 * (n + 3 / 2)} ∩
    {t | (f t).2.1 * (n + 1 / 2) < w (f t).1}
  let V : Set ℝ := {t | (f t).2.1 * (n + 1) ≠ w (f t).1}
  have hU : IsOpen U := (isOpen_lt hw (by fun_prop)).inter (isOpen_lt (by fun_prop) hw)
  have hV : IsOpen V := isOpen_ne_fun (by fun_prop) hw
  have h1 {t} (ht : t ∈ Ioo (0 : ℝ) 1) (h : (f t).2.1 * (n + 1) = w (f t).1) : t ∈ U := by
    have h2 := w_pos (hu t ht).1 (hu t ht).2
    have h3 : 0 < (f t).2.1 := by
      by_contra h3
      have := mul_nonpos_of_nonpos_of_nonneg (not_lt.1 h3) (by positivity : (0 : ℝ) ≤ n + 1)
      linarith
    exact ⟨by change w (f t).1 < _; rw [← h]; nlinarith,
      by change _ < w (f t).1; rw [← h]; nlinarith⟩
  have h2 {t} (ht : t ∈ Ioo (0 : ℝ) 1) (h : t ∈ U) :
      f t ∈ L n ∧ (f t).2.1 * (n + 1) = w (f t).1 := by
    have h3 := w_pos (hu t ht).1 (hu t ht).2
    obtain ⟨h4, h5⟩ := h
    simp only [mem_ofPred_eq] at h4 h5
    rcases hZ t ht with ⟨u, -, h6⟩ | h6
    · rw [h6] at h3 h4
      simp only [zero_mul] at h3 h4
      linarith
    · obtain ⟨m, u, r, hG, h7⟩ := mem_iUnion.1 h6
      rw [h7] at h3 h4 h5
      change w u / (m + 1) * (n + 1 / 2) < w u at h5
      change w u < w u / (m + 1) * (n + 3 / 2) at h4
      change 0 < w u at h3
      have hm : (0 : ℝ) < m + 1 := by positivity
      rw [div_mul_eq_mul_div, div_lt_iff₀ hm] at h5
      rw [div_mul_eq_mul_div, lt_div_iff₀ hm] at h4
      have h8 := lt_of_mul_lt_mul_left h5 h3.le
      have h9 := lt_of_mul_lt_mul_left h4 h3.le
      have h10 : (n : ℝ) < (m + 1 : ℕ) := by push_cast; linarith
      have h11 : (m : ℝ) < (n + 1 : ℕ) := by push_cast; linarith
      have h12 : n < m + 1 := by exact_mod_cast h10
      have h13 : m < n + 1 := by exact_mod_cast h11
      obtain rfl : m = n := by omega
      refine ⟨⟨u, r, hG, h7⟩, ?_⟩
      rw [h7]
      exact div_mul_cancel₀ _ hm.ne'
  have h3 : (f t₀).2.1 * (n + 1) = w (f t₀).1 := by
    obtain ⟨u, r, hG, h⟩ := h₀
    rw [h]
    exact div_mul_cancel₀ _ (by positivity)
  intro t ht
  by_contra hcon
  have h4 : t ∈ V := fun h ↦ hcon (h2 ht (h1 ht h)).1
  obtain ⟨s, hs, hsU, hsV⟩ := isPreconnected_Ioo U V hU hV (fun s hs ↦ by
    by_cases h : (f s).2.1 * (n + 1) = w (f s).1
    · exact Or.inl (h1 hs h)
    · exact Or.inr h) ⟨t₀, ht₀, h1 ht₀ h3⟩ ⟨t, ht, h4⟩
  exact hsV (h2 hs hsU).2

/-- Test heights. -/
private noncomputable def ρ (j : ℕ) : ℝ := if Even j then j + 1 / 3 else j

private theorem ρ_bounds (j : ℕ) : (j : ℝ) ≤ ρ j ∧ ρ j ≤ j + 1 / 3 := by
  unfold ρ; split_ifs <;> constructor <;> linarith

private theorem ρ_pos (j : ℕ) : 0 < ρ j := by
  unfold ρ
  split_ifs with h
  · positivity
  · have : j ≠ 0 := by rintro rfl; exact h Even.zero
    exact_mod_cast Nat.pos_of_ne_zero this

private theorem ρ_not_even (j i : ℕ) : ρ j ≠ 2 * i := by
  intro h
  unfold ρ at h
  split_ifs at h with h1
  · have h2 : ((3 * j + 1 : ℕ) : ℝ) = (6 * i : ℕ) := by push_cast; linarith
    have h3 : 3 * j + 1 = 6 * i := by exact_mod_cast h2
    omega
  · have h2 : j = 2 * i := by exact_mod_cast h
    exact h1 (h2 ▸ even_two_mul i)

private theorem tri_ρ (j : ℕ) : tri (ρ j) = if Even j then 3 / 8 else 3 / 4 := by
  unfold ρ tri
  split_ifs with h
  · obtain ⟨i, rfl⟩ := h
    rw [show Real.pi * (((i + i : ℕ) : ℝ) + 1 / 3) = Real.pi / 3 + i * (2 * Real.pi) by
      push_cast; ring, Real.cos_add_nat_mul_two_pi, Real.cos_pi_div_three]
    norm_num
  · obtain ⟨i, rfl⟩ := Nat.not_even_iff_odd.1 h
    rw [show Real.pi * ((2 * i + 1 : ℕ) : ℝ) = Real.pi + i * (2 * Real.pi) by
      push_cast; ring, Real.cos_add_nat_mul_two_pi, Real.cos_pi]
    norm_num

private theorem tri_ρ_succ (j : ℕ) : |tri (ρ j) - tri (ρ (j + 1))| = 3 / 8 := by
  rw [tri_ρ, tri_ρ]
  by_cases h : Even j
  · rw [ite_eq_left h, ite_eq_right (by rw [Nat.even_add_one]; exact not_not.2 h)]; norm_num
  · rw [ite_eq_right h, ite_eq_left (Nat.even_add_one.2 h)]; norm_num

/-- An arc between the two ends which starts in the `n`-th piece at height zero oscillates `2n`
times. -/
private theorem oscillates {f : ℝ → ℝ × ℝ × ℝ} (hf : Continuous f)
    (hZ : ∀ t ∈ Icc (0 : ℝ) 1, f t ∈ Z) (h0 : f 0 = 0) (h1 : f 1 = (1, 0, 0))
    (hinj : InjOn f (Icc 0 1)) {n : ℕ} {t₀ : ℝ} (ht₀ : t₀ ∈ Icc (0 : ℝ) 1)
    (h₀ : f t₀ = P n (1 / 8) 0) :
    ∃ s : ℕ → ℝ, (∀ j < 2 * n, s j ∈ Ioo (0 : ℝ) 1 ∧ (f (s j)).1 = tri (ρ j)) ∧
      ∀ j, j + 1 < 2 * n → s j < s (j + 1) := by
  have h01 : (0 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨le_rfl, zero_le_one⟩
  have h11 : (1 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨zero_le_one, le_rfl⟩
  have hu : ∀ t ∈ Ioo (0 : ℝ) 1, 0 < (f t).1 ∧ (f t).1 < 1 := by
    intro t ht
    have ht' := Ioo_subset_Icc_self ht
    have h2 := mem_Icc_of_mem (hZ t ht')
    refine ⟨lt_of_le_of_ne h2.1 fun h ↦ ?_, lt_of_le_of_ne h2.2 fun h ↦ ?_⟩
    · exact ht.1.ne (hinj h01 ht' (h0.trans ((eq_of_first (hZ t ht')).1 h.symm).symm))
    · exact ht.2.ne (hinj ht' h11 (((eq_of_first (hZ t ht')).2 h).trans h1.symm))
  have ht₀' : t₀ ∈ Ioo (0 : ℝ) 1 := by
    refine ⟨lt_of_le_of_ne ht₀.1 ?_, lt_of_le_of_ne ht₀.2 ?_⟩
    · rintro rfl
      have := congrArg Prod.fst (h0.symm.trans h₀)
      change (0 : ℝ) = 1 / 8 at this
      norm_num at this
    · rintro rfl
      have := congrArg Prod.fst (h1.symm.trans h₀)
      change (1 : ℝ) = 1 / 8 at this
      norm_num at this
  have hG0 : G n (1 / 8) 0 :=
    ⟨le_rfl, by positivity, Or.inr (Or.inl ⟨by norm_num, by norm_num, 0, by simp⟩)⟩
  have hL := stay hf (fun t ht ↦ hZ t (Ioo_subset_Icc_self ht)) hu ht₀' ⟨_, _, hG0, h₀⟩
  have hrep : ∀ t ∈ Ioo (0 : ℝ) 1, G n (f t).1 (height n (f t)) ∧
      f t = P n (f t).1 (height n (f t)) := by
    intro t ht
    obtain ⟨u, r, hG, h⟩ := hL t ht
    have h2 := hu t ht
    rw [h] at h2 ⊢
    change 0 < u ∧ u < 1 at h2
    rw [height_P h2.1 h2.2]
    exact ⟨hG, rfl⟩
  have hR : ContinuousOn (fun t ↦ height n (f t)) (Ioo 0 1) := by
    refine ContinuousOn.div (by fun_prop) ?_ fun t ht ↦ (w_pos (hu t ht).1 (hu t ht).2).ne'
    unfold w; fun_prop
  -- near the right end the height is `2n`
  obtain ⟨t₁, ht₁, ht₁', hr₁⟩ : ∃ t₁, t₀ < t₁ ∧ t₁ < 1 ∧ height n (f t₁) = 2 * n := by
    have h2 : IsOpen {t | 3 / 4 < (f t).1} := isOpen_lt continuous_const (by fun_prop)
    obtain ⟨ε, hε, hεs⟩ := Metric.isOpen_iff.1 h2 1 (by
      change (3 / 4 : ℝ) < (f 1).1; rw [h1]; norm_num)
    obtain ⟨t₁, h3, h4⟩ := exists_between (max_lt ht₀'.2 (by linarith : 1 - ε < 1))
    have h5 := (le_max_left _ _).trans_lt h3
    have h6 := (le_max_right _ _).trans_lt h3
    refine ⟨t₁, h5, h4, ?_⟩
    have h7 : 3 / 4 < (f t₁).1 := hεs (by
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]; constructor <;> linarith)
    rcases (hrep t₁ ⟨ht₀'.1.trans h5, h4⟩).1.2.2 with h | h | h
    · linarith [(tri_mem (height n (f t₁))).2]
    · linarith [h.2.1]
    · exact h.2.2
  have hr₀ : height n (f t₀) = 0 := by rw [h₀, height_P (by norm_num) (by norm_num)]
  have hIcc {t : ℝ} (ht : t ≤ t₁) : Icc t₀ t ⊆ Ioo 0 1 := fun s hs ↦
    ⟨ht₀'.1.trans_le hs.1, (hs.2.trans ht).trans_lt ht₁'⟩
  -- at height `ρ j` there is only one point of the graph
  have huniq {j : ℕ} {t : ℝ} (ht : t ∈ Ioo (0 : ℝ) 1) (h : height n (f t) = ρ j)
      (hj : ρ j < 2 * n) : f t = P n (tri (ρ j)) (ρ j) := by
    obtain ⟨h2, h3⟩ := hrep t ht
    rw [h] at h2 h3
    rcases h2.2.2 with h4 | ⟨-, -, i, h4⟩ | ⟨-, -, h4⟩
    · rw [h3, ← h4]
    · exact absurd h4 (ρ_not_even j i)
    · exact absurd h4 hj.ne
  have hlt {j : ℕ} (hj : j < 2 * n) : ρ j < 2 * n := by
    have h2 : ((j + 1 : ℕ) : ℝ) ≤ (2 * n : ℕ) := Nat.cast_le.2 hj
    push_cast at h2
    linarith [(ρ_bounds j).2]
  have hs : ∀ j : ℕ, ∃ s, j < 2 * n → s ∈ Icc t₀ t₁ ∧ height n (f s) = ρ j := by
    intro j
    by_cases hj : j < 2 * n
    · obtain ⟨s, hs, h⟩ := intermediate_value_Icc ht₁.le (hR.mono (hIcc le_rfl))
        (show ρ j ∈ Icc (height n (f t₀)) (height n (f t₁)) by
          rw [hr₀, hr₁]; exact ⟨(ρ_pos j).le, (hlt hj).le⟩)
      exact ⟨s, fun _ ↦ ⟨hs, h⟩⟩
    · exact ⟨0, fun h ↦ absurd h hj⟩
  choose s hs using hs
  refine ⟨s, fun j hj ↦ ⟨hIcc le_rfl (hs j hj).1, ?_⟩, fun j hj ↦ ?_⟩
  · rw [huniq (hIcc le_rfl (hs j hj).1) (hs j hj).2 (hlt hj)]; rfl
  · have hj' : j < 2 * n := by omega
    have h2 := (hs _ hj).1
    have h3 : ρ j < ρ (j + 1) := by
      have := (ρ_bounds (j + 1)).1
      push_cast at this
      linarith [(ρ_bounds j).2]
    obtain ⟨τ, hτ, h4⟩ := intermediate_value_Icc h2.1 (hR.mono (hIcc h2.2))
      (show ρ j ∈ Icc (height n (f t₀)) (height n (f (s (j + 1)))) by
        rw [hr₀, (hs _ hj).2]; exact ⟨(ρ_pos j).le, h3.le⟩)
    have h5 : τ = s j := hinj (Ioo_subset_Icc_self (hIcc h2.2 hτ))
      (Ioo_subset_Icc_self (hIcc le_rfl (hs j hj').1))
      ((huniq (hIcc h2.2 hτ) h4 (hlt hj')).trans
        (huniq (hIcc le_rfl (hs j hj').1) (hs j hj').2 (hlt hj')).symm)
    refine lt_of_le_of_ne (h5 ▸ hτ.2) fun h6 ↦ ?_
    have h7 := (hs j hj').2
    rw [h6, (hs _ hj).2] at h7
    exact h3.ne' h7

/-- There is an arc between the two ends which runs through the whole `n`-th piece. -/
private theorem exists_arc {n : ℕ} :
    ∃ f : ℝ → ℝ × ℝ × ℝ, Continuous f ∧ (∀ t ∈ Icc (0 : ℝ) 1, f t ∈ Z) ∧ f 0 = 0 ∧
      f 1 = (1, 0, 0) ∧ InjOn f (Icc 0 1) ∧ ∃ t ∈ Icc (0 : ℝ) 1, f t = P n (1 / 8) 0 := by
  have hn : (0 : ℝ) ≤ 2 * n := by positivity
  let R (τ : ℝ) : ℝ := max 0 (min τ (2 * n))
  let U (τ : ℝ) : ℝ := tri (R τ) + min τ 0 + max (τ - 2 * n) 0
  have hR0 {τ : ℝ} (h : τ ≤ 0) : R τ = 0 := max_eq_left ((min_le_left _ _).trans h)
  have hR1 {τ : ℝ} (h : 0 ≤ τ) (h' : τ ≤ 2 * n) : R τ = τ := by
    simp only [R]; rw [min_eq_left h', max_eq_right h]
  have hR2 {τ : ℝ} (h : 2 * n ≤ τ) : R τ = 2 * n := by
    simp only [R]; rw [min_eq_right h, max_eq_right hn]
  have htri0 : tri 0 = 1 / 4 := by simpa using tri_even 0
  have hU0 {τ : ℝ} (h : τ ≤ 0) : U τ = 1 / 4 + τ := by
    simp only [U]
    rw [hR0 h, min_eq_left h, max_eq_right (by linarith), htri0, add_zero]
  have hU1 {τ : ℝ} (h : 0 ≤ τ) (h' : τ ≤ 2 * n) : U τ = tri τ := by
    simp only [U]
    rw [hR1 h h', min_eq_right h, max_eq_right (by linarith), add_zero, add_zero]
  have hU2 {τ : ℝ} (h : 2 * n ≤ τ) : U τ = 1 / 4 + (τ - 2 * n) := by
    simp only [U]
    rw [hR2 h, min_eq_right (hn.trans h), max_eq_left (by linarith), tri_even, add_zero]
  have hG {τ : ℝ} (h : τ ∈ Icc (-(1 / 4) : ℝ) (2 * n + 3 / 4)) : G n (U τ) (R τ) := by
    rcases le_total τ 0 with h1 | h1
    · rw [hU0 h1, hR0 h1]
      exact ⟨le_rfl, hn, Or.inr (Or.inl ⟨by linarith [h.1], by linarith, 0, by simp⟩)⟩
    rcases le_total τ (2 * n) with h2 | h2
    · rw [hU1 h1 h2, hR1 h1 h2]; exact ⟨h1, h2, Or.inl rfl⟩
    · rw [hU2 h2, hR2 h2]
      exact ⟨hn, le_rfl, Or.inr (Or.inr ⟨by linarith, by linarith [h.2], rfl⟩)⟩
  have hinj : InjOn (fun τ ↦ P n (U τ) (R τ)) (Icc (-(1 / 4) : ℝ) (2 * n + 3 / 4)) := by
    -- the ends are attained once
    have hz {τ} (h : τ ∈ Icc (-(1 / 4) : ℝ) (2 * n + 3 / 4)) (h0 : U τ = 0) : τ = -(1 / 4) := by
      rcases le_total τ 0 with h1 | h1
      · rw [hU0 h1] at h0; linarith
      rcases le_total τ (2 * n) with h2 | h2
      · rw [hU1 h1 h2] at h0; linarith [(tri_mem τ).1]
      · rw [hU2 h2] at h0; linarith
    have ho {τ} (h : τ ∈ Icc (-(1 / 4) : ℝ) (2 * n + 3 / 4)) (h0 : U τ = 1) :
        τ = 2 * n + 3 / 4 := by
      rcases le_total τ 0 with h1 | h1
      · rw [hU0 h1] at h0; linarith
      rcases le_total τ (2 * n) with h2 | h2
      · rw [hU1 h1 h2] at h0; linarith [(tri_mem τ).2]
      · rw [hU2 h2] at h0; linarith
    intro τ hτ σ hσ h
    have h1 : U τ = U σ := congrArg Prod.fst h
    have h2 := (hG hτ).mem
    rcases h2.1.eq_or_lt with h3 | h3
    · rw [hz hτ h3.symm, hz hσ (h1 ▸ h3.symm)]
    rcases h2.2.eq_or_lt with h4 | h4
    · rw [ho hτ h4, ho hσ (h1 ▸ h4)]
    have h5 : R τ = R σ := by
      have h6 := congrArg (height n) h
      simp only at h6
      rwa [height_P h3 h4, height_P (h1 ▸ h3) (h1 ▸ h4)] at h6
    have h6 : min τ 0 + max (τ - 2 * n) 0 = min σ 0 + max (σ - 2 * n) 0 := by
      have h7 : tri (R τ) + min τ 0 + max (τ - 2 * n) 0 =
        tri (R σ) + min σ 0 + max (σ - 2 * n) 0 := h1
      rw [h5] at h7; linarith
    have h7 (τ : ℝ) : τ = R τ + (min τ 0 + max (τ - 2 * n) 0) := by
      rcases le_total τ 0 with h1 | h1
      · rw [hR0 h1, min_eq_left h1, max_eq_right (by linarith)]; ring
      rcases le_total τ (2 * n) with h2 | h2
      · rw [hR1 h1 h2, min_eq_right h1, max_eq_right (by linarith)]; ring
      · rw [hR2 h2, min_eq_right h1, max_eq_left (by linarith)]; ring
    rw [h7 τ, h7 σ, h5, h6]
  let T (t : ℝ) : ℝ := -(1 / 4) + t * (2 * n + 1)
  have hT {t} (ht : t ∈ Icc (0 : ℝ) 1) : T t ∈ Icc (-(1 / 4) : ℝ) (2 * n + 3 / 4) := by
    have h1 : 0 ≤ t * (2 * n + 1) := mul_nonneg ht.1 (by linarith)
    have h2 : t * (2 * n + 1) ≤ 2 * n + 1 := mul_le_of_le_one_left (by linarith) ht.2
    constructor <;> simp only [T] <;> linarith
  have hcR : Continuous R := by simp only [R]; fun_prop
  have hcU : Continuous U := by
    have := continuous_tri.comp hcR
    exact (this.add (by fun_prop)).add (by fun_prop)
  refine ⟨fun t ↦ P n (U (T t)) (R (T t)), ?_, fun t ht ↦ ?_, ?_, ?_, ?_, ?_⟩
  · have hcT : Continuous T := by simp only [T]; fun_prop
    exact (continuous_P n).comp ((hcU.comp hcT).prodMk (hcR.comp hcT))
  · exact Or.inr (mem_iUnion.2 ⟨n, _, _, hG (hT ht), rfl⟩)
  · have : U (T 0) = 0 := by
      have h : T 0 = -(1 / 4) := by simp [T]
      rw [h, hU0 (by norm_num)]; norm_num
    simp only [this, P_zero]
  · have : U (T 1) = 1 := by
      have h : T 1 = 2 * n + 3 / 4 := by simp only [T]; ring
      rw [h, hU2 (by linarith)]; ring
    simp only [this, P_one]
  · intro t ht s hs h
    have h1 := hinj (hT ht) (hT hs) h
    have h2 : t * (2 * n + 1) = s * (2 * n + 1) := by simp only [T] at h1; linarith
    exact mul_right_cancel₀ (by linarith) h2
  · have h1 : (0 : ℝ) < 2 * n + 1 := by linarith
    have h2 : T (1 / 8 / (2 * n + 1)) = -(1 / 8) := by
      simp only [T]; rw [div_mul_cancel₀ _ h1.ne']; norm_num
    refine ⟨1 / 8 / (2 * n + 1), ⟨by positivity, (div_le_one h1).2 (by linarith)⟩, ?_⟩
    simp only [h2]
    rw [hU0 (by norm_num), hR0 (by norm_num)]
    norm_num

/-- The space. -/
private abbrev Space : Type := Z

private theorem isMetricContinuum : IsMetricContinuum Space := by
  have hlink (x : Space) : JoinedIn (univ : Set Space) ⟨0, zero_mem⟩ x := by
    obtain ⟨f, h1, h2, h3, h4⟩ := linked_zero x.property
    have hc : Continuous fun t : unitInterval ↦ (⟨f t, h1 t t.property⟩ : Space) := by
      refine Continuous.subtype_mk ?_ _
      have : LipschitzWith 8 fun t : unitInterval ↦ f t := LipschitzWith.of_dist_le_mul
        fun s t ↦ h4 s s.property t t.property
      exact this.continuous
    exact ⟨⟨⟨_, hc⟩, Subtype.ext h2, Subtype.ext h3⟩, fun _ ↦ mem_univ _⟩
  have : PathConnectedSpace Space := by
    rw [pathConnectedSpace_iff_univ]
    exact ⟨_, mem_univ _, fun {x} _ ↦ hlink x⟩
  refine ⟨⟨⟨⟨0, zero_mem⟩, ⟨_, one_mem⟩, fun h ↦ ?_⟩, isCompact_iff_compactSpace.1 isCompact_Z,
    inferInstance, inferInstance⟩, inferInstance⟩
  have := congrArg (fun x : Space ↦ x.val.1) h
  exact zero_ne_one this

private theorem uniformlyPathwiseConnected : IsUniformlyPathwiseConnected Space := by
  intro x y
  refine ⟨{p | p 0 = x ∧ p 1 = y ∧ ∀ s t, dist (p s) (p t) ≤ 32 * dist s t}, fun ε hε ↦ ?_,
    fun p hp ↦ ⟨hp.1, hp.2.1⟩, fun z ↦ ?_⟩
  · obtain ⟨n, hn⟩ := exists_nat_gt (32 / ε)
    have h0 : (0 : ℝ) < n := (div_pos (by norm_num) hε).trans hn
    refine ⟨n, by exact_mod_cast h0, fun p hp ↦ ?_⟩
    let t (i : Fin (n + 1)) : unitInterval := ⟨i / n, by positivity,
      (div_le_one h0).2 (by exact_mod_cast Nat.lt_succ_iff.1 i.isLt)⟩
    refine ⟨t, Subtype.ext (by simp [t]), Subtype.ext (by simp [t, h0.ne']), fun i j hij ↦ ?_,
      fun i s₁ s₂ h1 h2 h3 h4 ↦ ?_⟩
    · exact div_lt_div_of_pos_right (by exact_mod_cast hij) h0
    · refine (hp.2.2 s₁ s₂).trans_lt ?_
      have h1' : (i : ℝ) / n ≤ s₁ := h1
      have h2' : (s₁ : ℝ) ≤ ((i + 1 : ℕ) : ℝ) / n := h2
      have h3' : (i : ℝ) / n ≤ s₂ := h3
      have h4' : (s₂ : ℝ) ≤ ((i + 1 : ℕ) : ℝ) / n := h4
      have h5 : ((i + 1 : ℕ) : ℝ) / n = i / n + 1 / n := by push_cast; ring
      have h6 : dist s₁ s₂ ≤ 1 / n := by
        rw [Subtype.dist_eq, Real.dist_eq, abs_le]; constructor <;> linarith
      have h7 : 32 * (1 / (n : ℝ)) < ε := by
        rw [mul_one_div, div_lt_iff₀ h0]
        rw [div_lt_iff₀ hε] at hn; linarith
      linarith
  · obtain ⟨f, f1, f2, f3, -, f5⟩ := (linked_zero x.property).symm.concat (linked_zero z.property)
    obtain ⟨g, g1, g2, g3, -, g5⟩ := (linked_zero z.property).symm.concat (linked_zero y.property)
    obtain ⟨k, k1, k2, k3, k4, k5⟩ := Linked.concat (C := 16) (y := z.val)
      ⟨f, f1, f2, f3, fun s hs t ht ↦ (f5 s hs t ht).trans_eq (by norm_num)⟩
      ⟨g, g1, g2, g3, fun s hs t ht ↦ (g5 s hs t ht).trans_eq (by norm_num)⟩
    have hd (s t : unitInterval) : dist (⟨k s, k1 s s.property⟩ : Space) ⟨k t, k1 t t.property⟩ ≤
        32 * dist s t := (k5 s s.property t t.property).trans_eq (by
      rw [Subtype.dist_eq, Real.dist_eq]; norm_num)
    have hc : Continuous fun t : unitInterval ↦ (⟨k t, k1 t t.property⟩ : Space) := by
      have : LipschitzWith 32 fun t : unitInterval ↦ (⟨k t, k1 t t.property⟩ : Space) :=
        LipschitzWith.of_dist_le_mul hd
      exact this.continuous
    exact ⟨⟨_, hc⟩, ⟨Subtype.ext k2, Subtype.ext k3, hd⟩,
      ⟨1 / 2, by norm_num, by norm_num⟩, Subtype.ext k4⟩

private theorem not_uniformlyArcwiseConnected : ¬ IsUniformlyArcwiseConnected Space := by
  intro h
  obtain ⟨F, hF, hF1, hF2⟩ := h ⟨0, zero_mem⟩ ⟨_, one_mem⟩ fun h ↦
    zero_ne_one (congrArg (fun x : Space ↦ x.val.1) h)
  obtain ⟨N, hN, hNF⟩ := hF (3 / 8) (by norm_num)
  obtain ⟨q, q1, q2, q3, q4, q5, t, ht, q6⟩ := exists_arc (n := N)
  have hqc : Continuous fun t : unitInterval ↦ (⟨q t, q2 t t.property⟩ : Space) :=
    (q1.comp continuous_subtypeVal).subtype_mk _
  obtain ⟨p, hp, t₀, ht₀⟩ := hF2 ⟨_, hqc⟩ (Continuous.isClosedEmbedding hqc fun s t h ↦
    Subtype.ext (q5 s.property t.property (congrArg Subtype.val h))).isEmbedding
    (Subtype.ext q3) (Subtype.ext q4) _ ⟨⟨t, ht⟩, rfl⟩
  obtain ⟨hpe, hp0, hp1⟩ := hF1 p hp
  have h01 : (0 : ℝ) ≤ 1 := zero_le_one
  let f (t : ℝ) : ℝ × ℝ × ℝ := (p (projIcc 0 1 h01 t)).val
  have hfp (t : unitInterval) : f t = (p t).val := by simp only [f, projIcc_val]
  obtain ⟨s, hs, hs'⟩ := oscillates (f := f) (n := N) (t₀ := t₀)
    (continuous_subtypeVal.comp (p.continuous.comp continuous_projIcc))
    (fun t _ ↦ (p _).property) ((hfp 0).trans (congrArg Subtype.val hp0))
    ((hfp 1).trans (congrArg Subtype.val hp1)) (fun s hs t ht h ↦ by
      have h1 := hpe.injective (Subtype.ext h)
      rw [projIcc_of_mem h01 hs, projIcc_of_mem h01 ht] at h1
      exact congrArg Subtype.val h1) t₀.property
    ((hfp t₀).trans ((congrArg Subtype.val ht₀).trans q6))
  obtain ⟨τ, h0, h1, -, h3⟩ := hNF p hp
  have key : ∀ k (hk : k < N + 1), (τ ⟨k, hk⟩ : ℝ) ≤ s k := by
    intro k
    induction k with
    | zero =>
      intro hk
      rw [show τ ⟨0, hk⟩ = 0 from h0]
      exact (hs 0 (by omega)).1.1.le
    | succ k ih =>
      intro hk
      by_contra! hlt
      have h4 := ih (by omega)
      have h5 := hs' k (by omega)
      have h6 := hs k (by omega)
      have h7 := hs (k + 1) (by omega)
      have h8 := h3 ⟨k, by omega⟩ ⟨s k, Ioo_subset_Icc_self h6.1⟩
        ⟨s (k + 1), Ioo_subset_Icc_self h7.1⟩ h4 (h5.le.trans hlt.le) (h4.trans h5.le) hlt.le
      have h9 : 3 / 8 ≤ dist (f (s k)) (f (s (k + 1))) := by
        rw [← tri_ρ_succ k, ← h6.2, ← h7.2, ← Real.dist_eq]
        exact le_max_left _ _
      rw [show f (s k) = _ from hfp ⟨s k, Ioo_subset_Icc_self h6.1⟩,
        show f (s (k + 1)) = _ from hfp ⟨s (k + 1), Ioo_subset_Icc_self h7.1⟩] at h9
      exact absurd h8 (not_lt.2 h9)
  have h4 := key N (Nat.lt_succ_self N)
  rw [h1] at h4
  exact absurd h4 (not_le.2 (hs N (by omega)).1.2)

/-- **TBE-OP-1192.** There is a uniformly pathwise connected metric continuum which is not uniformly
arcwise connected. -/
public theorem op1192 : ¬ KuperbergUniformlyPathwiseImpliesUniformlyArcwiseConnected :=
  fun h ↦ not_uniformlyArcwiseConnected
    (h Space isMetricContinuum uniformlyPathwiseConnected)

end TopologyByExample.OpenProblems.Resolved.UniformArcs
