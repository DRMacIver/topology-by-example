/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.3: the splitting number is at most the dominating number

The item states that the splitting number `𝔰` is at most the dominating number `𝔡`. Both are glossary definitions
of type `Cardinal.{0}`: `splittingNumber` is the least cardinality of a splitting family of infinite subsets of
the naturals, and `dominatingNumber` is the least cardinality of a dominating family of functions `ℕ → ℕ`. The
statement is therefore about those two named objects, and it needs no hypothesis: the glossary already supplies
the witnesses that make both minima meaningful. The book's proof is not formalized here; it constructs a splitting
family from a dominating family and is left to the proof stage.

The item has a single claim, and no part of it is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open scoped Cardinal

/-- Halbeisen 9.3. The splitting number `𝔰` is at most the dominating number `𝔡`. -/
theorem splittingNumber_le_dominatingNumber : splittingNumber ≤ dominatingNumber := by
  sorry

end Halbeisen
