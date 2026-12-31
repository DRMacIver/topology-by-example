/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Realization.Boundary
public import TopologyByExample.Theorems.PL.Realization.DirectionOrder
public import TopologyByExample.Theorems.PL.Realization.Vertex
public import TopologyByExample.Theorems.PL.ConicalSplit

/-!
# Splittings from conical vertex deletions

Above a face, strict cofaces are the nonempty faces of the link. Below a
face, complements give the opposite of the face order of its boundary.
In both cases deleting the direction of a cover amounts to deleting a
singleton after subdivision. A cone on the original vertex link therefore
supplies the required splitting.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PL

open Set Directions

variable {V : Type*} [Fintype V] [DecidableEq V] {K : PreAbstractSimplicialComplex V}

/-- Every vertex deletion is a cone on its vertex link. -/
def HasConicalDeletions (K : PreAbstractSimplicialComplex V) : Prop :=
  ∀ v, {v} ∈ K → IsCone (range (incl (link_singleton_le_deletion K v)))

variable [Fintype K.faces] {p q : K.faces}

/-- A conical deletion in the link of a face gives the upper conical pair
for any cover of the face. -/
theorem isCone_upper_of_link (h : p ⋖ q) (hc : HasConicalDeletions (link K p.val)) :
    IsCone (part (Ioi p \ {q}) (Ioi q)) := by
  classical
  let a : Ioi p := ⟨q, h.lt⟩
  let e := linkOrderIso K p
  obtain ⟨v, hv⟩ := (covBy_iff_link_singleton p a).mp h
  have hmem : {v} ∈ link K p.val := hv ▸ (e a).property
  refine isCone_part_of_relabel e.toEquiv ?_ a ?_
    (isCone_subdivision_vertex (e a) hv (hc v hmem))
  · exact fun _ _ ↦ (or_congr e.le_iff_le e.le_iff_le).symm
  · exact fun i ↦ (show a < i ↔ e a < e i from e.lt_iff_lt.symm)

/-- A conical deletion in the simplex boundary gives the lower conical pair. -/
theorem isCone_lower_of_boundary (h : p ⋖ q)
    (hc : HasConicalDeletions (simplexBoundary q.val)) :
    IsCone (part (Iio q \ {p}) (Iio p)) := by
  classical
  let a : Iio q := ⟨p, h.lt⟩
  let e := boundaryOrderIso K q
  let f := OrderDual.toDual.trans e.toEquiv
  obtain ⟨v, hv⟩ := (covBy_iff_boundary_singleton q a).mp h
  have hmem : {v} ∈ simplexBoundary q.val := hv ▸ (f a).property
  refine isCone_part_of_relabel f ?_ a ?_
    (isCone_subdivision_vertex (f a) hv (hc v hmem))
  · intro i j
    exact or_comm.trans (or_congr e.le_iff_le e.le_iff_le).symm
  · exact fun i ↦ (show OrderDual.toDual a < OrderDual.toDual i ↔
      e (OrderDual.toDual a) < e (OrderDual.toDual i) from e.lt_iff_lt.symm)

/-- Signed coordinates above the lower end of a cover. -/
theorem upperSplit_of_link (h : p ⋖ q) (hc : HasConicalDeletions (link K p.val)) :
    Nonempty (Split (Ioi p) q (Ioi q)) := by
  refine split_of_conical h.lt (fun i hi ↦ ⟨lt_trans h.lt hi, ne_of_gt hi⟩) ?_
    (isCone_upper_of_link h hc)
  intro i hi
  have hn : i ≠ q := hi.2
  exact ⟨fun g ↦ Or.inl (le_of_lt g), fun g ↦ g.elim
    (fun g ↦ lt_of_le_of_ne g hn.symm)
    (fun g ↦ (h.2 hi.1 (lt_of_le_of_ne g hn)).elim)⟩

/-- Signed coordinates below the upper end of a cover. -/
theorem lowerSplit_of_boundary (h : p ⋖ q)
    (hc : HasConicalDeletions (simplexBoundary q.val)) :
    Nonempty (Split (Iio q) p (Iio p)) := by
  refine split_of_conical h.lt (fun i hi ↦ ⟨lt_trans hi h.lt, ne_of_lt hi⟩) ?_
    (isCone_lower_of_boundary h hc)
  intro i hi
  have hn : i ≠ p := hi.2
  exact ⟨fun g ↦ Or.inr (le_of_lt g), fun g ↦ g.elim
    (fun g ↦ (h.2 (lt_of_le_of_ne g hn.symm) hi.1).elim)
    (fun g ↦ lt_of_le_of_ne g hn)⟩

end TopologyByExample.PL
