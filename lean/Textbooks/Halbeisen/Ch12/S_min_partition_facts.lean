/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.S.min_partition_facts: the set of minima of a partition

The item records three facts about the minimum map `Min(P) = {min p : p ∈ P}` on partitions. For an infinite
partition of `ω` the minima form an infinite subset of `ω`; for a finite partition of `ω` (one whose domain is
some `n ∈ ω`) the minima form a finite set; and if `X` is coarser than `Y`, both infinite partitions of `ω`,
then every minimum of `X` is a minimum of `Y`. In the Lean statements `Min` is `partitionMin`, the book's
`(ω)^ω` and `((ω))` are `omegaInfPartitions` and `omegaFinPartitions`, `[ω]^ω` is `infSubsets` over `Set.univ`,
`fin(ω)` is `finSets` over `Set.univ`, and `⊑` is `IsCoarserThan`. The side conditions `X, Y ∈ (ω)^ω` and
`S ∈ ((ω))` of the book are carried by the membership hypotheses, which also supply the partition properties
that the glossary's `partitionMin` and `IsCoarserThan` do not assume. Nothing is generalised and no degenerate
case is added. Each of the three facts is proved directly from the definitions: blocks of a partition are
non-empty and distinct blocks are disjoint, so a block is determined by its least element; a finite partition
of `ω` has finitely many blocks, all inside `{0, …, n-1}`; and a block of a coarser partition is a union of
blocks of the finer one, so its least element is the least element of one of them.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 12.S.min_partition_facts. For an infinite partition `X` of `ω`, the set `Min(X)` is an infinite
subset of `ω`, so it lies in `[ω]^ω`. -/
theorem partitionMin_mem_infSubsets {X : Set (Set ℕ)} (hX : X ∈ omegaInfPartitions) :
    partitionMin X ∈ infSubsets (Set.univ : Set ℕ) := by
  have hX' : IsPartitionOf Set.univ X := hX.1
  have hXinf : X.Infinite := hX.2
  have hX0 : ∅ ∉ X := hX'.1.1
  have hXne : ∀ p ∈ X, p.Nonempty := fun p hp =>
    Set.ne_empty_iff_nonempty.1 (fun h => hX0 (h ▸ hp))
  -- distinct blocks of a partition have distinct least elements, since a least element lies in its block
  have hinj : Set.InjOn (fun p : Set ℕ => sInf p) X := by
    intro p hp q hq hpq
    simp only at hpq
    by_contra hne
    have hdisj := hX'.1.2 p hp q hq hne
    have hm : sInf p ∈ p := Nat.sInf_mem (hXne p hp)
    have hm' : sInf p ∈ q := by
      rw [hpq]
      exact Nat.sInf_mem (hXne q hq)
    exact Set.disjoint_left.1 hdisj hm hm'
  unfold partitionMin
  rw [mem_infSubsets_nat]
  exact ⟨Set.subset_univ _, Set.Infinite.image hinj hXinf⟩

/-- Halbeisen 12.S.min_partition_facts. For a finite partition `S` of `ω` with domain some `n ∈ ω`, the set
`Min(S)` is a finite subset of `ω`, so it is a member of `fin(ω)`. -/
theorem partitionMin_mem_finSets {S : Set (Set ℕ)} (hS : S ∈ omegaFinPartitions) :
    ∃ F ∈ finSets (Set.univ : Set ℕ), (F : Set ℕ) = partitionMin S := by
  obtain ⟨hSp, n, hn⟩ := hS
  -- every block lies in the domain `{0, …, n-1}`, so `S` is a finite family of subsets of it
  have hfin : S.Finite := by
    refine ((Set.finite_Iio n).powerset).subset ?_
    intro p hp
    rw [Set.mem_powerset_iff]
    intro x hx
    have hxd : x ∈ partitionDom S := Set.mem_sUnion_of_mem hx hp
    rw [hn] at hxd
    exact hxd
  refine ⟨hfin.toFinset.image (fun p : Set ℕ => sInf p), ?_, ?_⟩
  · exact Set.subset_univ _
  · unfold partitionMin
    rw [Finset.coe_image, Set.Finite.coe_toFinset]

/-- Halbeisen 12.S.min_partition_facts. For infinite partitions `X` and `Y` of `ω` with `X ⊑ Y` (`X` is coarser
than `Y`), every minimum of a block of `X` is a minimum of a block of `Y`, so `Min(X) ⊆ Min(Y)`. -/
theorem partitionMin_subset_of_isCoarserThan {X Y : Set (Set ℕ)} (hX : X ∈ omegaInfPartitions)
    (hY : Y ∈ omegaInfPartitions) (hXY : IsCoarserThan X Y) :
    partitionMin X ⊆ partitionMin Y := by
  have hX' : IsPartitionOf Set.univ X := hX.1
  have hY' : IsPartitionOf Set.univ Y := hY.1
  have hXu : partitionDom X = Set.univ := hX'.2
  have hYu : partitionDom Y = Set.univ := hY'.2
  have hX0 : ∅ ∉ X := hX'.1.1
  have hY0 : ∅ ∉ Y := hY'.1.1
  have hXne : ∀ p ∈ X, p.Nonempty := fun p hp =>
    Set.ne_empty_iff_nonempty.1 (fun h => hX0 (h ▸ hp))
  have hYne : ∀ q ∈ Y, q.Nonempty := fun q hq =>
    Set.ne_empty_iff_nonempty.1 (fun h => hY0 (h ▸ hq))
  unfold partitionMin
  rintro _ ⟨p, hp, rfl⟩
  obtain ⟨R, hRY, hpR⟩ := hXY p hp
  -- the block `p` is the union of the blocks of `R`, which are blocks of `Y`
  have hsub : ∀ q ∈ R, q ⊆ p := by
    intro q hq x hx
    have hxX : x ∈ partitionDom X := by
      rw [hXu]
      exact Set.mem_univ x
    have hmem : x ∈ ⋃₀ ((fun q => q ∩ partitionDom X) '' R) :=
      Set.mem_sUnion.2 ⟨q ∩ partitionDom X, ⟨q, hq, rfl⟩, ⟨hx, hxX⟩⟩
    rw [← hpR] at hmem
    exact hmem.1
  have hcov : ∀ x ∈ p, ∃ q ∈ R, x ∈ q := by
    intro x hx
    have hxY : x ∈ p ∩ partitionDom Y := ⟨hx, by rw [hYu]; exact Set.mem_univ x⟩
    rw [hpR] at hxY
    obtain ⟨t, ⟨q, hq, rfl⟩, hxt⟩ := Set.mem_sUnion.1 hxY
    exact ⟨q, hq, hxt.1⟩
  have hqY : ∀ q ∈ R, q ∈ Y := fun q hq => hRY hq
  have hmp : sInf p ∈ p := Nat.sInf_mem (hXne p hp)
  obtain ⟨q, hq, hmq⟩ := hcov _ hmp
  refine ⟨q, hqY q hq, ?_⟩
  apply le_antisymm
  · -- `sInf p` lies in `q`, so `sInf q ≤ sInf p`
    exact Nat.sInf_le hmq
  · -- `sInf q` lies in `q ⊆ p`, so `sInf p ≤ sInf q`
    exact Nat.sInf_le (hsub q hq (Nat.sInf_mem (hYne q (hqY q hq))))

end Halbeisen
