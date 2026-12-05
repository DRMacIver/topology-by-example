/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.3: the partition form of Ramsey's theorem

The item states that for a Ramsey partition-family `C` and a colouring of the finite partitions with `n` blocks
by `r` colours (both `n` and `r` positive), some member `X` of `C` has a monochromatic star-neighbourhood
`(X)^(n)*`. The Lean statement uses the glossary notions `IsRamseyPartitionFamily`, `omegaFiniteNBlocks` and
`xNStar`, and takes the colouring as a total function on `Set (Set ℕ)` whose values matter only on `(ω)^(n)`.

The book's standing assumption `X ∈ (ω)^ω` for the star-neighbourhood is restored explicitly, as the dropped
condition of `xNStar` requires, by putting `X ∈ omegaInfPartitions` into the conclusion. It already follows from
`IsRamseyPartitionFamily C`, since a complete family lies in `(ω)^ω`, so this adds no content.

The book's proof is not formalized here and is not stated. Its use of Carlson's Lemma (Lemma 12.4) belongs to
that proof, so no cited proposition is needed as a hypothesis.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 12.3. For a Ramsey partition-family `C` and positive `n` and `r`, every colouring of the finite
partitions with `n` blocks by `r` colours is constant on the star-neighbourhood `(X)^(n)*` of some member
`X ∈ C`. -/
theorem partition_ramsey_theorem {C : Set (Set (Set ℕ))} (hC : IsRamseyPartitionFamily C)
    {n r : ℕ} (hn : 0 < n) (hr : 0 < r) (col : Set (Set ℕ) → Fin r) :
    ∃ X ∈ C, X ∈ omegaInfPartitions ∧ ∃ j : Fin r, ∀ S ∈ xNStar X n, col S = j := by
  sorry

end Halbeisen
