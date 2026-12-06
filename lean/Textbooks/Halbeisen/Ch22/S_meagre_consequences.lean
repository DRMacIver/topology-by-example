/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch22
import Halbeisen.Ch22.S_eventually_constant_c0
import Halbeisen.Ch22.S_nowhere_dense_closure

/-!
# Halbeisen 22.S.meagre_consequences: meagre sets, F_σ supersets and co-meagre G_δ subsets

The item makes three claims about meagre subsets of the Baire space `ℕ → ℕ`: the set `C₀` of eventually
constant functions is meagre; every meagre set lies in a meagre `F_σ` set; and the complement of a meagre set
contains a `G_δ` set whose own complement is meagre. The justification for the last two relies on a fact about
taking topological hulls of nowhere dense sets. That fact is the separate item 22.S.nowhere_dense_closure
(`isNowhereDenseSet_closure`), and it is imported here rather than restated. The set `C₀` is the named object
of item 22.S.eventually_constant_c0 (`eventuallyConstantFunctions`), also imported. The notions used are the
glossary's `IsBaireMeagre`, `IsFSigma` and Mathlib's `IsGδ`. A co-meagre set is read as a set whose complement
is meagre; the glossary has no separate name for it, so it is written as `IsBaireMeagre Bᶜ`. No glossary notion
used here drops a condition the item relies on, and no convention or degenerate-case hypothesis is added.
Each claim is a separate theorem.

Not formalized: none. The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 22.S.meagre_consequences. The set `C₀` of eventually constant functions is meagre in the Baire
space. -/
theorem eventuallyConstantFunctions_isBaireMeagre : IsBaireMeagre eventuallyConstantFunctions := by
  sorry

/-- Halbeisen 22.S.meagre_consequences. Every meagre subset of the Baire space is contained in a meagre `F_σ`
subset of the Baire space. -/
theorem exists_meagre_fSigma_superset (A : Set (ℕ → ℕ)) (hA : IsBaireMeagre A) :
    ∃ B : Set (ℕ → ℕ), A ⊆ B ∧ IsBaireMeagre B ∧ IsFSigma B := by
  sorry

/-- Halbeisen 22.S.meagre_consequences. The complement of a meagre subset of the Baire space contains a `G_δ`
set whose complement is meagre, that is, a co-meagre `G_δ` set. -/
theorem exists_coMeagre_gDelta_subset_compl (A : Set (ℕ → ℕ)) (hA : IsBaireMeagre A) :
    ∃ B : Set (ℕ → ℕ), B ⊆ Aᶜ ∧ IsGδ B ∧ IsBaireMeagre Bᶜ := by
  sorry

end Halbeisen
