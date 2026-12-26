/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sphere
public import TopologyByExample.Theorems.Banach.Selection.Michael
import Mathlib.Topology.TietzeExtension
import Mathlib.Topology.EMetricSpace.Paracompact
import Mathlib.Analysis.Normed.Module.Normalize

/-!
# Small continuous displacements avoiding zero

In a separable infinite-dimensional Banach space, the sphere is
homeomorphic to a countable product of lines, so Tietze's theorem
gives a retraction onto the sphere. In general restrict to a closed
separable infinite-dimensional subspace and extend the displacement
with values in the same subspace. Radial expansion then restores a
uniform lower bound on the norm.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Metric TopologicalSpace Set

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Every infinite-dimensional normed space contains a closed
separable infinite-dimensional subspace. -/
theorem exists_closed_separable_infinite_submodule (hi : ¬ FiniteDimensional ℝ E) :
    ∃ W : Submodule ℝ E, IsClosed (W : Set E) ∧ SeparableSpace W ∧
      ¬ FiniteDimensional ℝ W := by
  let b := Module.Basis.ofVectorSpace ℝ E
  let : Infinite (Module.Basis.ofVectorSpaceIndex ℝ E) :=
    not_finite_iff_infinite.mp fun h ↦ hi b.finiteDimensional_of_finite
  let i := Infinite.natEmbedding (Module.Basis.ofVectorSpaceIndex ℝ E)
  let v : ℕ → E := b ∘ i
  let W := (Submodule.span ℝ (range v)).topologicalClosure
  have hsep : IsSeparable (W : Set E) :=
    (countable_range v).isSeparable.span.closure
  refine ⟨W, Submodule.isClosed_topologicalClosure _, hsep.separableSpace, fun h ↦ ?_⟩
  let w : ℕ → W := fun n ↦ ⟨v n, Submodule.le_topologicalClosure _
    (Submodule.subset_span (mem_range_self n))⟩
  have hw : LinearIndependent ℝ w :=
    LinearIndependent.of_comp W.subtype (b.linearIndependent.comp i i.injective)
  have : Finite ℕ := hw.finite
  exact _root_.not_finite ℕ

variable [CompleteSpace E] {r : ℝ}

/-- In separable infinite dimension, the sphere of any positive radius
is a retract of the entire Banach space. -/
theorem exists_sphere_retraction [SeparableSpace E] (hi : ¬ FiniteDimensional ℝ E)
    (x : E) (hr : 0 < r) :
    ∃ g : E → E, Continuous g ∧ (∀ y, g y ∈ sphere x r) ∧ ∀ y ∈ sphere x r, g y = y := by
  obtain ⟨e⟩ := sphere_homeomorph_realPower hi x hr
  obtain ⟨g, hg⟩ := e.toContinuousMap.exists_extension' isClosed_sphere.isClosedEmbedding_subtypeVal
  refine ⟨fun y ↦ (e.symm (g y)).val,
    continuous_subtypeVal.comp (e.symm.continuous.comp g.continuous),
    fun y ↦ (e.symm (g y)).property, fun y hy ↦ ?_⟩
  have he : g y = e ⟨y, hy⟩ := congrFun hg ⟨y, hy⟩
  dsimp only
  rw [he, e.symm_apply_apply]

/-- In separable infinite dimension the closed ball may be pushed to its
boundary, keeping the outside fixed. -/
theorem exists_push_separable [SeparableSpace E] (hi : ¬ FiniteDimensional ℝ E)
    (hr : 0 < r) :
    ∃ g : E → E, Continuous g ∧ (∀ y, r ≤ ‖g y‖) ∧ ∀ y, ‖g y - y‖ ≤ 2 * r := by
  obtain ⟨p, hp, hmem, hfix⟩ := exists_sphere_retraction hi 0 hr
  have he (y : E) : ‖p y‖ = r := mem_sphere_zero_iff_norm.mp (hmem y)
  refine ⟨fun y ↦ if ‖y‖ ≤ r then p y else y,
    hp.if_le continuous_id continuous_norm continuous_const
      (fun y hy ↦ hfix y (mem_sphere_zero_iff_norm.mpr hy)), fun y ↦ ?_, fun y ↦ ?_⟩
  · dsimp only
    split
    · exact (he y).ge
    · exact (le_of_not_ge ‹_›)
  · dsimp only
    split
    · rename_i hy
      exact (norm_sub_le _ _).trans (by rw [he]; linarith only [hy])
    · rw [sub_self, norm_zero]
      positivity

