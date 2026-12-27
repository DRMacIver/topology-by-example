/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeaklySigmaDiscrete
public import TopologyByExample.Theorems.CantorBendixsonRank
import Mathlib.Tactic.TypeStar

/-!
# Finite Cantor–Bendixson rank gives weak σ-discreteness

Reading a finite Cantor–Bendixson sequence in reverse order gives
a closed exhaustion by successive discrete differences.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeaklySigmaDiscreteSpace
variable {X : Type*} [TopologicalSpace X]

/-- An increasing closed exhaustion with discrete differences yields weak σ-discreteness. -/
theorem of_exhaustion (F : ℕ → Set X) (hz : F 0 = ∅)
    (hm : Monotone F) (hc : ∀ n, IsClosed (F n))
    (hd : ∀ n, IsDiscrete (F (n + 1) \ F n)) (he : (⋃ n, F n) = univ) :
    WeaklySigmaDiscreteSpace X := by
  let D (n : ℕ) := F (n + 1) \ F n
  have hi (n : ℕ) : (⋃ i < n, D i) = F n := by
    induction n with
    | zero => simp [hz]
    | succ n ih =>
      rw [biUnion_lt_succ, ih]
      exact union_sdiff_cancel (hm (Nat.le_succ n))
  refine ⟨D, hd, fun n ↦ (hi n).symm ▸ hc n, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨n, hx⟩ := mem_iUnion.mp (he.symm.subset (mem_univ x))
  exact iUnion₂_subset (fun i _ ↦ subset_iUnion D i) ((hi n).symm.subset hx)

/-- The subspace derivative of a closed set is closed even without separation axioms. -/
theorem closed_derivative {S : Set X} (hs : IsClosed S) : IsClosed (cbDerivedSet S) := by
  have he : cbDerivedSet S = S ∩ ⋂ x, closure (S \ {x}) := by
    ext x
    refine ⟨fun hx ↦ ⟨hx.1, mem_iInter.mpr fun y ↦ ?_⟩,
      fun hx ↦ ⟨hx.1, mem_iInter.mp hx.2 x⟩⟩
    by_cases h : x = y
    · exact h ▸ hx.2
    exact subset_closure ⟨hx.1, h⟩
  rw [he]
  exact hs.inter (isClosed_iInter fun _ ↦ isClosed_closure)

private theorem discrete_difference (S : Set X) : IsDiscrete (S \ cbDerivedSet S) := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨(closure (S \ {x}))ᶜ, isClosed_closure.isOpen_compl, Subset.antisymm ?_
      (singleton_subset_iff.mpr ⟨fun h ↦ hx.2 ⟨hx.1, h⟩, hx⟩)⟩
  exact fun _ hy ↦ by_contra fun h ↦ hy.1 (subset_closure ⟨hy.2.1, h⟩)

/-- Reverse the derivative sequence of a space of finite Cantor–Bendixson rank. -/
theorem of_finiteRank [FiniteCantorBendixsonRankSpace X] : WeaklySigmaDiscreteSpace X := by
  obtain ⟨k, hk⟩ := FiniteCantorBendixsonRankSpace.exists_cbDerivedSetIter_eq_empty (X := X)
  let D (n : ℕ) := cbDerivedSetIter n (univ : Set X)
  have hm : Antitone D := antitone_nat_of_succ_le fun _ _ hx ↦ hx.1
  have hc (n : ℕ) : IsClosed (D n) := by
    induction n with
    | zero => exact isClosed_univ
    | succ n ih => exact closed_derivative ih
  refine of_exhaustion (fun i ↦ D (k - i)) hk (fun _ _ h ↦ hm (Nat.sub_le_sub_left h k))
    (fun _ ↦ hc _) (fun n ↦ ?_) (eq_univ_of_forall fun x ↦ ?_)
  · by_cases h : k ≤ n
    · rw [Nat.sub_eq_zero_of_le h, Nat.sub_eq_zero_of_le (by omega), sdiff_self]
      exact subsingleton_empty.isDiscrete
    rw [show k - n = k - (n + 1) + 1 by omega]
    exact discrete_difference _
  exact mem_iUnion.mpr ⟨k, by rw [Nat.sub_self]; exact mem_univ x⟩

end TopologyByExample.WeaklySigmaDiscreteSpace
