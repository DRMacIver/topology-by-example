/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Rows
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# A chain without a common specialization on each row

The complements of singleton closures along the spine form an
increasing open cover. Sending a point to the first point of the
chain whose closure misses it gives a continuous map without fixed
points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.CoreCube.Space

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]

/-- The strict specialization chain starting just beyond the branch. -/
def spineTail (r : A.Index) (n : ℕ) : Space A S T := row r (some (A.code r + n + 1))

/-- The order of the tail indices gives specializations along the spine. -/
theorem spineTail_specializes (r : A.Index) {n m : ℕ} (h : n ≤ m) :
    (spineTail r n : Space A S T) ⤳ spineTail r m :=
  row_specializes.mpr (Nat.succ_le_succ (Nat.add_le_add_left h _))

/-- An open set omitting the spine tail starting at the indicated position. -/
def spineWindow (r : A.Index) (n : ℕ) : Set (Space A S T) :=
  (closure {spineTail r n})ᶜ

/-- Each window is open. -/
theorem open_spineWindow (r : A.Index) (n : ℕ) :
    IsOpen (spineWindow r n : Set (Space A S T)) := isClosed_closure.isOpen_compl

/-- A window misses its defining point. -/
theorem spineTail_not_mem (r : A.Index) (n : ℕ) :
    (spineTail r n : Space A S T) ∉ spineWindow r n :=
  fun h ↦ h (subset_closure (mem_singleton _))

/-- Increasing the index enlarges the window. -/
theorem monotone_spineWindow (r : A.Index) :
    Monotone (spineWindow r : ℕ → Set (Space A S T)) := by
  intro n m h x hx hm
  exact hx ((spineTail_specializes r h).trans (specializes_iff_mem_closure.mpr hm)).mem_closure

/-- No point lies in the closure of every member of the spine tail. -/
theorem exists_spineWindow (r : A.Index) (x : Space A S T) : ∃ n, x ∈ spineWindow r n := by
  by_contra h
  have hs (n : ℕ) : spineTail r n ⤳ x :=
    specializes_iff_mem_closure.mpr (by_contra fun hn ↦ h ⟨n, hn⟩)
  obtain ⟨i, rfl, hi⟩ := above_row (hs 0)
  cases i with
  | none => exact (Nat.lt_succ_self (A.code r)).not_ge hi
  | some m =>
    have hm : A.code r + m + 1 ≤ m := row_specializes.mp (hs m)
    omega

/-- Every compact set is bounded by one of the spine windows. -/
theorem compact_spineWindow (r : A.Index) {K : Set (Space A S T)} (hk : IsCompact K) :
    ∃ n, K ⊆ spineWindow r n :=
  hk.elim_directed_cover _ (open_spineWindow r)
    (fun x _ ↦ mem_iUnion.mpr (exists_spineWindow r x)) (monotone_spineWindow r).directed_le

/-- Even when homeomorphisms fix points, continuous self-maps can
shift along a single spine and avoid all fixed points. -/
theorem not_fixedPointProperty : ¬ FixedPointProperty (Space A S T) := by
  classical
  intro h
  let r : A.Index := (A.p, 0)
  let n (x : Space A S T) := Nat.find (exists_spineWindow r x)
  have hn (x : Space A S T) : x ∈ spineWindow r (n x) := Nat.find_spec (exists_spineWindow r x)
  let f : Space A S T → Space A S T := fun x ↦ spineTail r (n x)
  have hf : Continuous f := by
    refine continuous_def.mpr fun U hu ↦ isOpen_iff_forall_mem_open.mpr fun x hx ↦
      ⟨spineWindow r (n x), ?_, open_spineWindow _ _, hn x⟩
    intro y hy
    have he : n y ≤ n x := Nat.find_min' (exists_spineWindow r y) hy
    exact (spineTail_specializes r he).mem_open hu hx
  obtain ⟨x, hx⟩ := h.out f hf
  exact spineTail_not_mem r (n x) (show f x ∈ spineWindow r (n x) by rw [hx]; exact hn x)

end TopologyByExample.CoreCube.Space
