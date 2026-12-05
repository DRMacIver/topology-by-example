/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch14

/-!
# Halbeisen 14.4: the continuum version of Martin's Axiom fails

The item states that the statement MA(𝔠), Martin's Axiom for families of exactly the size of the
continuum, is false. In the glossary this is the negation of `Halbeisen.MAκ` at `Cardinal.continuum`,
where `MAκ κ` asks for generic filters on every nonempty ccc poset in `Type` and every family of at
most `κ` open dense sets. The statement is a single negated claim with no extra hypotheses. The book's
proof counts a family of `𝔠` dense sets on `Fn(ω, 2)` that admits no generic filter; it uses the ccc
property of that poset from Corollary 14.3, which is formalized in its own item file and is not
imported here, since the statement does not depend on it. The proof is deferred to a later stage.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 14.4. The statement MA(𝔠) fails: there is a ccc poset and a family of at most 𝔠
open dense subsets of it with no generic filter. -/
theorem not_maKappa_continuum : ¬ MAκ Cardinal.continuum.{0} := by
  sorry

end Halbeisen
