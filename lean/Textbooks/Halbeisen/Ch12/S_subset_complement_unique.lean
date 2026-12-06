/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.S.subset_complement_unique: a set in `[ω]^ω` has at most one complement in `[ω]^ω`

The item observes that partitions of `ω` have no proper complements, in contrast with subsets of `ω`, by
means of an example: if `x, y, z` are countably infinite subsets of `ω` with `x ∪ y = x ∪ z = ω` and
`x ∩ y = x ∩ z = ∅`, then `y = z`. The statement is formalised for arbitrary `x, y, z : Set ℕ` in the
glossary's `infSubsets Set.univ`, which is the book's `[ω]^ω`. The infiniteness hypotheses are the book's
and are kept, although the conclusion does not use them.

The book's sentence is a general claim, not an exhibited object, so it is stated as a universally quantified
theorem and not as a specific witness. The book leaves the proof to the reader. The argument here is that `y` and `z` are both the
complement of `x` in `ω`, so they coincide; it is checked pointwise, and the infiniteness hypotheses are not used.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 12.S.subset_complement_unique. If `x, y, z` are countably infinite subsets of `ω` with
`x ∪ y = x ∪ z = ω` and `x ∩ y = x ∩ z = ∅`, then `y = z`. -/
theorem subset_complement_unique (x y z : Set ℕ)
    (hx : x ∈ infSubsets (Set.univ : Set ℕ))
    (hy : y ∈ infSubsets (Set.univ : Set ℕ))
    (hz : z ∈ infSubsets (Set.univ : Set ℕ))
    (hxy_union : x ∪ y = Set.univ) (hxz_union : x ∪ z = Set.univ)
    (hxy_inter : x ∩ y = ∅) (hxz_inter : x ∩ z = ∅) :
    y = z := by
  -- The three infiniteness hypotheses are not needed: each point of `ω` lies in `x` or in
  -- `y`, and in `x` or in `z`, and never in `x` together with `y` or `z`.
  have _ := hx
  have _ := hy
  have _ := hz
  ext n
  have hny : n ∈ x ∪ y := by rw [hxy_union]; trivial
  have hnz : n ∈ x ∪ z := by rw [hxz_union]; trivial
  by_cases hnx : n ∈ x
  · have hyn : n ∉ y := fun hy' => by
      have hi : n ∈ x ∩ y := ⟨hnx, hy'⟩
      rw [hxy_inter] at hi
      exact hi
    have hzn : n ∉ z := fun hz' => by
      have hi : n ∈ x ∩ z := ⟨hnx, hz'⟩
      rw [hxz_inter] at hi
      exact hi
    exact ⟨fun h => absurd h hyn, fun h => absurd h hzn⟩
  · have hyn : n ∈ y := hny.resolve_left hnx
    have hzn : n ∈ z := hnz.resolve_left hnx
    exact ⟨fun _ => hzn, fun _ => hyn⟩

end Halbeisen