/-- In every infinite-dimensional Banach space, a continuous
displacement of arbitrarily small uniform norm can omit the origin. -/
theorem exists_small_nonzero_map (hi : ¬ FiniteDimensional ℝ E) (hr : 0 < r) :
    ∃ g : E → E, Continuous g ∧ (∀ y, g y ≠ 0) ∧ ∀ y, ‖g y - y‖ ≤ r := by
  obtain ⟨W, hW, hsep, hinf⟩ := exists_closed_separable_infinite_submodule hi
  let : CompleteSpace W := hW.completeSpace_coe
  obtain ⟨p, hp, hmin, hmove⟩ := exists_push_separable hinf (show 0 < r / 3 by positivity)
  let d : W → E := fun w ↦ (p w).val - w.val
  have hd : Continuous d :=
    (continuous_subtypeVal.comp hp).sub continuous_subtypeVal
  have hmem (w : W) : d w ∈ W := W.sub_mem (p w).property w.property
  have hlt (w : W) : ‖d w‖ < r := lt_of_le_of_lt (hmove w) (by linarith only [hr])
  obtain ⟨u, hu, huW, hur, hext⟩ := exists_bounded_selection_extension
    (φ := fun _ : E ↦ (W : Set E)) LowerHemicontinuous.const (fun _ ↦ W.convex)
    (fun _ ↦ hW) (fun _ ↦ W.zero_mem) hW hd hmem hr hlt
  refine ⟨fun y ↦ y + u y, continuous_id.add hu, fun y he ↦ ?_, fun y ↦ ?_⟩
  · have hy : y ∈ W := by
      rw [eq_neg_of_add_eq_zero_left he]
      exact W.neg_mem (huW y)
    let w : W := ⟨y, hy⟩
    have he' : w.val + u w.val = 0 := he
    have hu' : u w.val = (p w).val - w.val := hext w
    rw [hu', add_comm, sub_add_cancel] at he'
    have hp' : p w = 0 := Subtype.ext he'
    have h := hmin w
    rw [hp', norm_zero] at h
    linarith only [h, hr]
  · dsimp only
    rw [add_sub_cancel_left]
    exact hur y

/-- A small continuous push can enforce a uniform positive lower
bound on the distance to the origin. -/
theorem exists_uniform_push (hi : ¬ FiniteDimensional ℝ E) (hr : 0 < r) :
    ∃ g : E → E, Continuous g ∧ (∀ y, r / 2 ≤ ‖g y‖) ∧ ∀ y, ‖g y - y‖ ≤ r := by
  obtain ⟨g, hg, hne, hmove⟩ := exists_small_nonzero_map hi (half_pos hr)
  let u := fun x ↦ NormedSpace.normalize (g x)
  have hu : Continuous u :=
    (hg.norm.inv₀ (fun x ↦ norm_ne_zero_iff.mpr (hne x))).smul hg
  have hun (x : E) : ‖u x‖ = 1 := NormedSpace.norm_normalize (hne x)
  refine ⟨fun y ↦ (r / 2) • u y + g y,
    (continuous_const.smul hu).add hg, fun y ↦ ?_, fun y ↦ ?_⟩
  · have he : (r / 2) • u y + g y = (r / 2 + ‖g y‖) • u y := by
      rw [add_smul, show ‖g y‖ • u y = g y from NormedSpace.norm_smul_normalize _]
    dsimp only
    rw [he, norm_smul_of_nonneg (by positivity), hun, mul_one]
    exact le_add_of_nonneg_right (norm_nonneg _)
  · dsimp only
    rw [add_sub_assoc]
    exact (norm_add_le _ _).trans (by
      rw [norm_smul_of_nonneg (half_pos hr).le, hun, mul_one]
      linarith only [hmove y])

end TopologyByExample.Banach
