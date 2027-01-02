/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Sparse.Blocks
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.SparseTwin009

/-!
# Simultaneous sparse selections from an infinite set

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.Alpha.Transversal.Sparse

open TopologyByExample.Alpha.Matrix

open Filter
open Cardinal hiding univ
open CardinalCharacteristics

variable {I : Type}

/-- Simultaneously thin for fewer than 𝔟 partitions into finite sets.
It is harmless if the sets in each partition do not exhaust ℕ. -/
theorem thin_partitions (hi : #I < boundingNumber) (B : I → ℕ → Set ℕ)
    (hd : ∀ i, Pairwise (Disjoint on B i)) (hf : ∀ i n, (B i n).Finite) :
    ∃ v : ℕ → ℕ, StrictMono v ∧
      ∀ i, ∀ᶠ n in atTop, (B i n ∩ range v).Subsingleton := by
  classical
  have hu (i k) : {n | k ∈ B i n}.Finite := by
    apply Set.Subsingleton.finite
    exact fun _ ha _ hb ↦ of_not_not fun h ↦ disjoint_left.mp (hd i h) ha hb
  let C (i k) := ⋃ n ∈ {n | k ∈ B i n}, B i n
  have hC (i k) : (C i k).Finite := (hu i k).biUnion fun n _ ↦ hf i n
  choose b hb using fun i k ↦ (hC i k).bddAbove
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt ((mk_range_le (f := b)).trans_lt hi)
  let v : ℕ → ℕ := Nat.rec 0 fun _ m ↦ max m (g m) + 1
  have hv : StrictMono v :=
    strictMono_nat_of_lt_succ fun _ ↦ Nat.lt_succ_of_le (le_max_left _ _)
  refine ⟨v, hv, fun i ↦ ?_⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hg _ (mem_range_self i))
  have he : ∀ᶠ n in atTop, ∀ k ∈ Iio N, k ∉ B i n := by
    refine (finite_Iio N).eventually_all.mpr fun k _ ↦ ?_
    obtain ⟨m, hm⟩ := (hu i k).bddAbove
    exact (eventually_gt_atTop m).mono fun n hn h ↦ hn.not_ge (hm h)
  filter_upwards [he] with n hn
  have aux (p q) (hp : v p ∈ B i n) (hq : v q ∈ B i n) : q ≤ p := by
    by_contra! h
    have hl : N ≤ v p := le_of_not_gt fun h' ↦ hn _ h' hp
    have hle := (hb i (v p) (show v q ∈ C i (v p) from mem_iUnion₂.mpr ⟨n, hp, hq⟩)).trans
      (hN _ hl)
    have hgt : g (v p) < v (p + 1) := Nat.lt_succ_of_le (le_max_right _ _)
    exact (hgt.trans_le (hv.monotone h)).not_ge hle
  rintro _ ⟨hp, p, rfl⟩ _ ⟨hq, q, rfl⟩
  exact congrArg v (le_antisymm (aux q p hq hp) (aux p q hp hq))

/-- An infinite set almost disjoint from each row of each of fewer
than 𝔟 arrays has an infinite subset meeting at most one row per
late block in each array. -/
theorem thin_set (hi : #I < boundingNumber) (t : I → ℕ → Set D)
    (hd : ∀ i, Pairwise (Disjoint on t i)) {Y : Set D} (hy : Y.Infinite)
    (hf : ∀ i n, (t i n ∩ Y).Finite) :
    ∃ A ⊆ Y, A.Infinite ∧ ∀ i, Few (t i) A := by
  let u (n) := (hy.natEmbedding Y n).val
  have hu : Injective u := Subtype.val_injective.comp (hy.natEmbedding Y).injective
  have hu' (n) : u n ∈ Y := (hy.natEmbedding Y n).property
  let B (i : I) (n : ℕ) := u ⁻¹' block (t i) n
  have hB (i) : Pairwise (Disjoint on B i) := fun _ _ h ↦
    (disjoint_blocks (hd i) h).preimage _
  have hfin (i n) : (B i n).Finite := by
    have hl := (finite_Iic n).biUnion
      (t := fun k ↦ t i (Nat.pair n k) ∩ Y) fun k _ ↦ hf i _
    refine (hl.preimage hu.injOn).subset fun k hk ↦ ?_
    obtain ⟨a, ha, h⟩ := mem_iUnion₂.mp (show u k ∈ block (t i) n from hk)
    exact mem_iUnion₂.mpr ⟨a, ha, h, hu' k⟩
  obtain ⟨v, hv, he⟩ := thin_partitions hi B hB hfin
  refine ⟨range (u ∘ v), range_subset_iff.mpr (fun _ ↦ hu' _),
    infinite_range_of_injective (hu.comp hv.injective), fun i ↦
      few_of_subsingleton (hd i) ?_⟩
  filter_upwards [he i] with n hn
  rintro _ ⟨hp, p, rfl⟩ _ ⟨hq, q, rfl⟩
  exact congrArg u (hn ⟨hp, mem_range_self p⟩ ⟨hq, mem_range_self q⟩)

end TopologyByExample.Alpha.Transversal.Sparse
