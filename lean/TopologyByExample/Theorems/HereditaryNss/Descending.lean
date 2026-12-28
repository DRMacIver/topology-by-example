/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HereditaryNss.AbelianSmall
public import TopologyByExample.Theorems.HereditaryNss.Chain

/-!
# Descending closed subgroups of compact abelian groups

The annihilators form an ascending chain, and characters on a Hausdorff
quotient distinguish different closed subgroups.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.HereditaryNss

open Set Topology Filter Function

open OpenProblems.Solutions.CompactAbelian

variable {A : Type} [CommGroup A] [TopologicalSpace A] [IsTopologicalGroup A]
  [T2Space A] [CompactSpace A]

local notation "Char" => ContinuousMonoidHom A Circle

/-- A decreasing chain of closed subgroups in a compact abelian group
without small subgroups has a repeat. -/
theorem descending_repeat (h : Small A) (N : ℕ → Subgroup A)
    (hn : Antitone N) (hc : ∀ n, IsClosed (N n : Set A)) : ∃ n, N n = N (n + 1) := by
  let S (n : ℕ) : Subgroup Char :=
    { carrier := {χ | ∀ y ∈ N n, χ y = 1}
      one_mem' := fun _ _ ↦ rfl
      mul_mem' := by
        intro χ ψ hχ hψ y hy
        change χ y * ψ y = 1
        rw [hχ y hy, hψ y hy, one_mul]
      inv_mem' := by
        intro χ hχ y hy
        change (χ y)⁻¹ = 1
        rw [hχ y hy, inv_one] }
  have : IsMulFG Char := dual_fg h
  obtain ⟨n, he⟩ := chain_repeat S fun _ _ hij _ hχ y hy ↦ hχ y (hn hij hy)
  refine ⟨n, le_antisymm ?_ (hn (Nat.le_succ n))⟩
  intro x hx
  by_contra hx'
  obtain ⟨χ, hχ, ht⟩ := separates_closed _ (hc (n + 1)) hx'
  have ht' : χ ∈ S n := he.symm ▸ (show χ ∈ S (n + 1) from ht)
  exact hχ (ht' x hx)

end TopologyByExample.HereditaryNss
