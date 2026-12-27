/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakMorePartition
public import Mathlib.Data.Nat.Pairing

/-!
# A countable closed sum theorem for weak infinite-dimensionality

Distribute the pairs among the closed pieces in infinite blocks, then
extend partitions back to the ambient completely normal space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Dimension

variable {X : Type} [TopologicalSpace X] [CompletelyNormalSpace X]

theorem block_partitions {Y : Type} [TopologicalSpace Y] {f : Y → X}
    (hf : IsClosedEmbedding f) (hy : WeaklyInfiniteDimensionalSpace Y)
    (A B : ℕ → Set X) (hab : ∀ n, IsClosed (A n) ∧ IsClosed (B n) ∧ Disjoint (A n) (B n)) :
    ∃ T : ℕ → Set X, (∀ n, IsPartitionBetween (T n) (A n) (B n)) ∧
      ∀ y, ∃ n, f y ∉ T n := by
  obtain ⟨S, hs, he⟩ := hy.out (fun n ↦ f ⁻¹' A n) (fun n ↦ f ⁻¹' B n)
    fun n ↦ ⟨(hab n).1.preimage hf.continuous, (hab n).2.1.preimage hf.continuous,
      (hab n).2.2.preimage _⟩
  choose T ht hu using fun n ↦ extend_partition hf (hab n).1 (hab n).2.1 (hab n).2.2 (hs n)
  refine ⟨T, ht, fun y ↦ ?_⟩
  by_contra! hm
  have hx := mem_iInter.mpr fun n ↦ hu n (hm n)
  rw [he] at hx
  exact hx

theorem weak_of_cover {D : Type} [Countable D] [Nonempty D] {Y : D → Type}
    [∀ d, TopologicalSpace (Y d)] (f : ∀ d, Y d → X)
    (hf : ∀ d, IsClosedEmbedding (f d)) (hy : ∀ d, WeaklyInfiniteDimensionalSpace (Y d))
    (hc : ∀ x : X, ∃ d, x ∈ range (f d)) : WeaklyInfiniteDimensionalSpace X := by
  constructor
  intro A B hab
  obtain ⟨r, hr⟩ := exists_surjective_nat D
  choose T ht hh using fun j ↦ block_partitions (hf (r j)) (hy (r j))
    (A ∘ Nat.pair j) (B ∘ Nat.pair j) fun n ↦ hab _
  let U (n : ℕ) := T n.unpair.1 n.unpair.2
  refine ⟨U, fun n ↦ ?_, eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_⟩
  · simpa only [U, Function.comp_apply, Nat.pair_unpair] using ht n.unpair.1 n.unpair.2
  obtain ⟨d, hd⟩ := hc x
  obtain ⟨j, rfl⟩ := hr d
  obtain ⟨y, rfl⟩ := hd
  obtain ⟨n, hn⟩ := hh j y
  exact hn (by simpa only [U, Nat.unpair_pair] using mem_iInter.mp hx (Nat.pair j n))

end Dimension

end TopologyByExample.WeakProduct
