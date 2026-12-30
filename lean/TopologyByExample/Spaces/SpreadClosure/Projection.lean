/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SpreadClosure.RigidGround

/-!
# The projection to the Cantor space meets every label

A layer is dense and countably compact. Its image in Cantor
space is therefore the whole space. Conversely every nonempty
open set in the domain contains the full inverse image of a
nonempty open set in Cantor space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SpreadClosure

open Cardinal hiding univ

/-- A full layer in the original topology is countably compact. -/
theorem label_compact {X P : Type} [TopologicalSpace X] [T1Space X] {ℓ : X → P}
    [Spread ℓ] (p : P) : IsCountablyCompact {x | ℓ x = p} := by
  refine isCountablyCompact_iff_infinite_subset_has_accPt.mpr fun B _ hi ↦ ?_
  exact Spread.exists_accPt (ℓ := ℓ) B hi p

/-- The projection inherited from the absolute. -/
def code (x : FixedBase) : ℕ → Bool := IliadisAbsolute.proj x.val

/-- The projection is continuous in the ground topology. -/
theorem continuous_code : Continuous code :=
  IliadisAbsolute.continuous_proj.comp continuous_subtypeVal

/-- A whole inverse image fits inside any nonempty open set. -/
theorem code_refine {U : Set FixedBase} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ V : Set (ℕ → Bool), IsOpen V ∧ V.Nonempty ∧ code ⁻¹' V ⊆ U := by
  obtain ⟨W,hw,rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨x,hx⟩ := hn
  obtain ⟨_,⟨a,rfl⟩,ha,hs⟩ :=
    IliadisAbsolute.isTopologicalBasis_preimage_clopen.exists_subset_of_mem_open
      (show x.val ∈ W from hx) hw
  exact ⟨a.val,a.property.isOpen,
    (IliadisAbsolute.preimage_clopen_nonempty_iff a).mp ⟨x.val,ha⟩,
    fun _ h ↦ hs (IliadisAbsolute.preimage_proj_subset_preimage_clopen a h)⟩

/-- Every binary sequence occurs in every layer. -/
theorem code_full (u : ℕ → Bool) (p : Mark) : ∃ x, fixedMark x = p ∧ code x = u := by
  have hd : DenseRange code := IliadisAbsolute.proj_surjective.denseRange.comp
    rigid_choice.choose_spec.1.denseRange_subtypeVal IliadisAbsolute.continuous_proj
  have hc := ((label_compact (ℓ := fixedMark) p).image continuous_code).isCompact.isClosed
  change u ∈ code '' {x | fixedMark x = p}
  rw [← hc.closure_eq]
  refine mem_closure_iff.mpr fun V hv hu ↦ ?_
  obtain ⟨_,hz,x,rfl⟩ := mem_closure_iff.mp (hd u) V hv hu
  obtain ⟨y,hy,he⟩ := Layered.exists_mem_layer (ℓ := fixedMark)
    (hv.preimage continuous_code) ⟨x,hz⟩ p
  exact ⟨code y,hy,y,he,rfl⟩

end TopologyByExample.SpreadClosure
