/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.14: the increasing enumerations of an ultrafilter

The item concerns the family of increasing enumerations `f_x`, for `x` ranging over the members of an
ultrafilter `U` on `ω`. Part (a) says that for a free ultrafilter this family is unbounded (no single
function eventually dominates all of its members). Part (b) says that for a Q-point this family is
dominating (every function is eventually dominated by one of its members). Both are stated for the
glossary predicates `IsFreeUltrafilter`, `IsQPointUltrafilter`, `IsUnboundedFamily` and `IsDominatingFamily`,
with the family written as `incEnum '' {x | x ∈ U}`. Freeness is part of each hypothesis, so every member
`x` of `U` is infinite and `incEnum x` is the book's `f_x`; no separate infiniteness hypothesis is stated.
The preamble's "free family `U ⊆ [ω]^ω`" is carried by these hypotheses. No claim of the item is deferred.

The proof is pending in this formalization.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 11.14 (a). If `U` is a free ultrafilter on `ω`, then the family `{f_x : x ∈ U}` of increasing
enumerations of its members is unbounded in `ω^ω`. -/
theorem incEnum_unbounded_of_free_ultrafilter (U : Ultrafilter ℕ) (hU : IsFreeUltrafilter U) :
    IsUnboundedFamily (incEnum '' {x : Set ℕ | x ∈ U}) := by
  sorry

/-- Halbeisen 11.14 (b). If `U` is a Q-point on `ω`, then the family `{f_x : x ∈ U}` of increasing
enumerations of its members is dominating in `ω^ω`. -/
theorem incEnum_dominating_of_qPoint_ultrafilter (U : Ultrafilter ℕ) (hU : IsQPointUltrafilter U) :
    IsDominatingFamily (incEnum '' {x : Set ℕ | x ∈ U}) := by
  sorry

end Halbeisen
