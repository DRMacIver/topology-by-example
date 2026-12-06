/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen, Related Result 65: the σ-reaping number

This file records the claims of the Related Result that introduces the σ-reaping number `𝔯_σ`. A family of
infinite sets is σ-reaping when no countable family of sets splits every member of it. The glossary of
Chapter 9 has no entry for this notion, and only this Related Result uses it, so the notion and the number
built from it are local definitions here. The book's remark that `𝔯 ≤ 𝔯_σ` is obvious is stated as a
Related Result; it is not proved in this formalization. The book's open question, whether `𝔯 = 𝔯_σ` is
provable in ZFC, and its literature pointers are not stated.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

-- LOCAL DEF
/-- Halbeisen, Related Result 65 (local notion). A σ-reaping family is a subfamily `R` of `[ω]^ω` for which
no countable family of sets `X` has the property that every member of `R` is split by some member of `X`.
Splitting already forces the splitting set to be infinite, so no restriction on the members of `X` is needed. -/
def IsSigmaReapingFamily (R : Set (Set ℕ)) : Prop :=
  R ⊆ infSubsets (Set.univ : Set ℕ) ∧
    ¬ ∃ X : Set (Set ℕ), X.Countable ∧ ∀ y ∈ R, ∃ x ∈ X, Splits x y

-- LOCAL DEF
/-- Halbeisen, Related Result 65 (local notion). The σ-reaping number `𝔯_σ` is the least cardinality of a
σ-reaping family, defined as an infimum in the same way as the glossary's reaping number. -/
noncomputable def sigmaReapingNumber : Cardinal.{0} :=
  sInf {κ | ∃ R : Set (Set ℕ), IsSigmaReapingFamily R ∧ #R = κ}

/-- Halbeisen, Related Result 65. The reaping number is at most the σ-reaping number. The book calls this
obvious: every σ-reaping family is a reaping family, since a single set is a countable family. -/
def RelatedResult.reapingNumber_le_sigmaReapingNumber : Prop :=
  reapingNumber ≤ sigmaReapingNumber

end Halbeisen
