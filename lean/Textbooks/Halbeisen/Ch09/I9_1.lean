/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.1: the bounding number is at most the dominating number

The item states that the bounding number `𝔟` is at most the dominating number `𝔡`. Both are glossary
definitions on the Baire space `ℕ → ℕ`: `boundingNumber` is the least cardinality of an unbounded family and
`dominatingNumber` the least cardinality of a dominating family, where domination is the eventual strict order
`EventuallyLT`. The statement is about these two named cardinals and needs no hypothesis. The book's proof
shows that every dominating family is unbounded, which gives the inequality; that reduction belongs to the proof
stage and is not stated as a separate claim here.

Nothing in this item is deferred, and no degenerate-case hypothesis or reading choice is needed.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 9.1. The least cardinality of an unbounded family of functions `ω → ω` is at most the least
cardinality of a dominating family of such functions. -/
theorem boundingNumber_le_dominatingNumber : boundingNumber ≤ dominatingNumber := by
  sorry

end Halbeisen
