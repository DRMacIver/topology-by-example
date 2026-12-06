/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.S.segmented_blocks_finite: blocks of infinite segmented partitions are finite

The item observes that every block of a segmented partition of `ω` is finite, for the segmented partitions
that the book denotes `⟨ω⟩^ω`. The glossary's `segmentedPartitions` does not itself require infinitely many
blocks, so the statement restores that condition as the hypothesis `P.Infinite`, following the book's
identification `⟨ω⟩^ω = {P_x : x ∈ [ω̇]^ω}`, whose members all have infinitely many blocks. Without it the
claim is false: `{{0}, {1, 2, 3, …}}` is a segmented partition of `ω` with an infinite block. The proof
uses that an infinite block admits no greatest element, so every other block lies below its least element,
and only finitely many disjoint nonempty blocks fit there.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 12.S.segmented_blocks_finite. In a segmented partition of `ω` with infinitely many blocks,
every block is a finite set of naturals. The hypothesis `P.Infinite` is the book's superscript `ω` in
`⟨ω⟩^ω`; see the module docstring. -/
theorem segmentedPartition_blocks_finite {P : Set (Set ℕ)} (hP : P ∈ segmentedPartitions)
    (hinf : P.Infinite) : ∀ p ∈ P, p.Finite := by
  have hP' := hP
  simp only [segmentedPartitions, Set.mem_ofPred_eq] at hP'
  obtain ⟨hpart, hseg⟩ := hP'
  intro p hp
  by_contra hpf
  -- Any other block `q'` lies strictly below the least element of `p`, and its greatest element is
  -- the witness of that bound.
  have hcase : ∀ q' ∈ P, q' ≠ p → ∃ a, IsGreatest q' a ∧ ∃ b, IsLeast p b ∧ a < b := by
    intro q' hq' hne
    rcases hseg p hp q' hq' (Ne.symm hne) with ⟨a, ha, _⟩ | h
    · exact absurd (Set.Finite.subset (Set.finite_Iic a) (fun x hx => ha.2 hx)) hpf
    · exact h
  obtain ⟨q, hq⟩ := (hinf.sdiff (Set.finite_singleton p)).nonempty
  obtain ⟨_, _, b, hb, _⟩ := hcase q hq.1 hq.2
  have key : ∀ q' ∈ P, q' ≠ p → ∃ a, IsGreatest q' a ∧ a < b := by
    intro q' hq' hne
    obtain ⟨a, ha, b', hb', hab⟩ := hcase q' hq' hne
    rw [hb'.unique hb] at hab
    exact ⟨a, ha, hab⟩
  choose! f hf using key
  -- The blocks other than `p` are disjoint and each has its greatest element below `b`, so there are
  -- finitely many of them.
  have hfin : (P \ {p}).Finite := by
    apply Set.Finite.of_finite_image (f := f)
    · apply (Set.finite_Iio b).subset
      rintro _ ⟨q', hq', rfl⟩
      exact (hf q' hq'.1 hq'.2).2
    · intro q1 h1 q2 h2 heq
      by_contra hne
      have hd : Disjoint q1 q2 := hpart.1.2 q1 h1.1 q2 h2.1 hne
      have ha1 : f q1 ∈ q1 := (hf q1 h1.1 h1.2).1.1
      have ha2 : f q1 ∈ q2 := by
        rw [heq]
        exact (hf q2 h2.1 h2.2).1.1
      exact Set.disjoint_left.mp hd ha1 ha2
  have hsub : P ⊆ insert p (P \ {p}) := by
    intro q' hq'
    by_cases h : q' = p
    · rw [h]
      exact Set.mem_insert _ _
    · exact Set.mem_insert_of_mem _ ⟨hq', h⟩
  exact hinf (Set.Finite.subset (hfin.insert p) hsub)

end Halbeisen
