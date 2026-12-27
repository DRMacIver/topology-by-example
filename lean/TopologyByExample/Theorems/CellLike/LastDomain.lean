/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.FaceLast
public import TopologyByExample.Theorems.CellLike.LowerCone

/-!
# Inverse images of faces under the last-vertex map

The face poset above a nonempty face s contracts toward s
by intersecting each face with s. The intersection is nonempty
because the original last vertex survives.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open McCord (Realization compactSpace_realization)

namespace Poly

variable {P Q R : Type} [PartialOrder P] [Fintype P] [PartialOrder Q] [Fintype Q]
  [PartialOrder R] [Fintype R]

variable {s : Finset P}

open Classical in
/-- Faces whose last vertex belongs to s. -/
def above (s : Finset P) : Finset (Faces P) :=
  Finset.univ.filter fun A ↦ lastVertex P A ∈ s

theorem mem_above {A : Faces P} : A ∈ above s ↔ lastVertex P A ∈ s := by
  classical
  simp [above]

theorem in_above {A : Faces P} (h : vset A ⊆ s) : A ∈ above s :=
  mem_above.mpr (h (last_mem A))

section

variable [DecidableEq P]

/-- Intersect with the chosen carrier, retaining the original last vertex. -/
def meetFace (A : above s) : Faces P :=
  pack (vset A.val ∩ s) ((vset_face A.val).mono Finset.inter_subset_left)
    ⟨lastVertex P A.val, Finset.mem_inter.mpr ⟨last_mem A.val, mem_above.mp A.property⟩⟩

theorem meet_vertices (A : above s) : vset (meetFace A) = vset A.val ∩ s :=
  vset_pack _ _ _

/-- The monotone common lower map. -/
def meetOrder (s : Finset P) : above s →o above s where
  toFun A := ⟨meetFace A, in_above (by rw [meet_vertices]; exact Finset.inter_subset_right)⟩
  monotone' := by
    intro A B h
    change meetFace A ≤ meetFace B
    rw [← vset_le, meet_vertices, meet_vertices]
    exact Finset.inter_subset_inter (vset_le.mpr h) (Finset.Subset.refl _)

end

theorem acyclic_above (hs : Flags.Face s) (he : s.Nonempty) : Acyclic (Flags (above s)) := by
  classical
  let p : above s := ⟨pack s hs he, in_above (vset_pack _ _ _).subset⟩
  apply Flags.acyclic_of_lower p (meetOrder s)
  · intro A
    change meetFace A ≤ A.val
    rw [← vset_le, meet_vertices]
    exact Finset.inter_subset_left
  · intro A
    change meetFace A ≤ pack s hs he
    rw [← vset_le, meet_vertices, vset_pack]
    exact Finset.inter_subset_right

end Poly

end TopologyByExample.CellLike
