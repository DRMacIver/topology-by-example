/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch25

/-!
# Halbeisen 25.S.df_open_dense: the sets D_f are open dense in Miller forcing

For every function `f : ℕ → ℕ`, the set `D_f` of Miller conditions in which every splitting node `s` and
every immediate successor value `n` of `s` satisfy `f(|s|) < n` is open dense in Miller forcing. The glossary
name is `Halbeisen.millerDf f` (defined with the other named sets of Chapter 25), the Miller conditions are
the glossary type `Halbeisen.MillerForcing`, and "open dense" is the glossary predicate `Halbeisen.IsOpenDense`
(upward closed and cofinal in the forcing order). The book leaves the proof to the reader, so the item is
stated here without proof.

The statement is for every `f`, as in the book; the phrase "in V" is not needed for this poset-level claim.
Nothing is added to the book's hypotheses. The item's deferred parts: none. The book's Miller conditions
include the empty tree; the glossary type `MillerForcing` requires the root to be a node, as the glossary
records, and that convention is used as stated.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 25.S.df_open_dense. For every function `f : ℕ → ℕ`, the set `D_f` of Miller conditions is
open dense in Miller forcing: it is upward closed in the forcing order and every Miller condition has an
extension in it. -/
theorem millerDf_isOpenDense (f : ℕ → ℕ) : IsOpenDense (millerDf f) := by
  sorry

end Halbeisen
