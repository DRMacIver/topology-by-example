/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.S.isomorphic_iff_mutual_rk: isomorphic ultrafilters are mutually Rudin–Keisler reducible

Unnumbered claim in the text after Theorem 11.23: two ultrafilters on `ω` are isomorphic exactly when each is
Rudin–Keisler reducible to the other. The Lean statement takes two `Ultrafilter ℕ` (all ultrafilters on `ω`, as
the book has it, with no freeness hypothesis) and states the equivalence with the glossary relations
`IsomorphicUltrafilters` and `RudinKeislerLE`, with no extra hypotheses. The book derives it at once from
Theorem 11.23 (Halbeisen 11.23, formalized in `Halbeisen/Ch11/I11_23.lean`, which the proof stage will import);
that item is not imported here because the statement does not use it.

The book's next result, Fact 11.24 on functions that are one-to-one on a set in the ultrafilter, is a separate
item and is not stated in this file. Nothing in this item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 11.S.isomorphic_iff_mutual_rk. Two ultrafilters on `ω` are isomorphic if and only if each is
Rudin–Keisler reducible to the other. -/
theorem isomorphicUltrafilters_iff_rudinKeislerLE_and_rudinKeislerLE (U V : Ultrafilter ℕ) :
    IsomorphicUltrafilters U V ↔ RudinKeislerLE U V ∧ RudinKeislerLE V U := by
  sorry

end Halbeisen
