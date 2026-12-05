/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09
import Halbeisen.Ch09.I9_14

/-!
# Halbeisen 9.15: the shattering number is at most the partition number

The item states that the shattering number `𝔥` is at most the partition number `𝔭𝔞𝔯`. Both are the
glossary's cardinal characteristics of Chapter 9 (`shatteringNumber`, `partitionNumber`), each the least
cardinality of a family with its property, so the claim is a single inequality of `Cardinal.{0}` values.
The statement is one theorem.

The shattering families of the glossary are built from mad families, as the book requires, and the
partition families are built from almost homogeneity with the infinite-set clause, so no restriction of
a notion is needed. The proof takes a partition family of the least size. For each colouring `π` it uses
the mad family of Lemma 9.14 (`exists_mad_family_homogeneous_for_colouring`), whose members are
homogeneous for `π`, and it shows that the mad families obtained this way, indexed by the partition
family, form a shattering family. A set that is not almost homogeneous for some `π` in the partition
family meets two distinct members of the corresponding mad family in infinite sets: one member meets it
infinitely, and the rest of the set meets a second member infinitely, since a member homogeneous for `π`
cannot contain all but finitely many points of the set.

Flag for the reviewer (no hypothesis added): both values are `sInf` in the glossary, so the inequality
reads with the junk value `0` if no shattering family were to exist. The argument does not need that
existence: it exhibits, from a partition family of least size, a shattering family whose size is at most
that of the partition family.

Dependency: the proof uses Lemma 9.14 as an imported statement, so its completeness depends on the proof
of that lemma in its own file.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Every infinite set `X` of naturals meets some member of a mad family `A` in an infinite set. Otherwise
`X` is almost disjoint from all of `A`, so adding it gives an almost disjoint family containing `A`;
maximality then forces `X ∈ A`, but `X` meets itself in the infinite set `X`. -/
private theorem exists_mem_inter_infinite {A : Set (Set ℕ)} (hA : IsMADFamily A) {X : Set ℕ}
    (hX : X.Infinite) : ∃ a ∈ A, (X ∩ a).Infinite := by
  by_contra h
  have hfin : ∀ a ∈ A, (X ∩ a).Finite := fun a ha =>
    Set.not_infinite.1 (fun hi => h ⟨a, ha, hi⟩)
  have hXin : X ∈ infSubsets (Set.univ : Set ℕ) :=
    (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hX⟩
  have hfam : IsAlmostDisjointFamily (insert X A) := by
    refine ⟨Set.insert_subset hXin hA.2.1.1, ?_⟩
    intro x hx y hy hxy
    rcases hx with rfl | hx <;> rcases hy with rfl | hy
    · exact absurd rfl hxy
    · exact hfin y hy
    · unfold AlmostDisjoint
      rw [Set.inter_comm]
      exact hfin x hx
    · exact hA.2.1.2 x hx y hy hxy
  have heq := hA.2.2 (insert X A) hfam (Set.subset_insert _ _)
  have hXA : X ∈ A := by
    have hmem : X ∈ insert X A := Set.mem_insert _ _
    rw [heq] at hmem
    exact hmem
  have hself := hfin X hXA
  rw [Set.inter_self] at hself
  exact hX hself

/-- If `H` is not almost homogeneous for `π`, and `a` is homogeneous for `π`, then `H \ a` is infinite:
otherwise `H \ a` is a finite exceptional set and `H ∩ a` is a homogeneous set with finite complement in
`H`, so `H` would be almost homogeneous. -/
private theorem infinite_sdiff_of_not_isAlmostHomogeneous {π : Finset ℕ → Fin 2} {H a : Set ℕ}
    (hH : H.Infinite) (hnot : ¬ IsAlmostHomogeneous π 2 H) (ha : IsHomogeneous π 2 a) :
    (H \ a).Infinite := by
  intro hfin
  apply hnot
  refine ⟨hH, H \ a, hfin, ?_⟩
  have hsub : H \ (H \ a) ⊆ a := by
    intro n hn
    obtain ⟨hnH, hnd⟩ : n ∈ H ∧ n ∉ H \ a := hn
    by_contra hna
    exact hnd ⟨hnH, hna⟩
  obtain ⟨c, hc⟩ := ha
  exact ⟨c, fun x hx => hc x ⟨hx.1.trans hsub, hx.2⟩⟩

/-- Shattering for the family of mad families attached to a colouring `π`. If `H` is infinite and not
almost homogeneous for `π`, and every member of the mad family `A` is homogeneous for `π`, then some two
distinct members of `A` meet `H` in infinite sets. -/
private theorem shatters_of_not_isAlmostHomogeneous {A : Set (Set ℕ)} {π : Finset ℕ → Fin 2}
    (hA : IsMADFamily A) (hAπ : ∀ a ∈ A, a.Infinite ∧ IsHomogeneous π 2 a) {H : Set ℕ}
    (hH : H.Infinite) (hnot : ¬ IsAlmostHomogeneous π 2 H) : Shatters A H := by
  obtain ⟨a, ha, haH⟩ := exists_mem_inter_infinite hA hH
  have hdiff := infinite_sdiff_of_not_isAlmostHomogeneous hH hnot (hAπ a ha).2
  obtain ⟨a', ha', ha'H⟩ := exists_mem_inter_infinite hA hdiff
  have hne : a' ≠ a := by
    intro heq
    rw [heq] at ha'H
    apply ha'H
    rw [Set.sdiff_inter_self]
    exact Set.finite_empty
  refine ⟨a, ha, a', ha', hne.symm, haH, ?_⟩
  have hsub : (H \ a) ∩ a' ⊆ H ∩ a' := fun n hn => ⟨hn.1.1, hn.2⟩
  exact Set.Infinite.mono hsub ha'H

/-- Halbeisen 9.15. The shattering number is at most the partition number. -/
theorem shatteringNumber_le_partitionNumber :
    shatteringNumber ≤ partitionNumber := by
  obtain ⟨P, hP, hPcard⟩ := partitionNumber_exists_witness
  choose A hA using exists_mad_family_homogeneous_for_colouring
  have hH : IsShatteringFamily (A '' P) := by
    refine ⟨?_, ?_⟩
    · rintro B ⟨π, -, rfl⟩
      exact ⟨(hA π).1, (hA π).2.1⟩
    · intro x hx
      obtain ⟨π, hπP, hnot⟩ := hP x hx
      refine ⟨A π, ⟨π, hπP, rfl⟩, ?_⟩
      exact shatters_of_not_isAlmostHomogeneous (hA π).1 (fun a ha => (hA π).2.2 a ha)
        ((mem_infSubsets_nat _ _).1 hx).2 hnot
  calc shatteringNumber ≤ #(A '' P) := shatteringNumber_le_of_witness hH
    _ ≤ #P := Cardinal.mk_image_le
    _ = partitionNumber := hPcard

end Halbeisen
