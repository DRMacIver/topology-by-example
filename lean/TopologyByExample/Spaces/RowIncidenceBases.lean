/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RowIncidenceBounded
public import TopologyByExample.Theorems.BasisMultiplicity
import all TopologyByExample.Spaces.RowIncidenceBounded

/-!
# Separating point-countable bases from σ-point-finite bases

Requiring the first column in a neighbourhood of a foot keeps the base
point-countable. A countable rectangle meets infinitely many members of
a single layer in any proposed σ-point-finite base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.RowIncidence.Bounded

open Point

private def patch (i : Label) (n : ℕ) := (tests true).branch i (Iio (n + 1))

private theorem smaller {U : Set (Space true)} (ho : IsOpen U) {i : Label} (hi : foot i ∈ U) :
    ∃ n, patch i n ⊆ U := by
  obtain ⟨s, hs, hu⟩ := ho.1 i hi
  obtain ⟨n, hn⟩ := hs.bddAbove
  exact ⟨n, ((tests true).branch_antitone i
    (show s ⊆ Iio (n + 1) from fun _ hk ↦ Nat.lt_succ_of_le (hn hk))).trans hu⟩

/-- A basis uses finite test requirements and nonempty finite initial segments at the feet. -/
theorem pointCountableBase : HasPointCountableBase (Space true) := by
  let P := tests true
  let B := P.cone '' {s | s.Finite} ∪ ⋃ i, range (patch i)
  refine ⟨B, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩
  · rintro _ (⟨s, hs, rfl⟩ | h)
    · exact P.open_cone hs
    obtain ⟨i, n, rfl⟩ := mem_iUnion.mp h
    exact P.open_branch i (finite_Iio _)
  · rintro (i | t) U hx ho
    · obtain ⟨n, hn⟩ := smaller ho hx
      exact ⟨patch i n, Or.inr (mem_iUnion.mpr ⟨i, mem_range_self n⟩), Or.inl rfl, hn⟩
    obtain ⟨s, hs, ht, hu⟩ := ho.2 t hx
    exact ⟨_, Or.inl ⟨s, hs, rfl⟩, ht, hu⟩
  rintro (i | t)
  · apply (countable_range (patch i)).mono
    rintro _ ⟨(⟨s, _, rfl⟩ | h), hm⟩
    · exact False.elim hm
    obtain ⟨j, n, rfl⟩ := mem_iUnion.mp h
    obtain rfl := (tests true).foot_mem_branch.mp hm
    exact mem_range_self n
  have hs : (Prod.fst '' t.val).Countable := t.property.2 rfl
  have ht : t.val.Countable := by
    apply (hs.prod (countable_univ (α := ℕ))).mono
    exact fun p hp ↦ ⟨mem_image_of_mem _ hp, mem_univ _⟩
  apply (((countable_ofPred_finite_subset ht).image P.cone).union
    (hs.biUnion fun i _ ↦ countable_range (patch i))).mono
  rintro _ ⟨(⟨s, hf, rfl⟩ | h), hm⟩
  · exact Or.inl ⟨s, ⟨hf, hm⟩, rfl⟩
  obtain ⟨i, n, rfl⟩ := mem_iUnion.mp h
  have h0 : (i, 0) ∈ t.val := (tests true).test_mem_branch.mp hm
    ⟨0, Nat.zero_lt_succ _, rfl⟩
  exact Or.inr (mem_iUnion₂.mpr ⟨i, ⟨_, h0, rfl⟩, mem_range_self n⟩)

/-- A single test can belong to infinitely many chosen neighbourhoods in one layer. -/
theorem not_sigmaPointFiniteBase : ¬HasSigmaPointFiniteBase (Space true) := by
  rintro ⟨B, hb, hf⟩
  choose U hu hx hs using fun i : Label ↦ hb.isOpen_iff.mp
    ((tests true).open_branch i finite_empty) (foot i) (Or.inl rfl)
  choose k hk using fun i ↦ mem_iUnion.mp (hu i)
  choose n hn using fun i ↦ smaller (hb.isOpen (hu i)) (hx i)
  have hi : Function.Injective U := by
    intro i j he
    exact (tests true).foot_mem_branch.mp (hs j (he ▸ hx i))
  let A (p : ℕ × ℕ) := {i | k i = p.1 ∧ n i = p.2}
  obtain ⟨⟨l, m⟩, hp⟩ : ∃ p, ¬(A p).Countable := by
    by_contra! h
    apply labels_uncountable
    apply (countable_iUnion h).mono
    exact fun i _ ↦ mem_iUnion.mpr ⟨(k i, n i), rfl, rfl⟩
  have hinf : (A (l, m)).Infinite := fun h ↦ hp h.countable
  obtain ⟨s, hsub, hc, hi'⟩ := hinf.exists_subset_countable_infinite
  let t : (tests true).Test := ⟨_, valid_rectangle true s (m + 1) fun _ ↦ hc⟩
  apply hi'
  refine ((hf l (test t)).preimage hi.injOn).subset ?_
  intro i h
  obtain ⟨hki, hni⟩ : k i = l ∧ n i = m := hsub h
  refine ⟨hki ▸ hk i, hn i ?_⟩
  rw [hni]
  apply (tests true).test_mem_branch.mpr
  rintro _ ⟨a, ha, rfl⟩
  exact ⟨h, ha⟩

end TopologyByExample.RowIncidence.Bounded
