/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InfiniteChainExtension

/-!
# Specialisation in the infinite-chain extension

The old singletons remain closed. The increasing sequence of new points
has no upper bound, and its compact saturated tails have empty intersection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.InfiniteChain

open OpenProblems.SpmAndArxivSurveys OpenProblems.Solutions.CoSober
open ChainExt

variable {Z : Type*} [TopologicalSpace Z] [PreirreducibleSpace Z] [CompactSpace Z]
    [T1Space Z] [Nontrivial Z] (o : Z)

/-- The only strict comparisons in the extension are along the chain and
from the marked point to the chain. -/
theorem specialisation :
    (∀ x y : Z, SpecLE (mu o x) (mu o y) ↔ x = y) ∧
    (∀ m n : ℕ, SpecLE (pt o m) (pt o n) ↔ m ≤ n) ∧
    (∀ x n, SpecLE (mu o x) (pt o n) ↔ x = o) ∧
    (∀ n x, ¬ SpecLE (pt o n) (mu o x)) := by
  refine ⟨fun _ _ ↦ specLe_mu_mu_iff o, fun _ _ ↦ specLe_pt_pt_iff o,
    fun x n ↦ ⟨fun h ↦ ?_, ?_⟩, not_specLe_pt_mu o⟩
  · by_contra hn
    exact not_specLe_mu_pt o hn n h
  rintro rfl
  exact specLe_mu_z₀_pt _ n

omit [CompactSpace Z] [T1Space Z] [Nontrivial Z] in
/-- The marked point is below every chain point. -/
theorem not_t1Space : ¬ T1Space (Space o) := by
  intro h
  cases specLe_iff_eq.mp (specLe_mu_z₀_pt o 0)

private theorem below_old {y : Space o} {z : Z} (h : SpecLE y (mu o z)) :
    y = mu o z := by
  rcases y with x | n
  · exact congrArg (mu o) ((specLe_mu_mu_iff o).mp h)
  exact (not_specLe_pt_mu o n z h).elim

/-- All singletons are locally closed, including the nonclosed chain points. -/
theorem tdSpace : TDSpace (Space o) where
  isLocallyClosed_singleton y := by
    rcases y with x | n
    · have hc : IsClosed {mu o x} :=
        closure_subset_iff_isClosed.mp fun _ h ↦ below_old o h
      exact hc.isLocallyClosed
    refine ⟨P o n, closure {pt o n}, isOpen_tail o n, isClosed_closure, ?_⟩
    apply subset_antisymm
    · rintro _ rfl
      exact ⟨le_refl n, subset_closure rfl⟩
    rintro (x | m) ⟨hx, hy⟩
    · exact (hx ((specialisation o).2.2.1 x n |>.mp hy)).elim
    exact congrArg (pt o) (le_antisymm ((specLe_pt_pt_iff o).mp hy) hx)

omit [CompactSpace Z] in
/-- The increasing sequence of chain points has no upper bound. -/
theorem no_upper_bound : ¬∃ y : Space o, ∀ n, SpecLE (pt o n) y := by
  rintro ⟨x | m, h⟩
  · exact not_specLe_pt_mu o 0 x (h 0)
  exact (Nat.not_succ_le_self m) ((specLe_pt_pt_iff o).mp (h (m + 1)))

omit [CompactSpace Z] in
/-- A directed subset has no least upper bound. -/
theorem not_dSpace : ¬ DSpace (Space o) := by
  intro h
  have hd : DirectedOn SpecLE (range (pt o)) := by
    rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩
    exact ⟨_, mem_range_self (max m n), specLe_pt_pt o (le_max_left m n),
      specLe_pt_pt o (le_max_right m n)⟩
  obtain ⟨y, hy, _⟩ := h.exists_lub_and_mem_closure _ (range_nonempty _) hd
  exact no_upper_bound o ⟨y, fun n ↦ hy.1 _ (mem_range_self n)⟩

omit [CompactSpace Z] in
/-- The filtered family of compact saturated tails has empty intersection. -/
theorem not_wellFilteredSpace : ¬ WellFilteredSpace (Space o) := by
  intro h
  let T (n : ℕ) := {y | SpecLe (pt o n) y}
  have hd : DirectedOn (· ⊇ ·) (range T) := by
    rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩
    exact ⟨_, mem_range_self (max m n),
      fun _ hy ↦ specLe_trans (specLe_pt_pt o (le_max_left m n)) hy,
      fun _ hy ↦ specLe_trans (specLe_pt_pt o (le_max_right m n)) hy⟩
  have hc : ∀ S ∈ range T, IsCompact S ∧ IsSaturated S := by
    rintro _ ⟨n, rfl⟩
    exact ⟨isCompact_specLe _, isSaturated_iff_forall_specLE.mpr
      fun _ hy _ hz ↦ specLe_trans hy hz⟩
  have he : ⋂₀ range T ⊆ ∅ := fun y hy ↦
    (no_upper_bound o ⟨y, fun n ↦ hy _ (mem_range_self n)⟩).elim
  obtain ⟨_, ⟨n, rfl⟩, hs⟩ := h.exists_subset_of_sInter_subset _ (range_nonempty _) hd hc
    _ isOpen_empty he
  exact hs (show pt o n ∈ T n from specLe_refl _)

/-- Any old point other than the mark gives a Scott-open singleton
which is not open in the extension. -/
theorem not_scottTopologySpace : ¬ ScottTopologySpace (Space o) := by
  intro h
  obtain ⟨x, hx⟩ := exists_ne o
  have hs : IsScottOpenSpec {mu o x} := by
    constructor
    · rw [isSaturated_iff_forall_specLE]
      rintro _ rfl y hy
      exact (specLe_mu_iff_of_ne o hx).mp hy
    rintro D ⟨y, hy⟩ _ _ hl rfl
    exact ⟨y, hy, below_old o (hl.1 _ hy)⟩
  have ho : IsOpen ({x} : Set Z) := by
    have hm := ((h.isOpen_iff_isScottOpenSpec _).mpr hs).preimage (continuous_mu o)
    have e : mu o ⁻¹' {mu o x} = {x} := by
      ext y
      exact ⟨fun h ↦ Sum.inl.inj h, fun e ↦ congrArg (mu o) e⟩
    rwa [e] at hm
  obtain ⟨y, hy, hy'⟩ := nonempty_preirreducible_inter ho isOpen_compl_singleton
    (singleton_nonempty x) (show ({x}ᶜ : Set Z).Nonempty from ⟨o, hx.symm⟩)
  exact hy' hy

end TopologyByExample.InfiniteChain
