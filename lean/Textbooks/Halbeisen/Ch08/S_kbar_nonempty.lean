/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch08

/-!
# Halbeisen 8.S.kbar_nonempty: the collection of finite models of T is non-empty

This item says that the collection `K̄` of models of the theory `T` whose domains are finite subsets
of `ω` is non-empty, justified by the remark that finite models of `T` are easy to construct. The
statement is about the glossary's `Ch8.Kbar`, which keeps the requirement that the domain lie in `ω`.
Nothing is deferred, and the item adds no hypothesis. The statement is true for the empty domain
already, since `∅` is a finite subset of `ω` and the empty structure satisfies every clause of `T`.
The book's construction of further finite models is not needed for this claim.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 8.S.kbar_nonempty. The collection `K̄` of finite models of the theory `T` with domain a
finite subset of `ω` is non-empty. -/
theorem kbar_nonempty : Ch8.Kbar ≠ ∅ := by
  sorry

end Halbeisen
