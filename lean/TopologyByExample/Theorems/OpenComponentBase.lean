/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicity
public import TopologyByExample.Theorems.LocalHomotopy

/-!
# A locally countable base from open components

Take one countable base per component. Each point has an open
neighbourhood avoiding every base from the other components.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.LocalHomotopy

variable {X : Type*} [TopologicalSpace X]


/-- Open second countable components give a locally countable base. -/
theorem base_of_components (h : OpenComponents X)
    (hs : ∀ x : X, SecondCountableTopology (connectedComponent x)) :
    HasLocallyCountableBase X := by
  classical
  let I := ↥(range (connectedComponent (α := X)))
  have hc (i : I) : IsOpen i.val ∧ SecondCountableTopology i.val := by
    obtain ⟨x, he⟩ := i.property
    rw [← he]
    exact ⟨components_iff.mp h x, hs x⟩
  have ex (i : I) : ∃ b : Set (Set i.val), b.Countable ∧ IsTopologicalBasis b := by
    have := (hc i).2
    obtain ⟨b, hb, -, hb'⟩ := exists_countable_basis i.val
    exact ⟨b, hb, hb'⟩
  choose b hb hb' using ex
  let B (i : I) := (fun s : Set i.val ↦ Subtype.val '' s) '' b i
  let c (x : X) : I := ⟨connectedComponent x, mem_range_self _⟩
  refine ⟨⋃ i, B i, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩
  · intro V hV
    obtain ⟨i, W, hw, rfl⟩ := mem_iUnion.mp hV
    exact (hc i).1.isOpenMap_subtypeVal _ ((hb' i).isOpen hw)
  · intro x U hx hu
    let y : (c x).val := ⟨x, mem_connectedComponent⟩
    obtain ⟨W, hw, hwy, hs⟩ := (hb' (c x)).exists_subset_of_mem_open
      (show y ∈ Subtype.val ⁻¹' U from hx) (hu.preimage continuous_subtypeVal)
    exact ⟨_, mem_iUnion.mpr ⟨c x, W, hw, rfl⟩, ⟨y, hwy, rfl⟩, image_subset_iff.mpr hs⟩
  · intro x
    refine ⟨(c x).val, (hc (c x)).1.mem_nhds mem_connectedComponent,
      ((hb (c x)).image (fun s ↦ Subtype.val '' s)).mono ?_⟩
    rintro V ⟨hv, z, hz, hzx⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hv
    have hzi : z ∈ i.val := by
      obtain ⟨W, _, rfl⟩ := hi
      obtain ⟨a, _, rfl⟩ := hz
      exact a.property
    have he : i = c x := by
      apply Subtype.ext
      obtain ⟨y, hy⟩ := i.property
      rw [← hy] at hzi ⊢
      exact (connectedComponent_eq hzi).trans (connectedComponent_eq hzx).symm
    exact (he ▸ hi : V ∈ B (c x))

end TopologyByExample.LocalHomotopy
