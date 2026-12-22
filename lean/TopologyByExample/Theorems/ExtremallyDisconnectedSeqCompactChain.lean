/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.Sequences

/-!
# Extremally disconnected sequentially compact spaces satisfy the countable chain condition

No separation axiom is needed. Given infinitely many pairwise disjoint nonempty open sets
`U 0, U 1, …`, choose `x n ∈ U n` and a subsequence `x ∘ φ` converging to `y`. The union `A` of
the sets `U (φ (2 * k))` and the union `B` of the sets `U (φ (2 * k + 1))` are disjoint open sets.
The point `y` lies in the closure of `A`, which is open by extremal disconnectedness, so the odd
terms eventually lie in the closure of `A`; but they lie in `B`, which misses that closure.

The theorem applies in every universe. The declarations are in the namespace
`TopologyByExample.ExtremallyDisconnectedChainCondition`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.ExtremallyDisconnectedChainCondition

/-- In an extremally disconnected sequentially compact space, every family of pairwise disjoint
nonempty open sets is countable. -/
theorem countable_of_pairwiseDisjoint_isOpen {X : Type*} [TopologicalSpace X]
    [ExtremallyDisconnected X] [SeqCompactSpace X] (S : Set (Set X))
    (hS : ∀ s ∈ S, IsOpen s ∧ s.Nonempty) (hd : S.PairwiseDisjoint id) : S.Countable := by
  by_contra hc
  have hinf : S.Infinite := fun hfin ↦ hc hfin.countable
  let f : ℕ ↪ S := hinf.natEmbedding
  have hfS (n : ℕ) : (f n : Set X) ∈ S := (f n).property
  choose x hx using fun n ↦ (hS _ (hfS n)).2
  obtain ⟨y, -, φ, hφ, hlim⟩ :=
    (isSeqCompact_univ (X := X)) (x := x) (fun _ ↦ mem_univ _)
  have hdisj {m n : ℕ} (hmn : m ≠ n) : Disjoint (f m : Set X) (f n : Set X) := by
    have hne : (f m : Set X) ≠ f n := fun h ↦ hmn (f.injective (Subtype.ext h))
    exact hd (hfS m) (hfS n) hne
  let A : Set X := ⋃ k, (f (φ (2 * k)) : Set X)
  let B : Set X := ⋃ k, (f (φ (2 * k + 1)) : Set X)
  have hB : IsOpen B := isOpen_iUnion fun k ↦ (hS _ (hfS _)).1
  have hA : IsOpen A := isOpen_iUnion fun k ↦ (hS _ (hfS _)).1
  have hAB : Disjoint A B := by
    refine disjoint_iUnion_left.2 fun i ↦ disjoint_iUnion_right.2 fun j ↦ hdisj ?_
    intro h
    have := hφ.injective h
    omega
  have hyA : y ∈ closure A := by
    have hev : Tendsto (fun k ↦ x (φ (2 * k))) atTop (𝓝 y) :=
      hlim.comp (tendsto_atTop_mono (fun k : ℕ ↦ (by omega : k ≤ 2 * k)) tendsto_id)
    exact mem_closure_of_tendsto hev
      (Eventually.of_forall fun k ↦ mem_iUnion.2 ⟨k, hx _⟩)
  have hodd : Tendsto (fun k ↦ x (φ (2 * k + 1))) atTop (𝓝 y) :=
    hlim.comp (tendsto_atTop_mono (fun k : ℕ ↦ (by omega : k ≤ 2 * k + 1)) tendsto_id)
  obtain ⟨k, hk⟩ :=
    (hodd.eventually ((ExtremallyDisconnected.open_closure A hA).mem_nhds hyA)).exists
  exact (hAB.closure_left hB).le_bot ⟨hk, mem_iUnion.2 ⟨k, hx _⟩⟩

end TopologyByExample.ExtremallyDisconnectedChainCondition
