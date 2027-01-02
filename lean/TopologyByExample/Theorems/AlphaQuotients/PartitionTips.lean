/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaQuotients.Partition
public import TopologyByExample.Theorems.AlphaRigidity.Boundary
import all TopologyByExample.Spaces.PsiPartitions

/-!
# Normality and persistence of all five α-properties on Ψ-spaces

Each partitioner separates the tests at infinity, so deleting
the tips on either side preserves every α-property. Normality
supplies a partitioner for every subfamily. Pseudonormality
suffices for countable deletions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.PsiPartitions.Data

open Alpha Alpha.Orthogonal

variable {I : Type} (A : Data I) {k : Kind} {S : Set I}

/-- A subfamily inherits almost disjointness. -/
theorem image_almostDisjoint (S : Set I) : IsAlmostDisjointFamily (A.trace '' S) :=
  ⟨fun a h ↦ A.almostDisjoint.infinite_members a (image_subset_range _ _ h),
    A.almostDisjoint.finite_inter.mono (image_subset_range _ _)⟩

/-- Each partitioner splits the α-property of the compactification
into the conjunction of that property on the two subfamilies. -/
theorem alpha_partition_iff {Z : Set ℕ} (h : A.Partitions S Z) :
    Alpha.Space k A.compactum ↔
      Alpha.Space k (OnePoint (PsiSpace (A.trace '' S))) ∧
      Alpha.Space k (OnePoint (PsiSpace (A.trace '' Sᶜ))) := by
  have hs : Avoids (A.trace '' S) Zᶜ := by
    rintro _ ⟨i, hi, rfl⟩
    exact (h.1 i hi).subset fun _ hx ↦ ⟨hx.2, hx.1⟩
  have ht : Avoids (A.trace '' Sᶜ) Z := by
    rintro _ ⟨i, hi, rfl⟩
    exact (h.2 i hi).subset fun _ hx ↦ ⟨hx.2, hx.1⟩
  have hu : range A.trace = A.trace '' S ∪ A.trace '' Sᶜ := by
    rw [← image_union, union_compl_self, image_univ]
  rw [Psi.space_iff A.almostDisjoint, Psi.space_iff (A.image_almostDisjoint _),
    Psi.space_iff (A.image_almostDisjoint _), hu]
  exact partition_iff hs ht

/-- For a normal Ψ-space all five properties on its compactification
survive restriction to arbitrary subfamilies. -/
theorem alpha_of_normal (hn : NormalSpace A.Space) (h : Alpha.Space k A.compactum)
    (S : Set I) : Alpha.Space k (OnePoint (PsiSpace (A.trace '' S))) := by
  obtain ⟨_, hp⟩ := A.normalSpace_iff.mp hn S
  exact ((A.alpha_partition_iff hp).mp h).1

/-- For a pseudonormal Ψ-space all five properties on its
compactification survive deletion of any countable set of tips. -/
theorem alpha_of_pseudonormal (hn : PseudonormalSpace A.Space)
    (h : Alpha.Space k A.compactum) (hc : S.Countable) :
    Alpha.Space k (OnePoint (PsiSpace (A.trace '' Sᶜ))) := by
  obtain ⟨_, hp⟩ := A.pseudonormalSpace_iff.mp hn S hc
  exact ((A.alpha_partition_iff hp).mp h).2

end TopologyByExample.PsiPartitions.Data
