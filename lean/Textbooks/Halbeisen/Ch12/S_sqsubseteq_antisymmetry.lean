/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.S.sqsubseteq_antisymmetry: coarser-than is antisymmetric only on equal domains

The item observes that the relation `P ⊑ Q` on partitions fails to be antisymmetric in general, and that it
becomes antisymmetric once the two partitions have the same domain. Two statements record this. The first says
that, for partitions with equal domains, `P ⊑ Q` and `Q ⊑ P` force `P = Q`. The second says that some pair of
nonempty partitions of `ℕ` satisfies `P ⊑ Q` and `Q ⊑ P` while `P ≠ Q` and their domains differ.
The existential is stated for partitions of `ℕ`, the book's setting for partitions of `ω`. The relation is the
glossary's `IsCoarserThan`, applied to partitions as the book requires; the glossary's `IsPartition` (no empty
block, distinct blocks disjoint) is the book's notion. The second statement requires both partitions to have
nonempty domain: the book's remark concerns nonempty partitions, and the empty partition (or a pair in which one
side is empty) gives a counterexample for a trivial reason, so that case is excluded (a degenerate-case
hypothesis, as the book plainly ignores it).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

universe u

/-- If `P ⊑ Q` and the two partitions have the same domain, every block of `P` is a union of blocks of `Q`. -/
private theorem blockUnion_of_isCoarserThan {α : Type u} {P Q : Set (Set α)}
    (hdom : partitionDom P = partitionDom Q) (h : IsCoarserThan P Q) :
    ∀ p ∈ P, ∃ R ⊆ Q, p = ⋃₀ R := by
  intro p hp
  obtain ⟨R, hRQ, hpR⟩ := h p hp
  refine ⟨R, hRQ, ?_⟩
  have hpD : p ⊆ partitionDom Q := by
    intro x hx
    rw [← hdom]
    exact Set.mem_sUnion_of_mem hx hp
  rw [Set.inter_eq_left.mpr hpD, hdom, sUnion_inter_image_eq (D := partitionDom Q) (Set.Subset.refl _) hRQ]
    at hpR
  exact hpR

