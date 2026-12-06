/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.S.finitary_motivation: finitary subsets against infinite blocks

The item contrasts n-element subsets of ω with n-block partitions of ω. It makes four definite claims, which
are formalized here: every n-element subset of ω is finite and lies below some natural number; every n-block
partition of ω has an infinite block and no bound below which all of its blocks lie; and every finite partition
in the family ((ω)) has its domain contained in some natural number. The n-element subsets of ω are the Finsets
of `finSubsets`, and the n-block partitions are `omegaNBlocks n`. The bound in the third claim is a natural
number `k` read as the set `Set.Iio k`.

Not formalized: the heuristic explanation that n-element subsets of ω differ from n-block partitions because the
former are proper finitary objects (class NO_FORMAL_CONTENT, a motivational remark without a definite claim).

The statement about partitions with no bound is read block by block: no natural number bounds every block of
the partition. Since the blocks cover ω, this is equivalent to the reading that the domain of the partition is not
contained in any natural number.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 12.S.finitary_motivation. Every n-element subset of ω is a finite set. -/
theorem nat_finSubsets_coe_finite (n : ℕ) :
    ∀ x ∈ finSubsets (Set.univ : Set ℕ) n, (x : Set ℕ).Finite := by
  intro x _
  exact Finset.finite_toSet x

/-- Halbeisen 12.S.finitary_motivation. Every n-element subset of ω is contained in some initial segment
`Set.Iio k` of ω. -/
theorem nat_finSubsets_subset_Iio (n : ℕ) :
    ∀ x ∈ finSubsets (Set.univ : Set ℕ) n, ∃ k : ℕ, (x : Set ℕ) ⊆ Set.Iio k := by
  intro x _
  obtain ⟨k, hk⟩ := Finset.exists_nat_subset_range x
  refine ⟨k, fun a ha => ?_⟩
  exact Finset.mem_range.mp (hk (Finset.mem_coe.mp ha))

/-- Halbeisen 12.S.finitary_motivation. Every n-block partition of ω has an infinite block. -/
theorem omegaNBlocks_exists_infinite_block (n : ℕ) :
    ∀ Y ∈ omegaNBlocks n, ∃ y ∈ Y, y.Infinite := by
  intro Y hY
  simp only [omegaNBlocks, IsPartitionOf, Set.mem_ofPred_eq] at hY
  obtain ⟨⟨_, hU⟩, hcard⟩ := hY
  by_contra h
  have hall : ∀ t ∈ Y, t.Finite := fun t ht =>
    Set.not_infinite.mp (fun hi => h ⟨t, ht, hi⟩)
  have hfin : Y.Finite := Set.finite_of_encard_eq_coe hcard
  have hUfin : (⋃₀ Y).Finite := hfin.sUnion hall
  rw [hU] at hUfin
  exact Set.infinite_univ hUfin

/-- Halbeisen 12.S.finitary_motivation. For every n-block partition Y of ω and every natural number k, some
block of Y is not contained in `Set.Iio k`. -/
theorem omegaNBlocks_not_subset_Iio (n : ℕ) :
    ∀ Y ∈ omegaNBlocks n, ∀ k : ℕ, ∃ y ∈ Y, ¬ y ⊆ Set.Iio k := by
  intro Y hY k
  simp only [omegaNBlocks, IsPartitionOf, Set.mem_ofPred_eq] at hY
  obtain ⟨⟨_, hU⟩, _⟩ := hY
  by_contra h
  have hall : ∀ t ∈ Y, t ⊆ Set.Iio k := fun t ht =>
    not_not.mp (fun hn => h ⟨t, ht, hn⟩)
  have hsub : (Set.univ : Set ℕ) ⊆ Set.Iio k := by
    rw [← hU]
    exact Set.sUnion_subset hall
  have hk : k ∈ Set.Iio k := hsub (Set.mem_univ k)
  exact lt_irrefl k hk

/-- Halbeisen 12.S.finitary_motivation. Every finite partition S in ((ω)) has its domain contained in some
initial segment `Set.Iio k` of ω. -/
theorem omegaFinPartitions_domain_subset_Iio :
    ∀ S ∈ omegaFinPartitions, ∃ k : ℕ, partitionDom S ⊆ Set.Iio k := by
  intro S hS
  simp only [omegaFinPartitions, Set.mem_ofPred_eq] at hS
  obtain ⟨_, n, hn⟩ := hS
  refine ⟨n, fun a ha => ?_⟩
  rw [hn] at ha
  exact ha

end Halbeisen
