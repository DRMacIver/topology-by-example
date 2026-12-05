/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.S.q_s_segmented: the partitions Q_s of finite sets of positive integers

The item observes that, for every finite set `s` of positive integers, the family `Q_s` of intervals
`[k_i, k_{i+1})` is a segmented partition whose domain is the number `max(s)`. The statement is rendered
with the glossary notions `segmentFinitePartition`, `IsPartition`, `IsSegmentedPartition` and `omegaDot`,
and the domain `Dom(Q_s)` is `partitionDom`, compared with the number `max(s)` written as `Set.Iio`.

Two glossary conditions that the book relies on are restored explicitly. The first is the standing
assumption `s ⊆ ω̇` of the book's finite set `s`, which is the membership `s ∈ fin(ω̇)` (hypothesis
`hs`). The second is the partition property: `IsSegmentedPartition` does not require a partition, so
the statement also asserts `IsPartition`. The number `max(s)` is written `s.sup id`, the largest element
of `s` and `0` for the empty set; this is the book's own reading of `max(s)` as `⋃s` (Chapter 10), and with
it the claim also holds for `s = ∅` (then `Q_s` is empty and its domain is `0`), so no nonemptiness
hypothesis is needed. The proof is omitted here and will be supplied later.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 12.S.q_s_segmented. For a finite set `s` of positive integers, the family `Q_s` is a
partition, it is segmented, and its domain is the number `max(s)` (read as `⋃s`, so `0` for `s = ∅`). -/
theorem segmentFinitePartition_segmented (s : Finset ℕ) (hs : (s : Set ℕ) ⊆ omegaDot) :
    IsPartition (segmentFinitePartition s) ∧ IsSegmentedPartition (segmentFinitePartition s) ∧
      partitionDom (segmentFinitePartition s) = Set.Iio (s.sup id) := by
  sorry

end Halbeisen
