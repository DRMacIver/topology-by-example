/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SouslinPowers.Strips

/-!
# Lindelöfness of all lower powers of all subspaces

For each list of summands the high tuples are captured by
reflection, since at least one projection is absent. A common
height bound then reduces the rest to the preceding power.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectivePowers

open SuslinLine

open ProjectiveFree ProjectiveTree OpenProblems.Resolved.FreeTree

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {I : Type} {n : ℕ}

namespace Family

variable (P : Family I)

/-- Every list shorter than the set of summands omits an index. -/
theorem missing (hn : n < Nat.card I) (σ : Fin n → I) : ∃ i, i ∉ range σ := by
  by_contra! h
  have hc := Nat.card_le_card_of_surjective σ (show Surjective σ from h)
  rw [Nat.card_fin] at hc
  exact hn.not_ge hc

/-- All powers below the threshold are Lindelöf for arbitrary subspaces. -/
theorem positive [Finite I] (S : Set P.X) (hn : n < Nat.card I) :
    IsLindelof (P.power S n) := by
  induction n with
  | zero => exact (to_countable _).isLindelof
  | succ n ih =>
    refine isLindelof_iff_countable_subcover.mpr fun {ι} U ho hc ↦ ?_
    choose b J hJ hhigh using fun σ ↦ P.selection ho hc σ (missing hn σ)
    obtain ⟨a,ha⟩ := OmegaOne.bddAbove_of_countable (countable_range b)
    obtain ⟨K,hK,hl⟩ := (P.strips a (ih (Nat.lt_of_succ_lt hn))).elim_countable_subcover
      U ho (fun _ hx ↦ hc hx.1)
    refine ⟨(⋃ σ, J σ) ∪ K,(countable_iUnion hJ).union hK,fun x hx ↦ ?_⟩
    by_cases h : ∃ i, P.rank (x i) ≤ a
    · obtain ⟨j,hj,hx'⟩ := mem_iUnion₂.mp (hl ⟨hx,h⟩)
      exact mem_iUnion₂.mpr ⟨j,Or.inr hj,hx'⟩
    let σ k := (x k).1
    have ht (k) : b σ ≤ P.rank (x k) :=
      (ha (mem_range_self σ)).trans (le_of_not_ge fun hk ↦ h ⟨k,hk⟩)
    obtain ⟨j,hj,hx'⟩ := mem_iUnion₂.mp (hhigh σ x hx (fun _ ↦ rfl) ht)
    exact mem_iUnion₂.mpr ⟨j,Or.inl (mem_iUnion.mpr ⟨σ,hj⟩),hx'⟩

/-- In particular, all lower powers of the full space are Lindelöf. -/
theorem lower_power [Finite I] (hn : n < Nat.card I) : LindelofSpace (Fin n → P.X) := by
  have he : P.power univ n = univ := eq_univ_of_forall fun _ _ ↦ trivial
  exact isLindelof_univ_iff.mp (he ▸ P.positive univ hn)

end Family

end TopologyByExample.ProjectivePowers
