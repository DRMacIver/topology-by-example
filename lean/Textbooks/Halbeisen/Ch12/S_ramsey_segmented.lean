/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.S.ramsey_segmented: Ramsey's theorem for segmented partitions

The item states a version of Ramsey's theorem in which the homogeneous objects are segmented partitions
of `ω`. Given any finite-colour assignment on the size-`n` segmented partitions, one may find an infinite
segmented partition `P` whose star-neighbourhood `⟨P⟩^(n)*` carries a single colour. The statement is
rendered with the glossary notions `segmentedPartitions`, `segmentedStar` and `segmentedFiniteBlocks`.
Colourings are total functions on the family of partitions of `ω` into sets of naturals, as the
standing conventions prescribe; only their values on `⟨ω⟩^(n)` enter the statement, since
`segmentedStar` is contained in `⟨ω⟩^(n)`.

Two points of the rendering are worth recording. First, the glossary notion `segmentedPartitions`
does not require the partition to be infinite, so the word "infinite" of the book is written out as the
explicit clause `P.Infinite`. Second, the book's "monochromatic" for a family of partitions is rendered
as the existence of one colour that every member of `⟨P⟩^(n)*` receives; the glossary predicate
`IsMonochromatic` is about finite subsets of a set and does not apply to this family. No hypothesis is
added. The proof is omitted here and will be supplied later.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 12.S.ramsey_segmented. For all numbers `n` and `r` and every colouring `c` of the
segmented partitions of `ω` of size `n` with `r` colours, there is an infinite segmented partition `P`
of `ω` and one colour `k` that every member of the star-neighbourhood `⟨P⟩^(n)*` receives. -/
theorem ramsey_segmented_partitions (n r : ℕ) (c : Set (Set ℕ) → Fin r) :
    ∃ P ∈ segmentedPartitions, P.Infinite ∧ ∃ k : Fin r, ∀ Q ∈ segmentedStar P n, c Q = k := by
  sorry

end Halbeisen
