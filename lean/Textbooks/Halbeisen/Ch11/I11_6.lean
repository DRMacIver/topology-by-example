/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.6: Ramsey, partition and happy ultrafilters

The item says that for a free ultrafilter on `ω` three conditions are equivalent: the ultrafilter is Ramsey;
every infinite partition of `ω` either has a piece in the ultrafilter or is met by some set of the ultrafilter
in at most one point of each piece; and the ultrafilter is a happy family. The three conditions are stated
together as a list of propositions with `List.TFAE`.

The statement uses the glossary notions: `IsFreeUltrafilter` and `IsRamseyUltrafilter` for the first condition,
`IsIndexedPartition` (a family of sets indexed by `ω` that covers `ω` with pairwise disjoint pieces) for the
partition, and `IsHappyFamily` applied to the family of members of the ultrafilter for the third. The book's
"at most one point" is `Set.Subsingleton` of the intersection, which is the same condition for a set of
naturals. The book's "unique" index is stated with `∃!`. The pieces of a partition are not required to be
nonempty, as the glossary records. The hypothesis that the ultrafilter is free is the book's standing
hypothesis for this item.

The book's proof uses Proposition 11.5 and Proposition 4.1, which are not restated here; the proof is
pending in this formalization.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 11.6. For a free ultrafilter `U` on `ω`, the following are equivalent: `U` is a Ramsey
ultrafilter; for every infinite indexed partition of `ω`, either exactly one piece lies in `U`, or some set in
`U` meets each piece in at most one point; and `U` is a happy family. -/
theorem ramsey_iff_partition_iff_happy (U : Ultrafilter ℕ) (hU : IsFreeUltrafilter U) :
    List.TFAE
      [ IsRamseyUltrafilter U,
        ∀ u : ℕ → Set ℕ, IsIndexedPartition u →
          ((∃! i, u i ∈ (U : Filter ℕ)) ∨ ∃ x ∈ (U : Filter ℕ), ∀ i, (x ∩ u i).Subsingleton),
        IsHappyFamily (U : Filter ℕ).sets ] := by
  sorry

end Halbeisen
