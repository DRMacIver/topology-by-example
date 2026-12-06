/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch22

/-!
# Halbeisen 22.S.coded_dense_set_open_dense: the coded dense set of an open dense set is open dense

The item says that, for an open dense set `𝒪` of the Baire space, the set `𝒟(𝒪)` of Cohen conditions
whose basic open sets lie inside `𝒪` is an open dense subset of Cohen forcing `⋃_n ⁿω`. The glossary
defines `codedDense` for every set of reals, so the hypotheses that the book's `𝒪` is open and dense are
restored explicitly as `IsBaireOpen 𝒪` and `IsDenseSet 𝒪`. The conclusion uses the glossary's
`IsOpenDense` (an upward closed cofinal set, the Chapter 14 and 15 reading of open dense in a forcing poset). No degenerate-case hypothesis is needed.
The book omits the proof as obvious; here the proof is left as `by sorry` pending the proof stage.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 22.S.coded_dense_set_open_dense. If a set of reals is open and dense in the Baire space, then
the Cohen conditions whose basic open sets lie inside it form an open dense set of Cohen forcing. -/
theorem isOpenDense_codedDense_of_isBaireOpen_of_isDenseSet {𝒪 : Set (ℕ → ℕ)}
    (hopen : IsBaireOpen 𝒪) (hdense : IsDenseSet 𝒪) :
    IsOpenDense (codedDense 𝒪) := by
  sorry

end Halbeisen
