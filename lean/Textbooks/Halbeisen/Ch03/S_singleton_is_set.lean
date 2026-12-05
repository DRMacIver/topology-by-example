/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.singleton_is_set: singletons of pure sets are sets

The item observes that, for any set `x`, the singleton `{x}` is again a set, obtained from the Axiom of Pairing
applied to `x` and `x`; the proof notes that the resulting two-element set `{x, x}` equals `{x}` by extensionality.
Here sets are the members of `ZFSet.{u}`, so the content is the existence of a set whose members are exactly `x`.
The Lean statement is the conclusion itself, without the Axiom of Pairing as a hypothesis (the Pairing principle
is a theorem about `ZFSet.{u}` in the glossary). The item is a single claim, with no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

universe u

namespace Halbeisen

/-- Halbeisen 3.S.singleton_is_set. For every pure set `x` there is a set whose only member is `x`. -/
theorem singleton_is_set (x : ZFSet.{u}) :
    ∃ s : ZFSet.{u}, ∀ y : ZFSet.{u}, y ∈ s ↔ y = x := by
  refine ⟨({x, x} : ZFSet.{u}), fun y => ?_⟩
  rw [ZFSet.mem_pair, or_self]

end Halbeisen