/-- Under the hypotheses of the theorem, every block of `P` is a block of `Q`. -/
private theorem subset_of_mutual_isCoarserThan {α : Type u} {P Q : Set (Set α)}
    (hP : IsPartition P) (hdom : partitionDom P = partitionDom Q)
    (hPQ : IsCoarserThan P Q) (hQP : IsCoarserThan Q P) : P ⊆ Q := by
  intro p hp
  have hpne : p.Nonempty := by
    rw [← Set.ne_empty_iff_nonempty]
    rintro rfl
    exact hP.1 hp
  obtain ⟨x, hxp⟩ := hpne
  obtain ⟨R, hRQ, hpR⟩ := blockUnion_of_isCoarserThan hdom hPQ p hp
  have hxR : x ∈ ⋃₀ R := by
    rw [← hpR]
    exact hxp
  obtain ⟨q, hqR, hxq⟩ := Set.mem_sUnion.mp hxR
  have hqQ : q ∈ Q := hRQ hqR
  obtain ⟨R', hR'P, hqR'⟩ := blockUnion_of_isCoarserThan hdom.symm hQP q hqQ
  have hxR' : x ∈ ⋃₀ R' := by
    rw [← hqR']
    exact hxq
  obtain ⟨p', hp'R', hxp'⟩ := Set.mem_sUnion.mp hxR'
  have hp'P : p' ∈ P := hR'P hp'R'
  have hpp' : p' = p := by
    by_contra hne
    exact Set.disjoint_left.mp (hP.2 p hp p' hp'P (Ne.symm hne)) hxp hxp'
  have hp'sub : p' ⊆ q := by
    rw [hqR']
    exact Set.subset_sUnion_of_mem hp'R'
  have hqsub : q ⊆ p := by
    rw [hpR]
    exact Set.subset_sUnion_of_mem hqR
  have hpq : p = q := by
    apply Set.Subset.antisymm
    · rw [← hpp']
      exact hp'sub
    · exact hqsub
  rw [hpq]
  exact hqQ

/-- Halbeisen 12.S.sqsubseteq_antisymmetry. Two partitions with the same domain that are each coarser than the
other are equal. -/
theorem sqsubseteq_antisymmetry_of_same_domain {α : Type u} {P Q : Set (Set α)}
    (hP : IsPartition P) (hQ : IsPartition Q) (hdom : partitionDom P = partitionDom Q)
    (hPQ : IsCoarserThan P Q) (hQP : IsCoarserThan Q P) : P = Q :=
  Set.Subset.antisymm (subset_of_mutual_isCoarserThan hP hdom hPQ hQP)
    (subset_of_mutual_isCoarserThan hQ hdom.symm hQP hPQ)

/-- Halbeisen 12.S.sqsubseteq_antisymmetry. Mutual coarser-than does not force equality in general: there are
two nonempty partitions of `ℕ`, each coarser than the other, which are different and have different domains. -/
theorem exists_sqsubseteq_antisymmetry_failure :
    ∃ P Q : Set (Set ℕ), IsPartition P ∧ IsPartition Q ∧ (partitionDom P).Nonempty ∧
      (partitionDom Q).Nonempty ∧ IsCoarserThan P Q ∧ IsCoarserThan Q P ∧
      P ≠ Q ∧ partitionDom P ≠ partitionDom Q := by
  have hdP : partitionDom ({{0}} : Set (Set ℕ)) = {0} := by
    simp [partitionDom]
  have hdQ : partitionDom ({{0}, {1}} : Set (Set ℕ)) = {0, 1} := by
    simp only [partitionDom, Set.sUnion_insert, Set.sUnion_singleton]
    exact Set.singleton_union.trans (Set.pair_comm 1 0 ▸ rfl)
  have hP : IsPartition ({{0}} : Set (Set ℕ)) := by
    refine ⟨?_, ?_⟩
    · intro h
      rw [Set.mem_singleton_iff] at h
      exact (Set.singleton_nonempty (0 : ℕ)).ne_empty h.symm
    · intro p hp q hq hne
      rw [Set.mem_singleton_iff] at hp hq
      exact absurd (hp.trans hq.symm) hne
  have hQ : IsPartition ({{0}, {1}} : Set (Set ℕ)) := by
    refine ⟨?_, ?_⟩
    · intro h
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at h
      rcases h with h | h
      · exact (Set.singleton_nonempty (0 : ℕ)).ne_empty h.symm
      · exact (Set.singleton_nonempty (1 : ℕ)).ne_empty h.symm
    · intro p hp q hq hne
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hp hq
      rcases hp with rfl | rfl <;> rcases hq with rfl | rfl
      · exact absurd rfl hne
      · exact Set.disjoint_singleton.mpr (by norm_num)
      · exact (Set.disjoint_singleton.mpr (by norm_num)).symm
      · exact absurd rfl hne
  have hPQ : IsCoarserThan ({{0}} : Set (Set ℕ)) {{0}, {1}} := by
    intro p hp
    rw [Set.mem_singleton_iff] at hp
    subst hp
    refine ⟨{{0}}, Set.singleton_subset_iff.mpr (Set.mem_insert _ _), ?_⟩
    rw [hdP, hdQ]
    ext x
    simp
  have hQP : IsCoarserThan ({{0}, {1}} : Set (Set ℕ)) {{0}} := by
    intro p hp
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hp
    rcases hp with rfl | rfl
    · refine ⟨{{0}}, Set.Subset.refl _, ?_⟩
      rw [hdP, hdQ]
      ext x
      simp
    · refine ⟨∅, Set.empty_subset _, ?_⟩
      rw [hdP, hdQ]
      ext x
      simp
  refine ⟨{{0}}, {{0}, {1}}, hP, hQ, ?_, ?_, hPQ, hQP, ?_, ?_⟩
  · rw [hdP]
    exact Set.singleton_nonempty 0
  · rw [hdQ]
    exact Set.insert_nonempty 0 {1}
  · intro h
    have h1 : ({1} : Set ℕ) ∈ ({{0}} : Set (Set ℕ)) := by
      rw [h]
      exact Set.mem_insert_of_mem _ (Set.mem_singleton _)
    rw [Set.mem_singleton_iff, Set.singleton_eq_singleton_iff] at h1
    norm_num at h1
  · intro h
    rw [hdP, hdQ] at h
    have h1 : (1 : ℕ) ∈ ({0, 1} : Set ℕ) := Set.mem_insert_of_mem _ (Set.mem_singleton _)
    rw [← h] at h1
    norm_num at h1

end Halbeisen
