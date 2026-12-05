/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.9: Q-points are exactly the ultrafilters that meet every interval partition in a thin set

The item characterises the Q-points among free ultrafilters by a condition on interval partitions of `ω`.
An interval partition is an indexed partition of `ω` whose pieces are all of the form `Set.Icc a b`. The
glossary's `IsQPointUltrafilter` asks for a set in the ultrafilter that meets each piece in at most one point,
for every partition into finite pieces; the item asks for the same conclusion only for interval partitions.
The thin-piece condition is rendered as `Set.Subsingleton`. The standing condition that the ultrafilter lies
in `[ω]^ω` is the glossary's `IsFreeUltrafilter`, and it appears as a hypothesis of the theorem, since the
equivalence is false for principal ultrafilters without it.

The partition is taken as a function `ℕ → Set ℕ`, following the glossary. The pieces of an interval partition
are allowed to be empty, which is the glossary's convention (no nonemptiness clause); this does not change the
truth of the statement, because an empty piece meets every set in at most one point.

No degenerate-case hypothesis is added and no hypothesis is removed. The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 11.9. For a free ultrafilter `U` on `ω`: `U` is a Q-point exactly when every interval partition of
`ω` admits a member of `U` that contains at most one element of each piece. -/
theorem isQPointUltrafilter_iff_forall_interval_partition (U : Ultrafilter ℕ) (hU : IsFreeUltrafilter U) :
    IsQPointUltrafilter U ↔
      ∀ u : ℕ → Set ℕ, IsIntervalPartition u → ∃ x ∈ U, ∀ n, (x ∩ u n).Subsingleton := by
  sorry

end Halbeisen
