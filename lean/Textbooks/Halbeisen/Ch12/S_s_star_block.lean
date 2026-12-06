/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.S.s_star_block: blocks of the members of a dual Ellentuck neighbourhood around `S^*`

The item observes that, when the pair `(S^*, X)` gives a dual Ellentuck neighbourhood, every infinite
partition `Y` in that neighbourhood has a block which misses the domain of `S` and meets the domain of
`S^*` exactly in the number `n = Dom(S)`. The statement is rendered with the glossary notions
`partitionStar`, `IsDualEllentuckPair` and `dualEllentuckNbhd`. The number `n` of the book, with
`Dom(S) = n`, is a named natural number `n` with `partitionDom S = Set.Iio n`; it exists because
`S ∈ ((ω))`, and the book's use of `{Dom(S)}` as the singleton `{n}` is kept literally.

Two dropped conditions of the glossary are restored as the book's standing assumptions: `S ∈ ((ω))`,
which `partitionStar` needs (hypothesis `hS`), and the standing pair of the dual Ellentuck neighbourhood,
`IsDualEllentuckPair (partitionStar S) X` (hypothesis `hX`). No other hypothesis is added. The claim is
stated for every member `Y` of the neighbourhood, with the conclusion asserting the existence of a block
`y ∈ Y`. The proof takes the block of the neighbourhood that the partition condition `S^* ≼ Y` assigns to the
new block `{n}`: that block meets `Dom(S^*)` in `{n}`, and since `Dom(S) = n` it misses `Dom(S)`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 12.S.s_star_block. Let `S` be a finite partition with `Dom(S) = n`, and let `X` be such that
`(S^*, X)` is a dual Ellentuck neighbourhood. Then every infinite partition `Y` in the neighbourhood
`(S^*, X)^ω` has a block `y` that misses `Dom(S)` and meets `Dom(S^*)` exactly in `{n}`. -/
theorem dual_ellentuck_block_star {S X : Set (Set ℕ)} (hS : S ∈ omegaFinPartitions)
    (hX : IsDualEllentuckPair (partitionStar S) X) (n : ℕ) (hn : partitionDom S = Set.Iio n) :
    ∀ Y ∈ dualEllentuckNbhd (partitionStar S) X,
      ∃ y ∈ Y, y ∩ partitionDom S = ∅ ∧ y ∩ partitionDom (partitionStar S) = {n} := by
  obtain ⟨-, -⟩ := hS
  obtain ⟨-, -, -⟩ := hX
  intro Y hY
  have hncard : (partitionDom S).ncard = n := by
    rw [hn, Set.ncard_Iio_nat]
  have hncard' : (⋃₀ S).ncard = n := hncard
  have hPD : partitionDom (partitionStar S) = {n} ∪ partitionDom S := by
    unfold partitionStar partitionDom
    rw [Set.sUnion_insert, hncard']
  have hmem : ({n} : Set ℕ) ∈ partitionStar S := by
    unfold partitionStar
    rw [hncard]
    exact Set.mem_insert _ _
  obtain ⟨x, hxY, hx⟩ := hY.2.1 {n} hmem
  refine ⟨x, hxY, ?_, hx⟩
  refine Set.eq_empty_iff_forall_notMem.mpr ?_
  rintro z ⟨hzx, hzD⟩
  have hzS : z ∈ partitionDom (partitionStar S) := by
    rw [hPD]
    exact Or.inr hzD
  have hz1 : z ∈ ({n} : Set ℕ) := by
    rw [← hx]
    exact ⟨hzx, hzS⟩
  have hz2 : z = n := hz1
  rw [hn] at hzD
  have hzlt : z < n := hzD
  omega

end Halbeisen
