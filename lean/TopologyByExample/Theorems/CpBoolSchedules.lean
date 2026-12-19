/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpBoolPSpace
public import TopologyByExample.Theorems.CpBoolRows

/-!
# Simultaneous choices from clopen families

Form finite intersections of choices, one from each of the first families.
The local selection lemma gives a neighbourhood on which these choices
work eventually. Lindelöfness reduces the number of sequences needed to
a countable family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwiseFunctionSpace

variable {X : Type*} [TopologicalSpace X] [ZeroDimensionalSpace X]
    [SequentialSpace (PointwiseFunctionSpace X Bool)]

/-- For countably many clopen families each catching every finite subset, there
are countably many sequences of simultaneous choices. Every point eventually
belongs to all choices through the kth family at step k of some sequence. -/
theorem clopen_schedules {U : ℕ → Set X} (hu : ∀ n, IsClopen (U n)) (hm : Antitone U)
    (hn : ¬ IsOpen (⋂ n, U n)) {V : ℕ → ℕ → Set X} (hv : ∀ i m, IsClopen (V i m))
    (hc : ∀ i (F : Finset X), ∃ m, (F : Set X) ⊆ V i m) :
    ∃ a : ℕ → ℕ → ℕ → ℕ, ∀ x : X, ∃ d : ℕ, ∀ᶠ k in atTop, ∀ i ≤ k, x ∈ V i (a d k i) := by
  classical
  choose e he using fun n : ℕ ↦ exists_surjective_nat (Fin (n + 1) → ℕ)
  let j (n m i : ℕ) := if h : i < n + 1 then e n m ⟨i, h⟩ else 0
  let W (n m : ℕ) := ⋂ i ∈ Finset.range (n + 1), V i (j n m i)
  have hw (n m : ℕ) : IsClopen (W n m) := isClopen_biInter_finset fun i _ ↦ hv i _
  have hcov (n : ℕ) (F : Finset X) : ∃ m, (F : Set X) ⊆ W n m := by
    choose t ht using fun i ↦ hc i F
    obtain ⟨m, hm'⟩ := he n (fun i ↦ t i.val)
    refine ⟨m, fun x hx ↦ mem_iInter₂.mpr fun i hi ↦ ?_⟩
    rw [show j n m i = t i by unfold j; rw [dite_eq_left (Finset.mem_range.mp hi), hm']]
    exact ht i hx
  choose H a b hH hx ha hs using local_clopen_selections hu hm hn W hw hcov
  have : Nonempty X := by
    by_contra! h
    exact hn (isOpen_discrete _)
  have : LindelofSpace X := lindelof_of_sequential_bool
  obtain ⟨d, hd⟩ := isLindelof_univ.indexed_countable_subcover H
    (fun x ↦ (hH x).isOpen) fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩
  refine ⟨fun n k ↦ j (a (d n) k) (b (d n) k), fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hd (mem_univ x))
  exact ⟨n, (hs _ _ hn).mono fun k hk i hi ↦ mem_iInter₂.mp hk i
    (Finset.mem_range.mpr (Nat.lt_succ_of_le (hi.trans (ha _ k))))⟩

end TopologyByExample.PointwiseFunctionSpace
