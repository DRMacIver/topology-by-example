/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Surface.Rim
public import TopologyByExample.Theorems.PL.Surface.Spanned

/-!
# Attaching loci of the elementary disk shellings

A new triangle meets the old disk along the exposed attaching edges
and their faces. The new boundary is contained in the union of this
triangle with the old boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

open Bistellar

namespace Surface

variable {V : Type*} [Finite V] [DecidableEq V] {A : Finset (Finset V)}
  {t : Finset V} {a b c w : V}

/-- Any new exposed face lies in the new triangle or the old boundary. -/
theorem new_boundary_le (ht : t ∉ A) :
    spanned (rim (insert t A)) ≤ simplex t ⊔ spanned (rim A) := by
  rintro s ⟨hne, e, he, hse⟩
  rcases (exposed_insert_iff ht).mp (mem_rim.mp he) with ⟨_, het, _⟩ | ⟨her, _⟩
  · exact Or.inl ⟨hne, Subset.trans hse het⟩
  · exact Or.inr ⟨hne, e, mem_rim.mpr her, hse⟩

/-- A flap with a fresh vertex meets the old disk on the boundary. -/
theorem edge_inter_le (he : Exposed A {a, b}) (hc : {c} ∉ spanned A) :
    spanned A ⊓ simplex {a, b, c} ≤ spanned (rim A) := by
  rintro s ⟨hs, hne, hst⟩
  have hcs : c ∉ s := fun g ↦ notMem_spanned_of_vertex hc g hs
  rw [pair_comm b c, insert_comm a c, subset_insert_iff_of_notMem hcs] at hst
  exact ⟨hne, _, mem_rim.mpr he, hst⟩

/-- A triangle filling a corner meets the old disk on the boundary. -/
theorem corner_inter_le (hx : Exposed A {a, c}) (hy : Exposed A {b, c})
    (he : {a, b} ∉ spanned A) :
    spanned A ⊓ simplex {a, b, c} ≤ spanned (rim A) := by
  rintro s ⟨hs, hne, hst⟩
  by_cases ha : a ∈ s
  · have hb : b ∉ s := fun g ↦ he (face_of_subset hs
      (insert_subset ha (singleton_subset_iff.mpr g)) (insert_nonempty _ _))
    rw [insert_comm a b, subset_insert_iff_of_notMem hb] at hst
    exact ⟨hne, _, mem_rim.mpr hx, hst⟩
  · rw [subset_insert_iff_of_notMem ha] at hst
    exact ⟨hne, _, mem_rim.mpr hy, hst⟩

/-- A new face cannot already occur in the cone on the old boundary. -/
theorem notMem_cone_boundary (ht : t ∉ spanned A) (hne : t.Nonempty) (hw : w ∉ t) :
    insert w t ∉ cone (spanned (rim A)) w := by
  rw [mem_cone, erase_insert hw]
  exact fun g ↦ ht (boundary_le A (g.2.resolve_left hne.ne_empty))

end Surface

end TopologyByExample.PL
