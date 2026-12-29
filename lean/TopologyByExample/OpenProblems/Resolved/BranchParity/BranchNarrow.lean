/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BranchParity.BranchBoxes

/-!
# Countably many patterns on finitely many branches

Once each designated branch has been isolated from the other support entries,
the initial levels and its coefficient determine the entire branch test.
Record an extra flag to recognize when this cutoff has been reached.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.BranchParity

open TopologicalSpace

/-- Isolation of the designated branches at the given level. -/
def Split (m : ℕ) (S : Finset C) (x : G) : Prop :=
  ∀ i ∈ S, ∀ a ∈ (vec x).support, node m a = node m i → a = i

theorem splits (n : ℕ) (S : Finset C) (x : G) : ∃ m ≥ n, Split m S x := by
  classical
  obtain ⟨k, hk⟩ := separate (S ∪ (vec x).support)
  exact ⟨max k n, le_max_right .., fun i hi a ha e ↦
    hk (Finset.mem_union_right _ ha) (Finset.mem_union_left _ hi)
      (truncate (le_max_left ..) e)⟩

/-- A countable set of possible records. -/
def record (m : ℕ) (S : Finset C) (x : G) :
    (∀ k : Fin (m + 1), (Fin k.val → Bool) →₀ ZMod 2) × (S → ZMod 2) × Prop :=
  (fun k ↦ level k.val (vec x), fun i ↦ vec x i, Split m S x)

theorem same_record {m n : ℕ} {S : Finset C} {x y : G} (hn : n ≤ m)
    (h : record m S x = record m S y) (hy : Split m S y) : y ∈ box x n S := by
  have hx : Split m S x := (congrArg (fun p ↦ p.2.2) h).mpr hy
  have he (k : ℕ) (hk : k ≤ m) : level k (vec y) = level k (vec x) :=
    congrArg (fun p ↦ p.1 ⟨k, Nat.lt_succ_of_le hk⟩) h.symm
  refine ⟨fun k hk ↦ he k (hk.trans hn), ?_⟩
  intro i hi
  have hi' : vec y i = vec x i := congrArg (fun p ↦ p.2.1 ⟨i, hi⟩) h.symm
  refine ⟨hi', ?_⟩
  intro k j hj
  rcases lt_or_ge k m with hk | hk
  · rw [bit, bit, he (k + 1) hk]
  · have hj' := truncate hk hj
    have hmk : m ≤ k + 1 := hk.trans (Nat.le_succ _)
    rw [single_branch hmk (hy i hi) hj', single_branch hmk (hx i hi) hj', hi']

theorem narrow : IsOmegaNarrowGroup G := by
  refine ⟨inferInstance, ?_⟩
  intro U hU h
  obtain ⟨n, S, hs⟩ := basic hU h
  let f (m : ℕ) := record m S
  refine ⟨⋃ m, range (invFun (f m)), countable_iUnion fun _ ↦ countable_range _,
    iUnion₂_eq_univ_iff.mpr fun y ↦ ?_⟩
  obtain ⟨m, hm, hy⟩ := splits n S y
  let x := invFun (f m) (f m y)
  have he : f m x = f m y := Function.apply_invFun_apply
  have hb := same_record hm he hy
  have hh : x⁻¹ * y ∈ box 1 n S := by
    simpa only [inv_mul_cancel] using mul_mem (center x⁻¹ n S) hb
  exact ⟨x, mem_iUnion.mpr ⟨m, mem_range_self _⟩, x⁻¹ * y, hs hh,
    mul_inv_cancel_left x y⟩

end TopologyByExample.OpenProblems.Resolved.BranchParity
