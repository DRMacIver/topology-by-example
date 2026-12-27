/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScreenableWings.Wing

/-!
# Choosing the wings of an open refinement

At each sequence choose the least length of a basic neighbourhood refining
the given cover. This length is constant throughout its cylinder. The chosen
neighbourhoods are made constant there too, and include the length label.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function TopologicalSpace

namespace TopologyByExample.ScreenableWings

open Space

variable {A : Set (Set Space)} {s t : Bool} {x y : F} {n : ℕ}

private def Suitable (A : Set (Set Space)) (s : Bool) (x : F) (n : ℕ) :=
  ∃ L, Fits x n L ∧ ∃ U ∈ A, wing s x n L ⊆ U

private theorem Suitable.recentre (h : Suitable A s x n) (he : Same n x y) :
    Suitable A s y n := by
  obtain ⟨L, hl, U, hu, hw⟩ := h
  exact ⟨L, hl.recentre he, U, hu, (hl.wing_sub he).trans hw⟩

/-- A choice of wings, with the length demanded as a label. -/
structure Chosen where
  /-- Lengths on each side. -/
  g : Bool → Label
  /-- Label sets on each side. -/
  L : Bool → F → Finset Label
  /-- All the chosen labels are constant on the associated cylinders. -/
  fits : ∀ s x, Fits x (g s x) (L s x)
  /-- The chosen labels include the length. -/
  demands : ∀ s x, g s ∈ L s x
  /-- The labels picked are the same throughout a cylinder. -/
  uniform : ∀ s x y, Same (g s x) x y → L s x = L s y

namespace Chosen

variable (C : Chosen)

/-- A chosen wing. -/
def W (s : Bool) (x : F) := wing s x (C.g s x) (C.L s x)

theorem opened (s x) : IsOpen (C.W s x) := (C.fits s x).opened s

theorem mem (s x) : vertex s x ∈ C.W s x := centre _ _ _ _

theorem constant (h : Same (C.g s x) x y) : C.g s y = C.g s x :=
  (C.fits s x).2 _ (C.demands s x) y h

theorem equal (h : Same (C.g s x) x y) : C.W s x = C.W s y := by
  unfold W
  rw [C.constant h, ← C.uniform s x y h]
  exact Subset.antisymm (((C.fits s x).recentre h).wing_sub h.symm) ((C.fits s x).wing_sub h)

private theorem equal_of_common {z : F}
    (hx : Same (C.g s x) x z) (hy : Same (C.g s y) y z) :
    C.W s x = C.W s y := (C.equal hx).trans (C.equal hy).symm

theorem pairwise (s : Bool) : (range (C.W s)).PairwiseDisjoint id := by
  rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hne
  apply disjoint_left.mpr
  rintro (⟨t, z⟩ | e) hx hy
  · exact hne (C.equal_of_common hx.2 hy.2)
  exact hne (C.equal_of_common hx.2.1 hy.2.1)

end Chosen

theorem select (ho : ∀ U ∈ A, IsOpen U) (hc : ⋃₀ A = univ) :
    ∃ C : Chosen, ∀ s x, ∃ U ∈ A, C.W s x ⊆ U := by
  classical
  have ex (s x) : ∃ n, Suitable A s x n := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ (vertex s x))
    obtain ⟨n, L, hl, hw⟩ := open_iff.mp (ho U hu) s x hx
    exact ⟨n, L, hl, U, hu, hw⟩
  let g (s x) := Nat.find (ex s x)
  have spec (s x) : Suitable A s x (g s x) := Nat.find_spec (ex s x)
  have eq (s x y) (he : Same (g s x) x y) : g s y = g s x := by
    have h : g s y ≤ g s x := Nat.find_min' (ex s y) ((spec s x).recentre he)
    exact h.antisymm (Nat.find_min' (ex s x) ((spec s y).recentre (he.symm.shorten h)))
  choose L hl hv using fun s x ↦ (show ∃ L, Fits x (g s x) L ∧
      ∃ U ∈ A, wing s x (g s x) L ⊆ U from spec s x)
  let r (s x) : F := fun i ↦ if i < g s x then x i else ⊥
  have hr (s x) : Same (g s x) x (r s x) := fun _ hi ↦ (ite_eq_left hi).symm
  have hr' (s x y) (he : Same (g s x) x y) : r s x = r s y := by
    funext i
    simp only [r, eq s x y he]
    split
    · exact he i ‹_›
    rfl
  have hL (s x) : Fits x (g s x) (L s (r s x)) ∧
      ∃ U ∈ A, wing s x (g s x) (L s (r s x)) ⊆ U := by
    have h := hl s (r s x)
    obtain ⟨U, hu, hw⟩ := hv s (r s x)
    rw [eq _ _ _ (hr s x)] at h hw
    exact ⟨h.recentre (hr s x).symm, U, hu, (h.wing_sub (hr s x).symm).trans hw⟩
  let C : Chosen := {
    g := g
    L := fun s x ↦ insert (g s) (L s (r s x))
    fits := fun s x ↦ (hL s x).1.add _ (eq s x)
    demands := fun _ _ ↦ Finset.mem_insert_self _ _
    uniform := fun s x y he ↦ by rw [hr' _ _ _ he] }
  refine ⟨C, fun s x ↦ ?_⟩
  obtain ⟨U, hu, hw⟩ := (hL s x).2
  exact ⟨U, hu, (wing_mono le_rfl (Finset.subset_insert _ _)).trans hw⟩

end TopologyByExample.ScreenableWings
