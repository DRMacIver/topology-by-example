/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.WeakDual
public import Mathlib.Topology.Semicontinuity.Hemicontinuity

/-!
# Lower hemicontinuity of kernels from a closed relation on the dual

A family of linear equations may vanish at some parameters.
If the relation of equations is weak-star closed and each kernel
is already cut out by one normalized equation whenever proper,
then the kernels are lower hemicontinuous. Weak-star compactness
gives control of the residual, which bounds the correction in norm.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Metric Filter

namespace TopologyByExample.Banach

variable {E X : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Correct the residual of a normalized linear equation at cost at
most twice its absolute value. -/
theorem exists_near_ker_of_norm_one {L : StrongDual ℝ E} (hl : ‖L‖ = 1) (y : E) :
    ∃ v, L v = 0 ∧ dist v y ≤ 2 * |L y| := by
  have h : ∃ z, ‖z‖ / 2 < |L z| := by
    by_contra! hn
    have hle := L.opNorm_le_bound (by norm_num : (0 : ℝ) ≤ 1 / 2) fun z ↦ by
      rw [Real.norm_eq_abs]
      linarith [hn z]
    linarith
  obtain ⟨z, hz⟩ := h
  have hp : 0 < |L z| := (div_nonneg (norm_nonneg _) (by norm_num)).trans_lt hz
  refine ⟨y - (L y / L z) • z, ?_, ?_⟩
  · rw [map_sub, map_smul, smul_eq_mul, div_mul_cancel₀ _ (abs_pos.mp hp), sub_self]
  · rw [dist_eq_norm, sub_right_comm, sub_self, zero_sub, norm_neg, norm_smul,
      Real.norm_eq_abs, abs_div, div_mul_eq_mul_div, div_le_iff₀ hp]
    calc |L y| * ‖z‖ ≤ |L y| * (2 * |L z|) :=
          mul_le_mul_of_nonneg_left (by linarith) (abs_nonneg _)
      _ = _ := by ring

namespace EquationField

/-- Common kernel of the equations at each parameter. -/
def kernel (R : X → Set (WeakDual ℝ E)) (x : X) : Set E :=
  {y | ∀ L ∈ R x, L y = 0}

/-- Either the fiber is full or one of its equations is normalized
and cuts out the entire fiber. -/
def HasUnitEquation (R : X → Set (WeakDual ℝ E)) : Prop :=
  ∀ x, ∃ L : StrongDual ℝ E, (L = 0 ∨ ‖L‖ = 1 ∧ StrongDual.toWeakDual L ∈ R x) ∧
    kernel R x = {y | L y = 0}

variable [TopologicalSpace X] {R : X → Set (WeakDual ℝ E)}

/-- Equations of norm at most one are uniformly small near every
parameter where the given vector satisfies all equations. -/
theorem eventually_small_evaluation
    (hc : IsClosed {p : X × WeakDual ℝ E | p.2 ∈ R p.1})
    {x : X} {y : E} (hy : y ∈ kernel R x) {ε : ℝ} (hp : 0 < ε) :
    ∀ᶠ z in 𝓝 x, ∀ L : StrongDual ℝ E, ‖L‖ ≤ 1 → StrongDual.toWeakDual L ∈ R z →
      |L y| < ε := by
  let V := {p : X × WeakDual ℝ E | |p.2 y| < ε}
  have hv : IsOpen V := isOpen_lt (WeakDual.continuous_eval continuous_snd y).abs continuous_const
  let B := WeakDual.toStrongDual ⁻¹' closedBall (0 : StrongDual ℝ E) 1
  have hs : {x} ×ˢ B ⊆ {p : X × WeakDual ℝ E | p.2 ∈ R p.1}ᶜ ∪ V := by
    rintro ⟨z, L⟩ ⟨(he : z = x), _⟩
    subst z
    by_cases h : L ∈ R x
    · exact Or.inr (show |L y| < ε by rw [hy L h, abs_zero]; exact hp)
    · exact Or.inl h
  obtain ⟨U, W, ho, _, hx, hB, hsub⟩ := generalized_tube_lemma isCompact_singleton
    (WeakDual.isCompact_closedBall 0 1) (hc.isOpen_compl.union hv) hs
  filter_upwards [ho.mem_nhds (hx (mem_singleton _))] with z hz L hl hm
  have hb : StrongDual.toWeakDual L ∈ B := by
    change L ∈ closedBall (0 : StrongDual ℝ E) 1
    exact mem_closedBall.mpr ((dist_zero_right L).trans_le hl)
  exact (hsub (show (z, StrongDual.toWeakDual L) ∈ U ×ˢ W from
    ⟨hz, hB hb⟩)).resolve_left (not_not.mpr hm)

/-- A closed weak-star relation with normalized defining equations
gives a lower hemicontinuous field of kernels. -/
theorem HasUnitEquation.lowerHemicontinuous (h : HasUnitEquation R)
    (hc : IsClosed {p : X × WeakDual ℝ E | p.2 ∈ R p.1}) :
    LowerHemicontinuous (kernel R) := by
  rw [lowerHemicontinuous_iff_isOpen_inter_nonempty]
  intro U ho
  apply isOpen_iff_mem_nhds.mpr
  rintro x ⟨y, hy, hyu⟩
  obtain ⟨ε, hp, hb⟩ := Metric.isOpen_iff.mp ho y hyu
  filter_upwards [eventually_small_evaluation hc hy (half_pos hp)] with z hz
  obtain ⟨L, hl, he⟩ := h z
  rw [he]
  rcases hl with rfl | ⟨hl, hm⟩
  · exact ⟨y, rfl, hyu⟩
  · obtain ⟨v, hv, hd⟩ := exists_near_ker_of_norm_one hl y
    exact ⟨v, hv, hb (mem_ball.mpr (by linarith [hz L hl.le hm]))⟩

end EquationField

end TopologyByExample.Banach
