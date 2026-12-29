/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Subgroup
public import TopologyByExample.Theorems.TriangleGroups.NoExtension

/-!
# The derived group of a central extension

For an arbitrary central extension of the alternating group, every
element differs by a central factor from a commutator product.
The derived group is therefore perfect, and a lift of a double
transposition in that group suffices for the extension test.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Equiv Subgroup
open scoped commutatorElement

namespace TopologyByExample.TriangleGroups.Marked

open Letters

variable {E : Type*} [Group E] (f : E →* Perm (Fin 17)) (hf : f.range = G)

include hf

theorem derived_image : (commutator E).map f = G := by
  have h : Group.IsPerfect G := range_first ▸ Group.IsPerfect.range first_realizes.hom
  rw [map_commutator_eq, hf, Subgroup.commutator_eq_self]

variable (hc : f.ker ≤ center E)

include hc

theorem derived_perfect : Group.IsPerfect (commutator E) := by
  have he (x : E) : ∃ y ∈ commutator E, f y = f x := by
    change f x ∈ (commutator E).map f
    rw [derived_image f hf, ← hf]
    exact ⟨x, rfl⟩
  rw [Subgroup.isPerfect_iff]
  refine le_antisymm (commutator_le_left _ _) (commutator_le.mpr ?_)
  intro x _ y _
  obtain ⟨x', hx', hx⟩ := he x
  obtain ⟨y', hy', hy⟩ := he y
  rw [Extension.commutator_congr hc hx.symm hy.symm]
  exact commutator_mem_commutator hx' hy'

theorem derived_kernel (s : E) (hs : f s = a) (hs₂ : s ^ 2 = 1)
    (hs' : s ∈ commutator E) {x : E} (hx : f x = 1) (hx' : x ∈ commutator E) : x = 1 := by
  have := derived_perfect f hf hc
  let q := f.comp (commutator E).subtype
  have hq : q.range = G := by
    rw [← derived_image f hf]
    rw [show q = f.comp (commutator E).subtype from rfl, MonoidHom.range_comp, range_subtype]
  have hq' : q.ker ≤ center (commutator E) := by
    intro z hz
    exact mem_center_iff.mpr fun w ↦
      Subtype.ext (mem_center_iff.mp (hc (show z.val ∈ f.ker from hz)) w)
  have he : (⟨x, hx'⟩ : commutator E) = 1 :=
    no_extension q hq hq' ⟨s, hs'⟩ hs (Subtype.ext hs₂) hx
  exact congrArg Subtype.val he

end TopologyByExample.TriangleGroups.Marked
