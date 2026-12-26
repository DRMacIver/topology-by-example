/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.BookCenters
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Angle
import Mathlib.Tactic

/-!
# The second and the third symmetric product of the line

The symmetric products `F₂(ℝ)` and `F₃(ℝ)` embed in `ℝ²` and `ℝ³`. A set `{x, y}` is described by
its minimum and its maximum. A set with minimum `x`, maximum `z` and a further point `y` is
described by `x` and the point of the plane with polar coordinates `z - x` and
`2π (y - x) / (z - x)`. These are the first cases of a theorem of K. Borsuk and S. Ulam.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

/-- A function on a symmetric product of the line is continuous if it is continuous as a function
of tuples. -/
theorem continuous_of_tuple {n : ℕ} [NeZero n] {E : Type} [TopologicalSpace E]
    {ψ : SymmetricProductSpace ℝ n → E} (h : Continuous fun x : Fin n → ℝ ↦ ψ (tuple x)) :
    Continuous ψ := by
  refine continuous_iff_continuousAt.2 fun A ↦ ?_
  obtain ⟨M, hM⟩ := (pts_finite A).isBounded.subset_ball 0
  have hA : {B : SymmetricProductSpace ℝ n | pts B ⊆ Metric.closedBall 0 M} ∈ 𝓝 A :=
    mem_of_superset ((isOpen_subset Metric.isOpen_ball).mem_nhds hM)
      fun B hB ↦ hB.trans Metric.ball_subset_closedBall
  refine ContinuousOn.continuousAt (continuousOn_iff_isClosed.2 fun S hS ↦ ?_) hA
  let Q : Set (Fin n → ℝ) := (univ.pi fun _ ↦ Metric.closedBall 0 M) ∩ (fun x ↦ ψ (tuple x)) ⁻¹' S
  have hQ : IsCompact Q :=
    (isCompact_univ_pi fun _ ↦ isCompact_closedBall _ _).inter_right (hS.preimage h)
  refine ⟨tuple '' Q, (hQ.image continuous_tuple).isClosed, ?_⟩
  ext B
  constructor
  · rintro ⟨hB, hBM⟩
    obtain ⟨x, rfl⟩ := surjective_tuple B
    exact ⟨⟨x, ⟨fun i _ ↦ hBM (mem_range_self i), hB⟩, rfl⟩, hBM⟩
  · rintro ⟨⟨x, ⟨-, hx⟩, rfl⟩, hBM⟩
    exact ⟨hx, hBM⟩

/-- A function of tuples which determines exactly the set of the entries gives an embedding. -/
theorem lineEmbeds_of_tuple {m : ℕ} {T : (Fin (m + 1) → ℝ) → Fin (m + 1) → ℝ} (hT : Continuous T)
    (h : ∀ x y, T x = T y ↔ range x = range y) : LineEmbeds m := by
  choose t ht using surjective_tuple (X := ℝ) (n := m + 1)
  have h1 : ∀ x, T (t (tuple x)) = T x := fun x ↦ (h _ _).2 (congrArg pts (ht (tuple x)))
  refine ⟨fun A ↦ T (t A), continuous_of_tuple (by simpa only [h1] using hT), fun A B hAB ↦ ?_⟩
  rw [← ht A, ← ht B]
  exact pts_injective ((h _ _).1 hAB)

