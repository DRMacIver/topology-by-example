/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Theorems.StarCovering

/-!
# Star-Lindelöfness with separable neighbourhoods

Replace a countable subfamily of a suitable refinement by a countable
set of points whose closure contains its union.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.StarCover

/-- In a locally separable space, star-Lindelöfness gives a countable point star. -/
theorem StarLindelof.strongly_of_locallySeparable {X : Type*} [TopologicalSpace X]
    [h : LocallySeparableSpace X] (hs : StarLindelof X) : StronglyStarLindelof X := by
  intro 𝒰 ho hc
  let 𝒱 := {V : Set X | IsOpen V ∧ IsSeparable V ∧ ∃ U ∈ 𝒰, V ⊆ U}
  have hv : ⋃₀ 𝒱 = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨U, hu, hx⟩ := covered hc x
    obtain ⟨S, hn, ht⟩ := h.out x
    refine mem_sUnion.mpr ⟨U ∩ interior S, ⟨(ho U hu).inter isOpen_interior,
      (IsSeparable.of_subtype S).mono (inter_subset_right.trans interior_subset),
      U, hu, inter_subset_left⟩, hx, mem_interior_iff_mem_nhds.mpr hn⟩
  obtain ⟨𝒲, hw, hk, he⟩ := hs 𝒱 (fun _ h ↦ h.1) hv
  have : Countable 𝒲 := hk
  have hsep : IsSeparable (⋃₀ 𝒲) := by
    rw [sUnion_eq_iUnion]
    exact IsSeparable.iUnion fun W ↦ (hw W.property).2.1
  obtain ⟨D, hd, hm⟩ := hsep
  refine ⟨D, hd, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨V, hv, hx, y, hy, hyv⟩ := mem_star.mp (he.symm.subset (mem_univ x))
  obtain ⟨U, hu, ht⟩ := hv.2.2
  obtain ⟨z, hzu, hzd⟩ := mem_closure_iff.mp (hm hy) U (ho U hu) (ht hyv)
  exact mem_star.mpr ⟨U, hu, ht hx, z, hzd, hzu⟩

end TopologyByExample.StarCover
