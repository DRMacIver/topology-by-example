/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.S.ramsey_partition_family_examples: the family of infinite partitions is a Ramsey partition-family

The item records as an obvious example that the family `(ω)^ω` of infinite partitions of `ω` is a Ramsey
partition-family. The statement applies the glossary predicate `IsRamseyPartitionFamily` to `omegaInfPartitions`.
That predicate contains the book's requirement that the family be complete, which the glossary keeps in the
predicate itself, and the requirement that the Maiden has no winning strategy in the partition game. No hypothesis
is added. The item's remaining text, about the families `(X)^ω` for an infinite partition `X` and about a
non-trivial example built from a Ramsey ultrafilter, is a separate item and is not stated in this file.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 12.S.ramsey_partition_family_examples. The family `(ω)^ω` of infinite partitions of `ω` is a
Ramsey partition-family. -/
theorem omegaInfPartitions_isRamseyPartitionFamily : IsRamseyPartitionFamily omegaInfPartitions := by
  sorry

end Halbeisen
