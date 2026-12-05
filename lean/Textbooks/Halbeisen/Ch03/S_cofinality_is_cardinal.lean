/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.cofinality_is_cardinal: the cofinality of a limit ordinal is a cardinal

This item is a remark: the cofinality of a limit ordinal is a cardinal number, as the definition of cofinality
makes evident. The book defines the cofinality only for infinite limit ordinals, as the least cardinality of a
cofinal set, so the formalization adds the hypothesis that the ordinal is a non-zero limit (Mathlib's
`Order.IsSuccLimit`), which is the restoration required for the dropped condition recorded for the cofinality
notion. The cofinality is Mathlib's `Ordinal.cof`, which is `Cardinal`-valued by its type, so the content of the
remark is carried by the statement that the cardinal's underlying ordinal is initial, using the book's
convention that cardinals are the initial ordinals. The claim is thin: it restates the typing of the notion.

No claim of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.cofinality_is_cardinal. For a limit ordinal `λ`, the cofinality `cf(λ)` is a cardinal, that
is, its underlying ordinal is an initial ordinal. -/
theorem cofinality_is_cardinal {o : Ordinal.{u}} (ho : Order.IsSuccLimit o) :
    Ordinal.IsInitial (Ordinal.cof o).ord := by
  -- The cofinality is a cardinal, and the ordinal of any cardinal is initial. The hypothesis that `o` is a
  -- limit is not needed for this: the typing of `Ordinal.cof` already gives a cardinal for every ordinal.
  exact (fun _ => Ordinal.isInitial_ord _) ho

end Halbeisen
