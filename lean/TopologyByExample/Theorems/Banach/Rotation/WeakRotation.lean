/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rotation.WeakDifference
public import TopologyByExample.Theorems.Banach.Rotation.PairedProjection
public import TopologyByExample.Theorems.Banach.Reflexivity.WeakOperator

/-!
# Weak limits of rotations and the parallelogram identity

The simultaneous weak limits of rotations and their inverses form a
paired system. Weak density of the sphere provides a system whose first
operator takes a unit vector to half that vector.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Rotation

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

theorem mixed_rotation (p : ℝ) (g : E ≃ₗᵢ[ℝ] E) (x y : E) :
    mixed (energy p) x (g y) = mixed (energy p) y (g.symm x) := by
  rw [mixed_comm _ y]
  simp only [mixed, energy, g.norm_map, g.symm.norm_map]
  rw [← g.norm_map (g.symm x + y), map_add, g.apply_symm_apply]

private theorem weak_limit_rotations (hr : IsReflexive E) {ι : Type*}
    (U : Ultrafilter ι) (g : ι → E ≃ₗᵢ[ℝ] E) :
    ∃ T : E →ₗ[ℝ] E, (∀ x, ‖T x‖ ≤ ‖x‖) ∧ ∀ x, WeakTendsto (fun i ↦ g i x) U (T x) := by
  obtain ⟨T, hb, ht⟩ := hr.exists_weakOperatorLimit U
    (fun i ↦ (g i).toLinearEquiv.toLinearMap) (C := 1) (by
      intro i x
      rw [one_mul]
      exact ((g i).norm_map x).le)
  exact ⟨T, fun x ↦ (hb x).trans_eq (one_mul _), ht⟩

theorem Geometry.paired_limits (G : Geometry E) {p : ℝ} (hp : 0 < p)
    (h : G.PowerSum p) {ι : Type*} (U : Ultrafilter ι) (g : ι → E ≃ₗᵢ[ℝ] E)
    {T S : E →ₗ[ℝ] E} (ht : ∀ x, WeakTendsto (fun i ↦ g i x) U (T x))
    (hs : ∀ x, WeakTendsto (fun i ↦ (g i).symm x) U (S x)) : Paired (energy p) T S := by
  intro x y
  rw [mixed_comm _ (S x)]
  exact tendsto_nhds_unique_of_eventuallyEq
    (G.mixed_limit hp h x (ht y) (fun i ↦ ((g i).norm_map y).le))
    (G.mixed_limit hp h y (hs x) (fun i ↦ ((g i).symm.norm_map x).le))
    (Eventually.of_forall fun i ↦ mixed_rotation p (g i) x y)

/-- In an infinite-dimensional separable reflexive space, transitivity
and the weak extension property for norm translates suffice for an inner
product norm. -/
theorem Geometry.innerProductSpaceable [TopologicalSpace.SeparableSpace E]
    (G : Geometry E) (hr : IsReflexive E) : InnerProductSpaceable E := by
  have := hr.completeSpace
  let w := (1 / 2 : ℝ) • G.unit
  have hn : ‖w‖ = 1 / 2 := by
    rw [norm_smul, Real.norm_of_nonneg (by norm_num), G.norm_unit, mul_one]
  obtain ⟨u, hu, hw⟩ := exists_weak_unit_net G.infinite (show ‖w‖ ≤ 1 by rw [hn]; norm_num)
  choose g hg using fun i ↦ G.transitive G.unit (u i) G.norm_unit (hu i)
  let U := Ultrafilter.of (atTop : Filter (Finset (StrongDual ℝ E)))
  obtain ⟨T, -, ht⟩ := weak_limit_rotations hr U g
  obtain ⟨S, hs, hs'⟩ := weak_limit_rotations hr U (fun i ↦ (g i).symm)
  have he : T G.unit = w := ((ht G.unit).congr' (Eventually.of_forall hg)).unique
    (hw.mono_left (Ultrafilter.of_le _))
  obtain ⟨p, hp, h⟩ := G.exists_exponent
  exact G.transitive.innerProductSpaceable_of_paired hp (G.paired_limits hp h U g ht hs')
    hs (v := G.unit) (by rw [he, hn]; norm_num) (by rw [he, hn, G.norm_unit]; norm_num)

end TopologyByExample.Banach.Rotation
