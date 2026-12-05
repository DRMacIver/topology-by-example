/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch14

/-!
# Halbeisen 14.S.filter_union_is_function: the union of a poset filter of finite partial functions

An example in the chapter's discussion of forcing posets, for the poset `Fn(I, J)` of finite partial
functions ordered by extension. Take a poset filter `F` on `Fn(I, J)`, in the sense of the glossary
(a nonempty set that is directed upwards and downwards closed). The union of the members of `F`, read
as a set of pairs `(i, j)` where some member takes the value `j` at `i`, is then the graph of a function
from some subset `X` of `I` into `J`. The subset `X` is not specified and may be infinite.

The union is written as the local definition `fnUnionGraph`. The statement is an existence claim about
`X` and the function, and it states exactly that the union is the graph of a function on `X`. Every
claim of the item is in scope. Nothing is deferred. The poset filter is the glossary's `IsPosetFilter`,
which follows the chapter's reversed order.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

universe u v

-- LOCAL DEF
/-- Halbeisen 14.S.filter_union_is_function. Local: the union of a family `F` of finite partial functions,
regarded as the set of pairs `(i, j)` for which some member of `F` takes the value `j` at `i`. -/
def fnUnionGraph {I : Type u} {J : Type v} (F : Set (FnPoset I J)) : Set (I × J) :=
  {ij | ∃ p ∈ F, p.1 ij.1 = some ij.2}

/-- Halbeisen 14.S.filter_union_is_function. If `F` is a poset filter on `Fn(I, J)`, then there is a
subset `X` of `I` such that the union of `F` is the graph of a function from `X` into `J`. -/
theorem filter_union_is_function {I : Type u} {J : Type v} (F : Set (FnPoset I J))
    (hF : IsPosetFilter F) :
    ∃ X : Set I, ∃ f : X → J, ∀ i j, (i, j) ∈ fnUnionGraph F ↔ ∃ hi : i ∈ X, f ⟨i, hi⟩ = j := by
  sorry

end Halbeisen
