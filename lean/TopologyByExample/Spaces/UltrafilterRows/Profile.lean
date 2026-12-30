/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterRows.Cantor
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.DenseSets

/-!
# The projection and isolated points of the Cantor refinement

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterRows

noncomputable section

theorem nontrivial : Nontrivial Refinement := by
  have := uncountable
  infer_instance

theorem nonempty : Nonempty Refinement := @Nontrivial.to_nonempty _ nontrivial

theorem submetrizable : SubmetrizableSpace Refinement := by
  refine ⟨⟨induced projection inferInstance, continuous_iff_le_induced.mp
    projection_continuous, ?_⟩⟩
  let _ : TopologicalSpace Refinement := induced projection inferInstance
  exact (Topology.IsEmbedding.mk ⟨rfl⟩ projection.injective).metrizableSpace

/-- Exactly the points corresponding to the seed are isolated. -/
theorem isolated (x : Refinement) : IsOpen ({x} : Set Refinement) ↔ projection x ∈ seed := by
  constructor
  · intro ho
    by_contra hx
    have hm := meets (seed_mem hx)
    obtain ⟨y, he, hy⟩ := mem_closure_iff.mp hm _ ho (projection.symm_apply_apply x)
    exact hx ((show y = x from he) ▸ hy)
  intro hx
  refine (open_iff rows _).mpr ?_
  intro y hy i
  obtain he : y = x := hy
  subst y
  apply Eventually.of_forall
  intro n
  have h := sets_mem (projection x) i
  rw [demands, ite_eq_left hx] at h
  have he : sets (projection x) i = {projection x} := h
  have hm : rows (projection x) (i, n) ∈ sets (projection x) i := rows_mem (projection x) (i, n)
  rw [he] at hm
  exact projection.symm_apply_eq.mpr hm

theorem dense_isolated : DenseIsolatedPoints Refinement := by
  intro x
  by_cases hx : projection x ∈ seed
  · exact subset_closure ((isolated x).mpr hx)
  apply closure_mono (s := projection ⁻¹' seed) fun y hy ↦ (isolated y).mpr hy
  have h : projection.symm (projection x) ∈ closure (projection ⁻¹' seed) := meets (seed_mem hx)
  rwa [projection.symm_apply_apply] at h

end

end TopologyByExample.UltrafilterRows
