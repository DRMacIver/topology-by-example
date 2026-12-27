/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Rows
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Order.Interval.Finset.Nat

/-!
# Compact sets meet each row in a finite set

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreCube

namespace Space

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]

/-- The intersection with a row cannot run arbitrarily far up its spine. -/
theorem compact_row {K : Set (Space A S T)} (hk : IsCompact K) (r : A.Index) :
    {i | row r i ∈ K}.Finite := by
  let cut (n : ℕ) : Set (Option ℕ) := {i | ∀ j, i = some j → j ≤ n + A.code r}
  let W (n : ℕ) := (window r (cut n) : Set (Space A S T))
  have ho : ∀ n, IsOpen (W n) := by
    intro n
    apply open_window
    intro i j hij hj m hm
    subst i
    cases j with
    | none => exact (show m ≤ A.code r from hij).trans (Nat.le_add_left _ _)
    | some l => exact (show m ≤ l from hij).trans (hj l rfl)
  have hc : K ⊆ ⋃ n, W n := by
    intro x _
    by_cases h : x ∈ range (row r : Option ℕ → Space A S T)
    · obtain ⟨i, rfl⟩ := h
      cases i with
      | none => exact mem_iUnion.mpr ⟨0, mem_window.mpr (by simp [cut])⟩
      | some j => exact mem_iUnion.mpr ⟨j, mem_window.mpr (by simp [cut])⟩
    · exact mem_iUnion.mpr ⟨0, fun i he ↦ (h ⟨i, he.symm⟩).elim⟩
  have hm : Monotone W := by
    intro n m h x hx i he j hj
    exact (hx i he j hj).trans (Nat.add_le_add_right h _)
  obtain ⟨n, hn⟩ := hk.elim_directed_cover W ho hc hm.directed_le
  apply ((finite_Iic (n + A.code r)).image some |>.insert none).subset
  rintro (_ | j) hj
  · exact mem_insert _ _
  · exact Or.inr ⟨j, mem_window.mp (hn hj) j rfl, rfl⟩

theorem no_full_row {K : Set (Space A S T)} (hk : IsCompact K) (r : A.Index) :
    ¬∀ i, row r i ∈ K := by
  intro h
  exact Set.infinite_univ ((compact_row hk r).subset (fun i _ ↦ h i))

end Space

end TopologyByExample.CoreCube
