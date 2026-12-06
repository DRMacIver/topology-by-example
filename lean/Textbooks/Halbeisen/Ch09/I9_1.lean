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
`EventuallyLT`. The statement is about these two named cardinals and needs no hypothesis. The proof
shows that every dominating family is unbounded, which gives the inequality: a dominating family is unbounded
because a function that dominates `f` cannot itself be dominated by `f`.

Nothing in this item is deferred, and no degenerate-case hypothesis or reading choice is needed.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Every dominating family is unbounded. Given `f`, a member `g` of the family dominates `f`; the function
`g` cannot in turn be dominated by `f`, since both eventual inequalities would clash at a large enough index. -/
private theorem isUnboundedFamily_of_isDominatingFamily {D : Set (ℕ → ℕ)} (hD : IsDominatingFamily D) :
    IsUnboundedFamily D := by
  intro f
  obtain ⟨g, hgD, hfg⟩ := hD f
  refine ⟨g, hgD, ?_⟩
  intro hgf
  obtain ⟨n, hn⟩ := hfg
  obtain ⟨m, hm⟩ := hgf
  exact lt_asymm (hn (max n m) (le_max_left _ _)) (hm (max n m) (le_max_right _ _))

/-- Halbeisen 9.1. The least cardinality of an unbounded family of functions `ω → ω` is at most the least
cardinality of a dominating family of such functions. -/
theorem boundingNumber_le_dominatingNumber : boundingNumber ≤ dominatingNumber := by
  obtain ⟨D, hD, hcard⟩ := dominatingNumber_exists_witness
  exact (boundingNumber_le_of_witness (isUnboundedFamily_of_isDominatingFamily hD)).trans hcard.le

end Halbeisen
