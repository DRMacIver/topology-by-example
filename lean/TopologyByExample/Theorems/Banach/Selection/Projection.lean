/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Push
public import Mathlib.LinearAlgebra.Projection

/-!
# Uniformly complemented fields of closed subspaces

A fixed complement with uniformly bounded projections turns lower
hemicontinuity into continuity of the projection of each continuous
map. Any two fibers then identify by projecting along the complement.
We use these identifications to perturb a section away from zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Metric Set Filter Topology

namespace TopologyByExample.Banach

variable {X E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {H : X → Submodule ℝ E} {U : Submodule ℝ E} {C : ℝ}

/-- A fixed complement whose projections along the field have norm
bounded by the same positive constant. -/
structure HasUniformComplement (H : X → Submodule ℝ E) (U : Submodule ℝ E) (C : ℝ) : Prop where
  /-- Positive uniform bound. -/
  pos : 0 < C
  /-- Each fiber splits off the same subspace. -/
  isCompl : ∀ x, IsCompl (H x) U
  /-- Estimate on the component in the common complement. -/
  bound : ∀ x u, u ∈ U → ∀ y ∈ H x, ‖u‖ ≤ C * ‖u - y‖

namespace HasUniformComplement

variable (h : HasUniformComplement H U C)

/-- Projection onto a fiber along the common complement. -/
def proj (x : X) : E →ₗ[ℝ] E := (H x).projection U (h.isCompl x)

theorem proj_mem (x : X) (y : E) : h.proj x y ∈ H x :=
  Submodule.projection_apply_mem _ _

theorem sub_proj_mem (x : X) (y : E) : y - h.proj x y ∈ U :=
  Submodule.sub_projection_mem _ _

theorem proj_eq_self (x : X) {y : E} (hy : y ∈ H x) : h.proj x y = y :=
  Submodule.projection_apply_of_mem_left _ hy

@[simp]
theorem proj_proj (x z : X) (y : E) : h.proj x (h.proj z y) = h.proj x y := by
  rw [eq_comm, ← sub_eq_zero, ← map_sub]
  exact Submodule.projection_apply_of_mem_right _ (h.sub_proj_mem z y)

/-- The projection onto the field is bounded as well. -/
theorem norm_proj_le (x : X) (y : E) : ‖h.proj x y‖ ≤ (1 + C) * ‖y‖ := by
  have hb := h.bound x _ (h.sub_proj_mem x y) _ ((H x).neg_mem (h.proj_mem x y))
  rw [sub_neg_eq_add, sub_add_cancel] at hb
  rw [add_mul, one_mul]
  simpa only [sub_sub_cancel] using (norm_sub_le y (y - h.proj x y)).trans
    (add_le_add (le_refl _) hb)

variable [TopologicalSpace X]

/-- Lower hemicontinuity and a uniform bound suffice for continuity
of the pointwise projection of a continuous map. -/
theorem continuous_proj (hH : LowerHemicontinuous fun x ↦ (H x : Set E))
    {f : X → E} (hf : Continuous f) : Continuous (fun x ↦ h.proj x (f x)) := by
  let u := fun x ↦ f x - h.proj x (f x)
  have hu : Continuous u := by
    refine continuous_iff_continuousAt.mpr fun x ↦ Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
    let δ := ε / (2 * C)
    have hc := h.pos
    have hd : 0 < δ := by unfold δ; positivity
    let y := h.proj x (f x)
    have hhit : ∀ᶠ z in 𝓝 x, ((H z : Set E) ∩ ball y δ).Nonempty :=
      (lowerHemicontinuous_iff_isOpen_inter_nonempty.mp hH _ isOpen_ball).mem_nhds
        (show ((H x : Set E) ∩ ball y δ).Nonempty from ⟨y, h.proj_mem _ _, mem_ball_self hd⟩)
    filter_upwards [hhit, Metric.tendsto_nhds.mp (hf.tendsto x) δ hd]
      with z hz hfz
    obtain ⟨w, hw, hw'⟩ := hz
    have hbound := h.bound z _ (U.sub_mem (h.sub_proj_mem z (f z)) (h.sub_proj_mem x (f x)))
      _ ((H z).sub_mem hw (h.proj_mem z (f z)))
    have he : u z - u x - (w - h.proj z (f z)) = (f z - f x) - (w - y) := by
      unfold u y
      abel
    rw [dist_eq_norm]
    refine hbound.trans_lt ?_
    rw [he]
    rw [dist_eq_norm] at hfz
    rw [mem_ball, dist_eq_norm] at hw'
    have hlt := (norm_sub_le (f z - f x) (w - y)).trans_lt (add_lt_add hfz hw')
    exact (mul_lt_mul_of_pos_left hlt hc).trans_eq (by unfold δ; field_simp; ring)
  have he (x : X) : h.proj x (f x) = f x - u x := (sub_sub_cancel _ _).symm
  simp_rw [he]
  exact hf.sub hu

variable [CompleteSpace E]

include h in
/-- On a uniformly complemented piece with infinite-dimensional closed
fibers, a section can be perturbed within a prescribed tolerance to
stay uniformly away from zero. -/
theorem exists_small_perturbation (hH : LowerHemicontinuous fun x ↦ (H x : Set E))
    (hcl : ∀ x, IsClosed (H x : Set E)) (hi : ∀ x, ¬ FiniteDimensional ℝ (H x))
    {g : X → E} (hg : Continuous g) (hmem : ∀ x, g x ∈ H x) {ε : ℝ} (hε : 0 < ε) :
    ∃ d : X → E, Continuous d ∧ (∀ x, d x ∈ H x) ∧ (∀ x, ‖d x‖ < ε) ∧
      ∃ δ : ℝ, 0 < δ ∧ ∀ x, δ ≤ ‖g x + d x‖ := by
  rcases isEmpty_or_nonempty X with he | hz
  · exact ⟨g, hg, hmem, isEmptyElim, ε, hε, isEmptyElim⟩
  obtain ⟨z⟩ := hz
  have hc := h.pos
  let W := H z
  let : CompleteSpace W := (hcl z).completeSpace_coe
  let q : X → W := fun x ↦ ⟨h.proj z (g x), h.proj_mem z _⟩
  have hq : Continuous q :=
    (((h.proj z).mkContinuous (1 + C) (h.norm_proj_le z)).continuous.comp hg).subtype_mk _
  let r := ε / 2 / (1 + C)
  have hr : 0 < r := by unfold r; positivity
  obtain ⟨p, hp, hmin, hmove⟩ := exists_uniform_push (hi z) hr
  let e : X → E := fun x ↦ (p (q x)).val - (q x).val
  have he : Continuous e :=
    (continuous_subtypeVal.comp (hp.comp hq)).sub (continuous_subtypeVal.comp hq)
  let d : X → E := fun x ↦ h.proj x (e x)
  refine ⟨d, h.continuous_proj hH he, fun _ ↦ h.proj_mem _ _, fun x ↦ ?_,
    r / 2 / (1 + C), by positivity, fun x ↦ ?_⟩
  · have heb : ‖e x‖ ≤ r := hmove (q x)
    refine (h.norm_proj_le _ _).trans_lt
      ((mul_le_mul_of_nonneg_left heb (by positivity : 0 ≤ 1 + C)).trans_lt ?_)
    rw [show r = ε / 2 / (1 + C) from rfl, mul_div_cancel₀ _ (by positivity)]
    exact half_lt_self hε
  · have heq : h.proj z (g x + d x) = (p (q x)).val := by
      unfold d
      rw [map_add, h.proj_proj]
      unfold e
      rw [map_sub, h.proj_eq_self z (p (q x)).property, h.proj_eq_self z (q x).property]
      change (q x).val + ((p (q x)).val - (q x).val) = _
      rw [add_comm, sub_add_cancel]
    rw [div_le_iff₀ (by positivity : 0 < 1 + C), mul_comm]
    have hnorm := h.norm_proj_le z (g x + d x)
    rw [heq] at hnorm
    exact (hmin (q x)).trans hnorm

end HasUniformComplement

end TopologyByExample.Banach
