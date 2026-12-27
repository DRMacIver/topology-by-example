/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BooleanLipham.Crossing

/-!
# The essential coordinates of a cut

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.BooleanLipham

open Set Topology TopologicalSpace Function Cardinal BiconnectedGroups

variable {X : Type} [TopologicalSpace X]

/-- One coordinate and a set of parameters describing the others. -/
@[expose] def read (i : Coordinate) (J : Set Coordinate) (x : Coordinate → X) : X × (J → X) :=
  (x i, fun j ↦ x j.val)

theorem cont_read (i : Coordinate) (J : Set Coordinate) :
    Continuous (read (X := X) i J) :=
  (continuous_apply i).prodMk (continuous_pi fun j ↦ continuous_apply j.val)

variable [Zero X] {i : Coordinate} {J : Set Coordinate}

open Classical in
/-- Extend by zero outside the selected coordinates. -/
@[expose] def fill (i : Coordinate) (J : Set Coordinate) (p : X × (J → X))
    (k : Coordinate) : X :=
  if k = i then p.1 else if h : k ∈ J then p.2 ⟨k, h⟩ else 0

theorem cont_fill (i : Coordinate) (J : Set Coordinate) :
    Continuous (fill (X := X) i J) := by
  classical
  apply continuous_pi
  intro k
  by_cases he : k = i
  · simpa [fill, he] using (continuous_fst (Y := J → X) (X := X))
  by_cases hk : k ∈ J
  · simpa [fill, he, hk, comp_def] using
      ((continuous_apply (A := fun _ : J ↦ X) (⟨k, hk⟩ : J)).comp (continuous_snd (X := X)))
  · simp [fill, he, hk, continuous_const]

omit [TopologicalSpace X] in
theorem fill_i (p : X × (J → X)) : fill i J p i = p.1 := by simp [fill]

omit [TopologicalSpace X] in
theorem fill_j (p : X × (J → X)) (hi : i ∉ J) (j : J) : fill i J p j.val = p.2 j := by
  have hn : j.val ≠ i := fun h ↦ hi (h ▸ j.property)
  simp [fill, hn, j.property]

omit [TopologicalSpace X] in
theorem read_surjective (hi : i ∉ J) : Surjective (read (X := X) i J) :=
  fun p ↦ ⟨fill i J p, Prod.ext (fill_i p) (funext (fill_j p hi))⟩

variable (C : Cut Coordinate X) (i : Coordinate)

/-- The parameters other than the chosen essential coordinate. -/
abbrev rest := C.essential \ {i}

/-- One open side in the countable product. -/
abbrev west := fill i (rest C i) ⁻¹' C.left

/-- The other open side. -/
abbrev east := fill i (rest C i) ⁻¹' C.right

omit [Zero X] in
theorem not_rest : i ∉ rest C i := fun h ↦ h.2 rfl

theorem read_eq (x : Coordinate → X) :
    EqOn (fill i (rest C i) (read i (rest C i) x)) x C.essential := by
  intro k hk
  by_cases h : k = i
  · subst k; exact fill_i _
  · exact fill_j _ (not_rest C i) ⟨k, hk, h⟩

theorem west_mem {x : Coordinate → X} (h : x ∈ C.left) :
    read i (rest C i) x ∈ west C i :=
  C.left_mem h (read_eq C i x).symm

theorem east_mem {x : Coordinate → X} (h : x ∈ C.right) :
    read i (rest C i) x ∈ east C i :=
  C.swap.left_mem h fun k hk ↦ by
    obtain ⟨a, ha, b, hb, he⟩ := hk
    exact (read_eq C i x).symm ⟨b, hb, a, ha, fun _ hl ↦ (he _ hl).symm⟩

theorem west_open : IsOpen (west C i) := C.left_open.preimage (cont_fill _ _)

theorem east_open : IsOpen (east C i) := C.right_open.preimage (cont_fill _ _)

theorem west_east : Disjoint (west C i) (east C i) := C.disjoint.preimage _

theorem dense_sides {G : Set (Coordinate → X)} (hd : Dense G)
    (hs : ∀ x ∈ G, x ∈ C.left ∨ x ∈ C.right) :
    Dense (west C i ∪ east C i) := by
  rw [dense_iff_inter_open]
  intro U hu hn
  obtain ⟨x, hx, h⟩ := hd.exists_mem_open (hu.preimage (cont_read i (rest C i)))
    (hn.preimage (read_surjective (not_rest C i)))
  exact ⟨_, h, (hs x hx).imp (west_mem C i) (east_mem C i)⟩

theorem has_seam [PreconnectedSpace X] (hi : i ∈ C.essential)
    (hg : Dense (good (west C i) (east C i))) : (seam (west C i) (east C i)).Nonempty := by
  obtain ⟨x, hx, y, hy, he⟩ := hi
  have hy' : (y i, fun j : ↥(rest C i) ↦ x j.val) ∈ east C i := by
    rw [show (fun j : ↥(rest C i) ↦ x j.val) = (fun j ↦ y j.val) from
      funext fun j ↦ he _ j.property.2]
    exact east_mem C i hy
  exact seam_nonempty (west_open C i) (east_open C i) hg (west_mem C i hx) hy'

end TopologyByExample.BooleanLipham
