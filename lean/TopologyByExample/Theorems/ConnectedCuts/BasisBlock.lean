/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Norm
public import Mathlib.Order.Interval.Finset.Nat

/-!
# Finite subspaces supported on prescribed coordinates

The initial segments exhaust the vector space. A finite family of vectors
is contained in a single initial segment, and subspaces supported farther
out avoid every nonzero vector of this segment.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

/-- The finite subspace spanned by a specified set of basis vectors. -/
def block (s : Finset ℕ) : Window := by
  let L : Flat := {
    carrier := {v | ∀ i ∉ s, v i = 0}
    zero_mem' := fun _ _ ↦ rfl
    add_mem' := by
      intro x y hx hy i hi
      simp [hx i hi, hy i hi]
    smul_mem' := by
      intro c x hx i hi
      simp [Finsupp.smul_apply, hx i hi] }
  let r := fun (x : V) (i : s) ↦ x i
  refine ⟨L, Set.finite_univ.of_injOn (f := r) (fun _ _ ↦ trivial) ?_⟩
  intro x hx y hy he
  ext i
  by_cases hi : i ∈ s
  · exact congrFun he ⟨i, hi⟩
  · rw [hx i hi, hy i hi]

theorem mem_block {x : V} {s : Finset ℕ} :
    x ∈ (block s).val ↔ ∀ i ∉ s, x i = 0 := Iff.rfl

theorem mem_block_iff {x : V} {s : Finset ℕ} : x ∈ (block s).val ↔ x.support ⊆ s := by
  rw [mem_block]
  exact ⟨fun h i hi ↦ Classical.byContradiction fun hn ↦ (Finsupp.mem_support_iff.mp hi)
    (h i hn), fun h i hi ↦ Finsupp.notMem_support_iff.mp (fun hm ↦ hi (h hm))⟩

theorem block_mono {s t : Finset ℕ} (h : s ⊆ t) : (block s).val ≤ (block t).val :=
  fun _ hx ↦ mem_block_iff.mpr ((mem_block_iff.mp hx).trans h)

/-- The span of the first n basis vectors. -/
def initial (n : ℕ) : Window := block (Finset.range n)

theorem initial_mono {n m : ℕ} (h : n ≤ m) : (initial n).val ≤ (initial m).val :=
  block_mono (Finset.range_mono h)

theorem mem_initial {x : V} {n : ℕ} : x ∈ (initial n).val ↔ ∀ i, n ≤ i → x i = 0 := by
  simp only [initial, mem_block, Finset.mem_range, not_lt]

theorem exists_initial (x : V) : ∃ n, x ∈ (initial n).val := by
  obtain ⟨n, hn⟩ := x.support.exists_nat_subset_range
  exact ⟨n, mem_block_iff.mpr hn⟩

theorem finite_subset_initial {S : Set V} (hS : S.Finite) :
    ∃ n, S ⊆ ((initial n).val : Set V) := by
  induction S, hS using Set.Finite.induction_on with
  | empty => exact ⟨0, empty_subset _⟩
  | @insert x s _ _ ih =>
    obtain ⟨n, hn⟩ := ih
    obtain ⟨m, hm⟩ := exists_initial x
    exact ⟨max n m, insert_subset (initial_mono (le_max_right _ _) hm)
      (fun _ h ↦ initial_mono (le_max_left _ _) (hn h))⟩

theorem eq_zero_of_early_late {j : ℕ} {x : V} (h : x ∈ (initial j).val)
    (h' : ∀ i < j, x i = 0) : x = 0 := by
  ext i
  exact (lt_or_ge i j).elim (h' i) (mem_initial.mp h i)

end TopologyByExample.ConnectedCuts.Boolean
