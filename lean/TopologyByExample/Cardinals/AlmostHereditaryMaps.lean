/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.AlmostHereditaryDegree
public import TopologyByExample.Cardinals.CoverReduction
import Mathlib.Tactic.TypeStar

/-!
# Almost hereditary Lindelöf degree under maps and sums

Select from families after pulling them back along continuous maps.
This bounds the degree on a union of images. Open embeddings allow the
selection to take place directly in the ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- Cover the part of a union that lies in a given continuous image. -/
theorem almostHereditaryLindelof_select_image {f : X → Y} (hf : Continuous f)
    {U : Set (Set Y)} (ho : ∀ u ∈ U, IsOpen u) :
    ∃ V ⊆ U, #V ≤ almostHereditaryLindelof X ∧
      ∀ x, f x ∈ ⋃₀ U → f x ∈ ⋃ v ∈ V, closure v := by
  obtain ⟨A, ha, hc⟩ := almostHereditaryLindelof_select
    (fun i : U ↦ f ⁻¹' i.val) fun i ↦ (ho _ i.property).preimage hf
  refine ⟨Subtype.val '' A, image_subset_iff.mpr (fun i _ ↦ i.property),
    mk_image_le.trans ha, fun x hx ↦ ?_⟩
  obtain ⟨u, hu, hx⟩ := mem_sUnion.mp hx
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hc (mem_iUnion.mpr ⟨⟨u, hu⟩, hx⟩))
  exact mem_iUnion₂.mpr ⟨i.val, mem_image_of_mem _ hi,
    closure_minimal (preimage_mono subset_closure) (isClosed_closure.preimage hf) hxi⟩

/-- Continuous images cannot raise almost hereditary Lindelöf degree. -/
theorem almostHereditaryLindelof_le_of_surjective {f : X → Y} (hf : Continuous f)
    (hs : Function.Surjective f) : almostHereditaryLindelof Y ≤ almostHereditaryLindelof X := by
  refine (almostHereditaryLindelof_le_iff (aleph0_le_almostHereditaryLindelof X)).mpr
    fun U ho ↦ ?_
  obtain ⟨V, hs', hm, hc⟩ := almostHereditaryLindelof_select_image hf ho
  refine ⟨V, hs', hm, fun y hy ↦ ?_⟩
  obtain ⟨x, rfl⟩ := hs y
  exact hc x hy

/-- The almost hereditary Lindelöf degree is a topological invariant. -/
theorem almostHereditaryLindelof_homeomorph (e : X ≃ₜ Y) :
    almostHereditaryLindelof X = almostHereditaryLindelof Y :=
  le_antisymm (almostHereditaryLindelof_le_of_surjective e.symm.continuous e.symm.surjective)
    (almostHereditaryLindelof_le_of_surjective e.continuous e.surjective)

/-- Open subspaces cannot raise almost hereditary Lindelöf degree. -/
theorem almostHereditaryLindelof_le_of_openEmbedding {f : X → Y} (hf : IsOpenEmbedding f) :
    almostHereditaryLindelof X ≤ almostHereditaryLindelof Y := by
  refine (almostHereditaryLindelof_le_iff (aleph0_le_almostHereditaryLindelof Y)).mpr
    fun U ho ↦ ?_
  obtain ⟨A, ha, hc⟩ := almostHereditaryLindelof_select
    (fun i : U ↦ f '' i.val) fun i ↦ hf.isOpenMap _ (ho _ i.property)
  refine ⟨Subtype.val '' A, image_subset_iff.mpr (fun i _ ↦ i.property), mk_image_le.trans ha,
    fun x hx ↦ ?_⟩
  obtain ⟨u, hu, hx⟩ := mem_sUnion.mp hx
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hc (mem_iUnion.mpr ⟨⟨u, hu⟩, mem_image_of_mem f hx⟩))
  refine mem_iUnion₂.mpr ⟨i.val, mem_image_of_mem _ hi, ?_⟩
  rwa [hf.isEmbedding.closure_eq_preimage_closure_image]

/-- The degree of a sum is the maximum of the degrees of the two summands. -/
theorem almostHereditaryLindelof_sum (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    almostHereditaryLindelof (X ⊕ Y) = max (almostHereditaryLindelof X)
      (almostHereditaryLindelof Y) := by
  refine le_antisymm ?_ (max_le
    (almostHereditaryLindelof_le_of_openEmbedding IsOpenEmbedding.inl)
    (almostHereditaryLindelof_le_of_openEmbedding IsOpenEmbedding.inr))
  have hκ := (aleph0_le_almostHereditaryLindelof X).trans
    (le_max_left _ (almostHereditaryLindelof Y))
  refine (almostHereditaryLindelof_le_iff hκ).mpr fun U ho ↦ ?_
  obtain ⟨A, ha, hm, hc⟩ := almostHereditaryLindelof_select_image continuous_inl ho
  obtain ⟨B, hb, hn, hd⟩ := almostHereditaryLindelof_select_image continuous_inr ho
  refine ⟨A ∪ B, union_subset ha hb,
    mk_union_le_of_bounds hκ (hm.trans (le_max_left ..)) (hn.trans (le_max_right ..)), ?_⟩
  rintro (x | y) h
  · obtain ⟨u, hu, hx⟩ := mem_iUnion₂.mp (hc x h)
    exact mem_iUnion₂.mpr ⟨u, Or.inl hu, hx⟩
  obtain ⟨u, hu, hy⟩ := mem_iUnion₂.mp (hd y h)
  exact mem_iUnion₂.mpr ⟨u, Or.inr hu, hy⟩

end TopologyByExample.Cardinals
