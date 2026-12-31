/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Realization.Faces

/-!
# The face order below a simplex

Strict subfaces of a simplex form its boundary. Taking complements reverses
their order and identifies the facets with singleton faces. This exchanges
the lower direction at a covering pair with an upper direction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PL

open Finset

variable {V : Type*} {K : PreAbstractSimplicialComplex V} {s t : Finset V} {v : V}

/-- The abstract boundary complex of the simplex with vertex set s. -/
def simplexBoundary (s : Finset V) : PreAbstractSimplicialComplex V where
  faces := {t | t.Nonempty ∧ t ⊂ s}
  isRelLowerSet_faces := fun {_} h ↦
    ⟨h.1, fun _ hut hu ↦ ⟨hu, lt_of_le_of_lt hut h.2⟩⟩

@[simp] theorem mem_simplexBoundary :
    t ∈ simplexBoundary s ↔ t.Nonempty ∧ t ⊂ s := Iff.rfl

/-- Subfaces of a given face are all faces of the original complex. -/
theorem simplexBoundary_le (hs : s ∈ K) : simplexBoundary s ≤ K :=
  fun _ ht ↦ face_of_subset hs ht.2.1 ht.1

variable [DecidableEq V]

/-- The link of a vertex of a simplex boundary is the boundary on the remaining vertices. -/
theorem link_simplexBoundary (hv : v ∈ s) :
    link (simplexBoundary s) {v} = simplexBoundary (s.erase v) := by
  refine SetLike.ext fun t ↦ ?_
  rw [mem_link_singleton, mem_simplexBoundary, mem_simplexBoundary]
  constructor
  · rintro ⟨ht, hn, _, hts⟩
    refine ⟨ht, subset_erase.mpr ⟨Subset.trans (subset_insert _ _) hts.1, hn⟩, fun h ↦ hts.2 ?_⟩
    exact (erase_subset_iff_of_mem (mem_insert_self _ _)).mp
      (Subset.trans h (subset_insert _ _))
  · rintro ⟨ht, hts, hn⟩
    obtain ⟨hs, hvt⟩ := subset_erase.mp hts
    refine ⟨ht, hvt, insert_nonempty _ _, insert_subset hv hs, fun h ↦ hn ?_⟩
    intro i hi
    rcases mem_insert.mp (h (mem_of_mem_erase hi)) with he | he
    · exact ((mem_erase.mp hi).1 he).elim
    exact he

/-- Complementation identifies the order dual of the strict lower interval
of a face with the face order of its boundary. -/
def boundaryOrderIso (K : PreAbstractSimplicialComplex V) (q : K.faces) :
    (Set.Iio q)ᵒᵈ ≃o (simplexBoundary q.val).faces where
  toFun p := ⟨q.val \ p.ofDual.val.val, sdiff_nonempty.mpr (not_le_of_gt p.ofDual.property),
    sdiff_ssubset (le_of_lt p.ofDual.property) (face_nonempty p.ofDual.val.property)⟩
  invFun t := OrderDual.toDual ⟨⟨q.val \ t.val, face_of_subset q.property sdiff_subset
    (sdiff_nonempty.mpr t.property.2.2)⟩, sdiff_ssubset t.property.2.1 t.property.1⟩
  left_inv p := congrArg OrderDual.toDual
    (Subtype.ext (Subtype.ext (Finset.sdiff_sdiff_eq_self (le_of_lt p.ofDual.property))))
  right_inv t := Subtype.ext (Finset.sdiff_sdiff_eq_self t.property.2.1)
  map_rel_iff' := fun {x y} ↦
    sdiff_subset_sdiff_iff_subset (le_of_lt x.ofDual.property) (le_of_lt y.ofDual.property)

@[simp] theorem boundaryOrderIso_apply (q : K.faces) (p : Set.Iio q) :
    (boundaryOrderIso K q (OrderDual.toDual p)).val = q.val \ p.val.val := rfl

/-- The facets are exactly the faces whose complements are singletons. -/
theorem covBy_iff_boundary_singleton (q : K.faces) (p : Set.Iio q) :
    p.val ⋖ q ↔ ∃ v, (boundaryOrderIso K q (OrderDual.toDual p)).val = {v} := by
  rw [face_covBy_iff, covBy_iff_card_sdiff_eq_one, card_eq_one, boundaryOrderIso_apply]
  exact and_iff_right (le_of_lt p.property)

end TopologyByExample.PL
