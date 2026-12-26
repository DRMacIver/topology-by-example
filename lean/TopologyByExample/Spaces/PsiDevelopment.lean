/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Spaces.PsiProfiles

/-!
# Development and finite rank of indexed Ψ-spaces

Delete the first n natural points at every tip. At level n this leaves each
of the first n natural points covered only by its singleton.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PsiPartitions.Data

open Set Topology PsiSpace

variable {I : Type} (A : Data I)

private def cell (n : ℕ) : A.Space → Set A.Space
  | nat k => {nat k}
  | point a => basic a (Finset.range n)

/-- The basic tails at a common cutoff together with the isolated singletons
give a development. -/
theorem developable : Develop.Developable A.Space := by
  refine ⟨A.cell, ?_, ?_⟩
  · rintro n (k | a)
    · exact ⟨isOpen_singleton_nat _, rfl⟩
    exact ⟨isOpen_basic _ _, mem_basic _ _⟩
  rintro (m | a) U hu
  · refine ⟨m + 1, ?_⟩
    rintro (k | b) hk
    · exact singleton_subset_iff.mpr ((show nat m = nat k from hk) ▸ mem_of_mem_nhds hu)
    exact ((inl_mem_basic_iff.mp hk).2 (Finset.mem_range.mpr (Nat.lt_succ_self m))).elim
  obtain ⟨V, hv, ho, ha⟩ := mem_nhds_iff.mp hu
  obtain ⟨F, hf⟩ := exists_basic_subset ho ha
  obtain ⟨k, hk⟩ := F.finite_toSet.bddAbove
  refine ⟨k + 1, ?_⟩
  rintro (m | b) hb
  · cases hb
  obtain rfl := inr_mem_basic_iff.mp hb
  apply Set.Subset.trans _ (hf.trans hv)
  rintro (m | a) hx
  · obtain ⟨hm, hn⟩ := inl_mem_basic_iff.mp hx
    exact inl_mem_basic_iff.mpr ⟨hm, fun h ↦ hn (Finset.mem_range.mpr
      (Nat.lt_succ_of_le (hk h)))⟩
  exact inr_mem_basic_iff.mpr (inr_mem_basic_iff.mp hx)

/-- The second Cantor–Bendixson derivative is empty. -/
theorem finite_rank : FiniteCantorBendixsonRankSpace A.Space := by
  have hn (m : ℕ) : (nat m : A.Space) ∉ cbDerivedSet univ := by
    intro h
    obtain ⟨x, hx, he⟩ := mem_closure_iff.mp h.2 _ (isOpen_singleton_nat _) rfl
    exact he.2 hx
  refine ⟨2, eq_empty_iff_forall_notMem.mpr ?_⟩
  rintro (m | a) h
  · exact hn _ h.1
  obtain ⟨x, hx, he⟩ := mem_closure_iff.mp h.2 _ (isOpen_basic a ∅) (mem_basic _ _)
  cases x with
  | nat m => exact hn m he.1
  | point b => exact he.2 (congrArg point (inr_mem_basic_iff.mp hx))

end TopologyByExample.PsiPartitions.Data