/-- The second symmetric product of the line embeds in the plane. -/
public theorem lineEmbeds_one : LineEmbeds 1 := by
  refine lineEmbeds_of_tuple (T := fun x ↦ ![min (x 0) (x 1), max (x 0) (x 1)]) ?_ fun x y ↦ ?_
  · refine continuous_pi fun i ↦ ?_
    fin_cases i
    · exact (continuous_apply 0).min (continuous_apply 1)
    · exact (continuous_apply 0).max (continuous_apply 1)
  · have hr : ∀ x : Fin 2 → ℝ, range x = {min (x 0) (x 1), max (x 0) (x 1)} := fun x ↦ by
      ext t
      simp only [mem_range, Fin.exists_fin_two, mem_insert_iff, mem_singleton_iff]
      rcases le_total (x 0) (x 1) with h | h
      · rw [min_eq_left h, max_eq_right h, eq_comm, @eq_comm _ t (x 1)]
      · rw [min_eq_right h, max_eq_left h, or_comm, eq_comm, @eq_comm _ t (x 0)]
    have hle : ∀ x : Fin 2 → ℝ, min (x 0) (x 1) ≤ max (x 0) (x 1) := fun x ↦ min_le_max
    constructor
    · intro h
      have h0 := congrFun h 0
      have h1 := congrFun h 1
      simp only [Matrix.cons_val_zero, Matrix.cons_val_one] at h0 h1
      rw [hr, hr, h0, h1]
    · intro h
      rw [hr, hr] at h
      have h0 : IsLeast {min (x 0) (x 1), max (x 0) (x 1)} (min (x 0) (x 1)) :=
        ⟨Or.inl rfl, by rintro _ (rfl | rfl); exacts [le_rfl, hle x]⟩
      have h1 : IsGreatest {min (x 0) (x 1), max (x 0) (x 1)} (max (x 0) (x 1)) :=
        ⟨Or.inr rfl, by rintro _ (rfl | rfl); exacts [hle x, le_rfl]⟩
      rw [h] at h0 h1
      have h2 := h0.unique ⟨Or.inl rfl, by rintro _ (rfl | rfl); exacts [le_rfl, hle y]⟩
      have h3 := h1.unique ⟨Or.inr rfl, by rintro _ (rfl | rfl); exacts [hle y, le_rfl]⟩
      simp only [h2, h3]

/-- The product of `w` with a bounded function of `u / w` is continuous. -/
theorem continuous_mul_div {E : Type} [TopologicalSpace E] {u w : E → ℝ} (hu : Continuous u)
    (hw : Continuous w) {f : ℝ → ℝ} (hf : Continuous f) (hf1 : ∀ t, |f t| ≤ 1) :
    Continuous fun x ↦ w x * f (u x / w x) := by
  refine continuous_iff_continuousAt.2 fun x ↦ ?_
  by_cases hx : w x = 0
  · rw [ContinuousAt, hx, zero_mul]
    refine squeeze_zero_norm (a := fun y ↦ |w y|) (fun y ↦ ?_) ?_
    · rw [norm_mul, Real.norm_eq_abs, Real.norm_eq_abs]
      exact mul_le_of_le_one_right (abs_nonneg _) (hf1 _)
    · have h1 := hw.abs.tendsto x
      rwa [hx, abs_zero] at h1
  · exact hw.continuousAt.mul (hf.continuousAt.comp (hu.continuousAt.div hw.continuousAt hx))

