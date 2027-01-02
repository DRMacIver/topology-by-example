/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaQuotients.Adjoin
import all TopologyByExample.Spaces.PsiPartitions
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Detecting pseudonormality by α₁ after deletion of tips

On a compactified Ψ-space with α₁, the property persists under
a countable deletion exactly when the deleted and retained tips
admit a partitioner. The universal test therefore characterizes
pseudonormality of the puncture.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

open Cardinal hiding univ

namespace TopologyByExample.PsiPartitions.Data

open Alpha Alpha.Orthogonal

variable {I : Type} (A : Data I) {k : Kind} {S : Set I}


open CardinalCharacteristics

/-- Adding fewer than 𝔟 tips preserves each α-property. -/
theorem alpha_of_small_extension (hs : #S < boundingNumber)
    (h : Alpha.Space k (OnePoint (PsiSpace (A.trace '' Sᶜ)))) :
    Alpha.Space k A.compactum := by
  have hu : range A.trace = A.trace '' Sᶜ ∪ A.trace '' S := by
    rw [← image_union, compl_union_self, image_univ]
  rw [Psi.space_iff A.almostDisjoint, hu]
  exact adjoin_small ((Psi.space_iff (A.image_almostDisjoint _)).mp h)
    (mk_image_le.trans_lt hs)

/-- The five properties are invariant under deleting countably
many tips whenever the puncture is pseudonormal. -/
theorem alpha_delete_iff_of_pseudonormal (hn : PseudonormalSpace A.Space) (hc : S.Countable) :
    Alpha.Space k (OnePoint (PsiSpace (A.trace '' Sᶜ))) ↔ Alpha.Space k A.compactum :=
  ⟨fun h ↦ A.alpha_of_small_extension (hc.le_aleph0.trans_lt aleph0_lt_boundingNumber) h,
    fun h ↦ A.alpha_of_pseudonormal hn h hc⟩

/-- To separate countably many selected tips, one can add auxiliary
tests to the unselected traces as long as the selected traces pass
them all and the resulting orthogonal topology has the first property. -/
theorem partitions_of_one_tests (hc : S.Countable) {B : Set (Set ℕ)}
    (hB : A.trace '' Sᶜ ⊆ B) (ht : ∀ i ∈ S, Avoids B (A.trace i))
    (ho : @Alpha.Space .one ℕ (topology B)) :
    ∃ Z, A.Partitions S Z := by
  rcases S.eq_empty_or_nonempty with rfl | hn
  · exact ⟨∅, fun _ hi ↦ hi.elim, fun _ _ ↦ finite_empty.subset inter_subset_right⟩
  obtain ⟨d, hd⟩ := hc.exists_eq_range hn
  have hm (n) : d n ∈ S := hd.symm ▸ mem_range_self _
  obtain ⟨Z, -, -, -, hz, hs⟩ := ho.out 0 (A.trace ∘ d)
    (fun n ↦ ⟨to_countable _, A.infinite (d n),
      (converges_iff _ _).mpr (ht _ (hm n))⟩) (by nofun)
  refine ⟨Z, ?_, fun i hi ↦ ?_⟩
  · intro i hi
    obtain ⟨n, rfl⟩ := hd.subset hi
    exact hs n
  rw [inter_comm]
  exact (converges_iff _ _).mp hz _ (hB (mem_image_of_mem _ hi))

/-- A first-property selection on the remaining family separates
the deleted countably many tips from all the others. -/
theorem partitions_of_one_delete (hc : S.Countable)
    (h : Alpha.Space .one (OnePoint (PsiSpace (A.trace '' Sᶜ)))) :
    ∃ Z, A.Partitions S Z := by
  apply A.partitions_of_one_tests hc Subset.rfl _ ((Psi.space_iff
    (A.image_almostDisjoint _)).mp h)
  rintro i hi _ ⟨j, hj, rfl⟩
  exact A.finite (fun he ↦ hj (he ▸ hi))

/-- Exact test for one countable deletion, without any assumption
on the starting family. -/
theorem one_delete_iff (hc : S.Countable) :
    Alpha.Space .one (OnePoint (PsiSpace (A.trace '' Sᶜ))) ↔
      Alpha.Space .one A.compactum ∧ ∃ Z, A.Partitions S Z := by
  refine ⟨fun h ↦ ⟨A.alpha_of_small_extension
    (hc.le_aleph0.trans_lt aleph0_lt_boundingNumber) h, A.partitions_of_one_delete hc h⟩, ?_⟩
  rintro ⟨h, _, hz⟩
  exact ((A.alpha_partition_iff hz).mp h).2

/-- The first α-property after every countable deletion, including
the empty deletion, is exactly α₁ plus pseudonormality of the puncture. -/
theorem one_all_deletions_iff :
    (∀ S : Set I, S.Countable → Alpha.Space .one (OnePoint (PsiSpace (A.trace '' Sᶜ)))) ↔
      Alpha.Space .one A.compactum ∧ PseudonormalSpace A.Space := by
  refine ⟨fun h ↦ ⟨((A.one_delete_iff countable_empty).mp (h ∅ countable_empty)).1,
    A.pseudonormalSpace_iff.mpr fun S hc ↦ A.partitions_of_one_delete hc (h S hc)⟩, ?_⟩
  exact fun h _ hc ↦ A.alpha_of_pseudonormal h.2 h.1 hc

end TopologyByExample.PsiPartitions.Data
