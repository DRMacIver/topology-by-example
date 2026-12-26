/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.HahnBanach
import Mathlib.Analysis.Normed.Operator.Bilinear
import Mathlib.Analysis.Normed.Operator.Completeness
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Baire.Lemmas

/-!
# Small slices of separable sets

Suppose every linear functional attains its maximum on a separable set.
A Baire argument finds a ball in the dual on which a dense family of
functionals can be maximized near a single point. Perturb the centre of
the dual ball in norming directions to bound the diameter of a slice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric TopologicalSpace

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Every positive diameter bound admits a nonempty slice satisfying that bound. -/
def HasSmallSlices (s : Set E) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ f : StrongDual ℝ E, ∃ a : ℝ,
    {x ∈ s | a < f x}.Nonempty ∧
    ∀ x ∈ s, a < f x → ∀ y ∈ s, a < f y → dist x y < ε

private theorem exists_dual_ball {s : Set E} (hs : IsSeparable s)
    (hm : ∀ f : StrongDual ℝ E, ∃ x ∈ s, ∀ y ∈ s, f y ≤ f x)
    {r : ℝ} (hr : 0 < r) :
    ∃ (d : E) (f : StrongDual ℝ E) (δ : ℝ), 0 < δ ∧
      ∀ z ∈ s, (∀ y ∈ s, f y ≤ f z) → ∀ x ∈ s, ∀ g : StrongDual ℝ E, ‖g‖ < δ →
        f x + g x ≤ f z + g d + ‖g‖ * r := by
  obtain ⟨D, hD, hDs⟩ := hs
  let P (d : D) := {g : StrongDual ℝ E | ∃ y ∈ s, ‖y - d.val‖ < r ∧ ∀ x ∈ s, g x ≤ g y}
  have hcover : ⋃ d, closure (P d) = univ := by
    apply eq_univ_of_forall
    intro g
    obtain ⟨y, hy, hg⟩ := hm g
    obtain ⟨d, hd, hd'⟩ := Metric.mem_closure_iff.mp (hDs hy) r hr
    rw [dist_eq_norm] at hd'
    exact mem_iUnion.mpr ⟨⟨d, hd⟩, subset_closure ⟨y, hy, hd', hg⟩⟩
  have := hD.to_subtype
  obtain ⟨d, f, hf⟩ := nonempty_interior_of_iUnion_of_closed (fun _ ↦ isClosed_closure) hcover
  obtain ⟨δ, hδ, hball⟩ := Metric.mem_nhds_iff.mp (mem_interior_iff_mem_nhds.mp hf)
  refine ⟨d, f, δ, hδ, fun z _ hz x hx g hg ↦ ?_⟩
  have h : ∀ φ ∈ P d, φ x ≤ f z + (φ - f) d.val + ‖φ - f‖ * r := by
    rintro φ ⟨y, hy, hd, hφ⟩
    refine (hφ _ hx).trans ?_
    have hh : (φ - f) (y - d.val) ≤ ‖φ - f‖ * r :=
      (le_abs_self _).trans ((φ - f).le_opNorm_of_le hd.le)
    rw [map_sub, sub_apply] at hh
    linarith [hz _ hy]
  have hg' : f + g ∈ closure (P d) := hball (by
    rwa [mem_ball, dist_eq_norm, add_sub_cancel_left])
  have hd := (ContinuousLinearMap.apply ℝ ℝ d.val).continuous.comp (continuous_id.sub
    (continuous_const (y := f)))
  have he := le_on_closure h (ContinuousLinearMap.apply ℝ ℝ x).continuous.continuousOn
    ((continuous_const.add hd).add ((continuous_id.sub continuous_const).norm.mul
      continuous_const)).continuousOn hg'
  simpa only [add_apply, add_sub_cancel_left] using he

/-- A norm-separable set on which every functional attains its maximum
has arbitrarily small nonempty slices. -/
theorem hasSmallSlices_of_separable_of_max {s : Set E} (hs : IsSeparable s)
    (hm : ∀ f : StrongDual ℝ E, ∃ x ∈ s, ∀ y ∈ s, f y ≤ f x) : HasSmallSlices s := by
  intro ε hε
  obtain ⟨d, f, δ, hδ, h⟩ := exists_dual_ball hs hm (show 0 < ε / 4 by positivity)
  obtain ⟨z, hz, hmax⟩ := hm f
  let t := δ / 2
  have ht : 0 < t := half_pos hδ
  let a := f z - t * (ε / 4)
  have hl (x : E) (hx : x ∈ s) (hxa : a < f x) : dist x d < ε / 2 := by
    obtain ⟨u, hu, hu'⟩ := exists_dual_vector'' ℝ (x - d)
    have ht' : ‖t • u‖ ≤ t := by
      rw [norm_smul_of_nonneg ht.le]
      exact mul_le_of_le_one_right ht.le hu
    have hb := h z hz hmax x hx (t • u) (ht'.trans_lt (half_lt_self hδ))
    have he : (t • u) (x - d) = t * ‖x - d‖ := by
      rw [smul_apply, hu', smul_eq_mul]
      rfl
    rw [map_sub] at he
    apply lt_of_mul_lt_mul_left _ ht.le
    unfold a at hxa
    rw [dist_eq_norm]
    linarith [mul_le_mul_of_nonneg_right ht' (show 0 ≤ ε / 4 by positivity)]
  refine ⟨f, a, ⟨z, hz, sub_lt_self _ (by positivity)⟩, fun x hx hxa y hy hya ↦ ?_⟩
  exact (dist_triangle_right x y d).trans_lt (by linarith [hl x hx hxa, hl y hy hya])

end TopologyByExample.Banach