/-- The polar coordinates determine the position of the middle point. -/
theorem polar_injective {x y z y' z' : ℝ} (h1 : x ≤ y) (h2 : y ≤ z) (h1' : x ≤ y') (h2' : y' ≤ z')
    (hc : (z - x) * Real.cos (2 * Real.pi * (y - x) / (z - x)) =
      (z' - x) * Real.cos (2 * Real.pi * (y' - x) / (z' - x)))
    (hs : (z - x) * Real.sin (2 * Real.pi * (y - x) / (z - x)) =
      (z' - x) * Real.sin (2 * Real.pi * (y' - x) / (z' - x))) :
    z = z' ∧ ({x, y, z} : Set ℝ) = {x, y', z'} := by
  have hw : z - x = z' - x := by
    refine (sq_eq_sq₀ (by linarith) (by linarith)).1 ?_
    have h3 := Real.sin_sq_add_cos_sq (2 * Real.pi * (y - x) / (z - x))
    have h4 := Real.sin_sq_add_cos_sq (2 * Real.pi * (y' - x) / (z' - x))
    calc (z - x) ^ 2 = ((z - x) * Real.sin (2 * Real.pi * (y - x) / (z - x))) ^ 2 +
          ((z - x) * Real.cos (2 * Real.pi * (y - x) / (z - x))) ^ 2 := by
            rw [mul_pow, mul_pow, ← mul_add, h3, mul_one]
      _ = (z' - x) ^ 2 := by rw [hc, hs, mul_pow, mul_pow, ← mul_add, h4, mul_one]
  have hz : z = z' := sub_left_injective hw
  subst hz
  refine ⟨rfl, ?_⟩
  rcases (h1.trans h2).eq_or_lt with h3 | h3
  · have h4 : y = x := le_antisymm (h2.trans h3.ge) h1
    have h5 : y' = x := le_antisymm (h2'.trans h3.ge) h1'
    rw [h4, h5]
  · have h4 : z - x ≠ 0 := (sub_pos.2 h3).ne'
    obtain ⟨k, hk⟩ := Real.Angle.angle_eq_iff_two_pi_dvd_sub.1
      (Real.Angle.cos_sin_inj (mul_left_cancel₀ h4 hc) (mul_left_cancel₀ h4 hs))
    have h5 : y - y' = k * (z - x) := by
      have h6 : 2 * Real.pi * (y - x) / (z - x) - 2 * Real.pi * (y' - x) / (z - x) =
          2 * Real.pi * ((y - y') / (z - x)) := by
        field_simp
        ring
      rw [h6] at hk
      rw [← mul_left_cancel₀ (by positivity : (2 * Real.pi : ℝ) ≠ 0) hk, div_mul_cancel₀ _ h4]
    have hpos : 0 < z - x := sub_pos.2 h3
    have hk1 : k ≤ 1 := by
      by_contra h6
      have h7 : (2 : ℝ) ≤ k := by exact_mod_cast not_le.1 h6
      nlinarith
    have hk2 : -1 ≤ k := by
      by_contra h6
      have h7 : (k : ℝ) ≤ -2 := by exact_mod_cast Int.le_sub_one_of_lt (not_le.1 h6)
      nlinarith
    obtain rfl | rfl | rfl : k = -1 ∨ k = 0 ∨ k = 1 := by omega
    · push_cast at h5
      have h6 : y = x := by linarith
      have h7 : y' = z := by linarith
      rw [h6, h7, insert_eq_of_mem (mem_insert _ _), insert_eq_of_mem (mem_singleton z)]
    · push_cast at h5
      have h6 : y = y' := by linarith
      rw [h6]
    · push_cast at h5
      have h6 : y = z := by linarith
      have h7 : y' = x := by linarith
      rw [h6, h7, insert_eq_of_mem (mem_insert _ _), insert_eq_of_mem (mem_singleton z)]

/-- The third symmetric product of the line embeds in three-dimensional space. -/
public theorem lineEmbeds_two : LineEmbeds 2 := by
  let a : (Fin 3 → ℝ) → ℝ := fun x ↦ min (min (x 0) (x 1)) (x 2)
  let b : (Fin 3 → ℝ) → ℝ := fun x ↦ max (max (x 0) (x 1)) (x 2)
  let c : (Fin 3 → ℝ) → ℝ := fun x ↦ x 0 + x 1 + x 2 - a x - b x
  have ha : Continuous a := by fun_prop
  have hb : Continuous b := by fun_prop
  have hcc : Continuous c := by fun_prop
  have key : ∀ x, a x ≤ c x ∧ c x ≤ b x ∧ range x = {a x, c x, b x} := by
    intro x
    have hr : range x = {x 0, x 1, x 2} := by
      ext t
      simp only [mem_range, Fin.exists_fin_succ, Fin.succ_zero_eq_one, Fin.succ_one_eq_two,
        IsEmpty.exists_iff, or_false, mem_insert_iff, mem_singleton_iff, @eq_comm _ t]
    rw [hr]
    simp only [a, b, c]
    have hset : ∀ p q r p' q' r' : ℝ, (∀ t, t = p ∨ t = q ∨ t = r ↔ t = p' ∨ t = q' ∨ t = r') →
        ({p, q, r} : Set ℝ) = {p', q', r'} := fun _ _ _ _ _ _ h ↦ Set.ext h
    rcases le_total (x 0) (x 1) with h1 | h1 <;> rcases le_total (x 0) (x 2) with h2 | h2 <;>
      rcases le_total (x 1) (x 2) with h3 | h3 <;>
      simp only [min_eq_left, min_eq_right, max_eq_left, max_eq_right, h1, h2, h3] <;>
      refine ⟨by linarith, by linarith, hset _ _ _ _ _ _ fun t ↦ ?_⟩ <;>
      ring_nf <;> grind
  let T : (Fin 3 → ℝ) → Fin 3 → ℝ := fun x ↦
    ![a x, (b x - a x) * Real.cos (2 * Real.pi * (c x - a x) / (b x - a x)),
      (b x - a x) * Real.sin (2 * Real.pi * (c x - a x) / (b x - a x))]
  refine lineEmbeds_of_tuple (T := T) (continuous_pi fun i ↦ ?_) fun x y ↦ ?_
  · fin_cases i
    · exact ha
    · exact continuous_mul_div (continuous_const.mul (hcc.sub ha)) (hb.sub ha) Real.continuous_cos
        Real.abs_cos_le_one
    · exact continuous_mul_div (continuous_const.mul (hcc.sub ha)) (hb.sub ha) Real.continuous_sin
        Real.abs_sin_le_one
  · obtain ⟨h1, h2, h3⟩ := key x
    obtain ⟨h1', h2', h3'⟩ := key y
    constructor
    · intro h
      have e0 : a x = a y := congrFun h 0
      have e1 := congrFun h 1
      have e2 := congrFun h 2
      simp only [T, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_zero,
        Matrix.tail_cons, Matrix.head_cons] at e1 e2
      rw [e0] at e1 e2 h1
      rw [h3, h3', e0]
      exact (polar_injective h1 h2 h1' h2' e1 e2).2
    · intro h
      rw [h3, h3'] at h
      have h4 : IsLeast {a x, c x, b x} (a x) :=
        ⟨Or.inl rfl, by rintro _ (rfl | rfl | rfl); exacts [le_rfl, h1, h1.trans h2]⟩
      have h5 : IsGreatest {a x, c x, b x} (b x) :=
        ⟨Or.inr (Or.inr rfl), by rintro _ (rfl | rfl | rfl); exacts [h1.trans h2, h2, le_rfl]⟩
      have h6 : c y ∈ ({a x, c x, b x} : Set ℝ) := h ▸ Or.inr (Or.inl rfl)
      have h7 : c x ∈ ({a y, c y, b y} : Set ℝ) := h ▸ Or.inr (Or.inl rfl)
      rw [h] at h4 h5
      have e0 : a x = a y := h4.unique
        ⟨Or.inl rfl, by rintro _ (rfl | rfl | rfl); exacts [le_rfl, h1', h1'.trans h2']⟩
      have e1 : b x = b y := h5.unique
        ⟨Or.inr (Or.inr rfl), by rintro _ (rfl | rfl | rfl); exacts [h1'.trans h2', h2', le_rfl]⟩
      have h8 : c x = c y ∨ (c x = a y ∨ c x = b y) ∧ (c y = a y ∨ c y = b y) := by
        rw [e0, e1] at h6
        rcases h7 with h7 | h7 | h7
        · rcases h6 with h6 | h6 | h6
          · exact Or.inr ⟨Or.inl h7, Or.inl h6⟩
          · exact Or.inl h6.symm
          · exact Or.inr ⟨Or.inl h7, Or.inr h6⟩
        · exact Or.inl h7
        · rcases h6 with h6 | h6 | h6
          · exact Or.inr ⟨Or.inr h7, Or.inl h6⟩
          · exact Or.inl h6.symm
          · exact Or.inr ⟨Or.inr h7, Or.inr h6⟩
      simp only [T, e0, e1]
      rcases h8 with h8 | ⟨h8, h9⟩
      · rw [h8]
      · by_cases hw : b y - a y = 0
        · simp only [hw, zero_mul]
        · have h10 : ∀ t, t = a y ∨ t = b y →
              Real.cos (2 * Real.pi * (t - a y) / (b y - a y)) = 1 ∧
              Real.sin (2 * Real.pi * (t - a y) / (b y - a y)) = 0 := by
            rintro t (rfl | rfl)
            · simp
            · rw [mul_div_cancel_right₀ _ hw]
              exact ⟨Real.cos_two_pi, Real.sin_two_pi⟩
          rw [(h10 _ h8).1, (h10 _ h8).2, (h10 _ h9).1, (h10 _ h9).2]

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
