/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Realization.Maximum
public import TopologyByExample.Theorems.PL.Realization.Deletion

/-!
# Conical vertex deletions survive barycentric subdivision

In barycentric coordinates, deleting the vertex of the subdivision
corresponding to an original vertex truncates its star. The upper link
corresponds to the cut. The collar description therefore transports a cone
on the original link to a cone on the subdivided link.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PL

open Set

variable {V : Type*} [Fintype V] {K : PreAbstractSimplicialComplex V} [Fintype K.faces] {v : V}

/-- Subdivision identifies the deletion of a singleton face with the
corresponding truncation of the original space. -/
def subdivisionDeletion (a : K.faces) (ha : a.val = {v}) :
    {w : McCord.Realization K.faces // w.weight a = 0} ≃ₜ Truncation K v :=
  (subdivisionHomeomorph K).subtype (fun w ↦ subdivision_deletion_iff w a ha)

theorem subdivisionDeletion_val (a : K.faces) (ha : a.val = {v})
    (w : {w : McCord.Realization K.faces // w.weight a = 0}) :
    (subdivisionDeletion a ha w).val = subdivisionHomeomorph K w.val := rfl

/-- The upper link in the face order maps precisely to the new cut. -/
theorem subdivisionDeletion_mem_cut (a : K.faces) (ha : a.val = {v})
    (w : {w : McCord.Realization K.faces // w.weight a = 0}) :
    subdivisionDeletion a ha w ∈ Truncation.cut K v ↔
      ∀ i, 0 < w.val.weight i → a < i :=
  subdivision_link_iff w.val a ha w.property

variable [DecidableEq V]

/-- If a vertex deletion is a cone on the original link, the deletion of
the same vertex after subdivision is a cone on its upper link. -/
theorem isCone_subdivision_vertex (a : K.faces) (ha : a.val = {v})
    (h : IsCone (range (incl (link_singleton_le_deletion K v)))) :
    IsCone {w : {w : McCord.Realization K.faces // w.weight a = 0} |
      ∀ i, 0 < w.val.weight i → a < i} := by
  have hv : {v} ∈ K := ha ▸ a.property
  refine (Truncation.isCone_cut hv h).congr (subdivisionDeletion a ha).symm fun x ↦ ?_
  have he := subdivisionDeletion_mem_cut a ha ((subdivisionDeletion a ha).symm x)
  rw [Homeomorph.apply_symm_apply] at he
  exact he.symm

/-- A relative homeomorphism of the original deletion to the cone on the
link suffices to identify the conical pair after subdivision. -/
theorem isCone_subdivision_of_homeomorph (a : K.faces) (ha : a.val = {v})
    (f : Realization (deletion K v) ≃ₜ Realization (cone (link K {v}) v))
    (hf : ∀ x : Realization (link K {v}), (f (incl (link_singleton_le_deletion K v) x)).val =
      x.val) :
    IsCone {w : {w : McCord.Realization K.faces // w.weight a = 0} |
      ∀ i, 0 < w.val.weight i → a < i} :=
  isCone_subdivision_vertex a ha (isCone_deletion_of_homeomorph f hf)

end TopologyByExample.PL
