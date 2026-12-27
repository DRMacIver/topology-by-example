/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HurewiczSelection

/-!
# Coding countable covers by coordinate sublevels

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.MichaelScale

variable {X : Type*} [TopologicalSpace X]

/-- The first index whose set contains a point gives a map with open sublevels. -/
theorem sublevels {U : ℕ → ℕ → Set X} (ho : ∀ n i, IsOpen (U n i))
    (hc : ∀ n x, ∃ i, x ∈ U n i) :
    ∃ f : X → ℕ → ℕ, (∀ n k, IsOpen {x | f x n ≤ k}) ∧ ∀ x n, x ∈ U n (f x n) := by
  classical
  refine ⟨fun x n ↦ Nat.find (hc n x), fun n k ↦ ?_, fun x n ↦ Nat.find_spec (hc n x)⟩
  have he : {x | Nat.find (hc n x) ≤ k} = ⋃ i ≤ k, U n i := by
    ext x
    simp only [mem_ofPred_eq, Nat.find_le_iff, mem_iUnion, exists_prop]
  exact he.symm ▸ isOpen_iUnion (fun i ↦ isOpen_iUnion (fun _ ↦ ho n i))

/-- Take a strictly increasing pointwise majorant, retaining open sublevels. -/
theorem increasing_majorant {f : X → ℕ → ℕ} (hf : ∀ n k, IsOpen {x | f x n ≤ k}) :
    ∃ g : X → ℕ → ℕ, (∀ x, StrictMono (g x)) ∧ (∀ x n, f x n ≤ g x n) ∧
      ∀ n k, IsOpen {x | g x n ≤ k} := by
  let g (x : X) (n : ℕ) := (Finset.range (n + 1)).sup (f x) + n
  refine ⟨g, fun x ↦ strictMono_nat_of_lt_succ (fun n ↦ ?_), fun x n ↦ ?_, fun n k ↦ ?_⟩
  · exact Nat.add_lt_add_of_le_of_lt
      (Finset.sup_mono (Finset.range_mono (Nat.le_succ _))) (Nat.lt_succ_self _)
  · exact (Finset.le_sup (f := f x) (Finset.mem_range.mpr (Nat.lt_succ_self n))).trans
      (Nat.le_add_right _ _)
  · by_cases h : n ≤ k
    · have he : {x | g x n ≤ k} = ⋂ i ∈ Finset.range (n + 1), {x | f x i ≤ k - n} := by
        ext x
        simp only [g, mem_ofPred_eq, mem_iInter, ← Nat.le_sub_iff_add_le h, Finset.sup_le_iff]
      rw [he]
      exact isOpen_biInter_finset (fun i _ ↦ hf i _)
    · have he : {x | g x n ≤ k} = ∅ := eq_empty_of_forall_notMem
        fun x hx ↦ h ((Nat.le_add_left _ _).trans hx)
      rw [he]
      exact isOpen_empty

end TopologyByExample.MichaelScale
