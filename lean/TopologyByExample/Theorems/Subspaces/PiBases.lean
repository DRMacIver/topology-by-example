/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.SparseTwin002
public import TopologyByExample.Theorems.LeafBundle023

/-!
# Local and global π-bases for inclusions

For a dense image every nonempty open set has nonempty trace. Compactness
of the closure suffices to use the compact countable tightness bound on local
π-bases. In a semiregular ambient space, open representatives of a π-base
of a dense subspace form an ambient π-base.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Subspaces

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : Y → X}

/-- Pull a countable local π-base back along a dense embedding. -/
theorem piCharacter_of_dense [h : CountablePiCharacter X] (hf : IsEmbedding f)
    (hd : DenseRange f) : CountablePiCharacter Y := by
  constructor
  intro y
  obtain ⟨B, ⟨ho, hr⟩, hc⟩ := h.out (f y)
  refine ⟨preimage f '' B, ⟨?_, ?_⟩, hc.image _⟩
  · rintro _ ⟨V, hv, rfl⟩
    obtain ⟨_, hm, z, rfl⟩ := hd.inter_open_nonempty V (ho _ hv).1 (ho _ hv).2
    exact ⟨(ho _ hv).1.preimage hf.continuous, z, hm⟩
  · intro U hu hy
    obtain ⟨W, hw, rfl⟩ := hf.isOpen_iff.mp hu
    obtain ⟨V, hv, hsub⟩ := hr W hw hy
    exact ⟨_, mem_image_of_mem _ hv, preimage_mono hsub⟩

open Cardinals in
/-- A subspace with compact closure in a countably tight R₁ space has countable π-character. -/
theorem piCharacter_of_compactClosure [R1Space X] [CountablyTightSpace X] {S : Set X}
    (hc : IsCompact (closure S)) : CountablePiCharacter S := by
  have := isCompact_iff_compactSpace.mp hc
  have : CountablyTightSpace (closure S) := tightness_eq_aleph0_iff.mp
    (((tightness_le_of_isEmbedding IsEmbedding.subtypeVal).trans_eq
      (tightness_eq_aleph0_iff.mpr (inferInstance : CountablyTightSpace X))).antisymm
        (aleph0_le_tightness _))
  have : CountablePiCharacter (closure S) := pi_of_compact_r1
  exact piCharacter_of_dense (IsEmbedding.inclusion subset_closure)
    ((denseRange_inclusion_iff subset_closure).mpr subset_rfl)

/-- In a semiregular space, lift a countable π-base of a dense subspace to the ambient space. -/
theorem piWeight_of_dense [hs : SemiregularSpace X] [h : CountablePiWeight Y]
    (hf : IsEmbedding f) (hd : DenseRange f) : CountablePiWeight X := by
  obtain ⟨B, ⟨ho, hr⟩, hc⟩ := h.out
  have := hc.to_subtype
  choose V hv trace using fun b : B ↦ hf.isOpen_iff.mp (ho _ b.property).1
  refine ⟨range V, ⟨?_, ?_⟩, countable_range _⟩
  · rintro _ ⟨b, rfl⟩
    obtain ⟨y, hy⟩ := (ho _ b.property).2
    exact ⟨hv b, f y, show y ∈ f ⁻¹' V b by rwa [trace]⟩
  · rintro U hu ⟨x, hx⟩
    obtain ⟨W, hw, hxw, hwu⟩ := hs.isTopologicalBasis.exists_subset_of_mem_open hx hu
    have hwo := hs.isTopologicalBasis.isOpen hw
    obtain ⟨_, hm, y, rfl⟩ := hd.inter_open_nonempty W hwo ⟨x, hxw⟩
    obtain ⟨b, hb, hbw⟩ := hr _ (hwo.preimage hf.continuous) ⟨y, hm⟩
    let i : B := ⟨b, hb⟩
    have hsub : V i ⊆ closure W := (hd.subset_closure_image_preimage_of_isOpen (hv i)).trans
      (closure_mono (image_subset_iff.mpr (by rw [trace]; exact hbw)))
    refine ⟨V i, mem_range_self i, (interior_maximal hsub (hv i)).trans ?_⟩
    rwa [show interior (closure W) = W from hw]

end TopologyByExample.Subspaces
