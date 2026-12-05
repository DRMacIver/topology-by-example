/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10

/-!
# Halbeisen 10.S.ellentuck_singletons_meagre: singletons and countable sets in the Ellentuck topology

The item states that, for the Ellentuck topology on `[ω]^ω`, every singleton is nowhere dense, every
countable set is meagre, and the meagre sets are closed under subsets and countable unions, so that they
form an ideal. The space is the glossary's type synonym `EllentuckSpace`, whose points are the infinite
subsets of `ω`; a subset of `[ω]^ω` is a `Set EllentuckSpace`. Each claim is a separate theorem about that
space, using the glossary's `IsNowhereDenseSet` and `IsMeagreSet`.

The word "ideal" has no glossary entry. The theorems below state the clauses that the sentence describes:
the empty set and the singletons are meagre, meagre sets are closed under subsets, and under finite and
countable unions. The sentence does not say that the ideal is proper (that `[ω]^ω` is not meagre), so that
clause is not stated. No degenerate-case hypothesis is added. Nothing in the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 10.S.ellentuck_singletons_meagre. Every singleton of the Ellentuck space `[ω]^ω` is
nowhere dense. -/
theorem ellentuck_singleton_nowhereDense (x : EllentuckSpace) :
    IsNowhereDenseSet ({x} : Set EllentuckSpace) := by
  sorry

/-- Halbeisen 10.S.ellentuck_singletons_meagre. Every singleton of the Ellentuck space is meagre, since a
nowhere dense set is meagre. This is the singleton clause of the ideal described in the item. -/
theorem ellentuck_singleton_isMeagreSet (x : EllentuckSpace) :
    IsMeagreSet ({x} : Set EllentuckSpace) := by
  sorry

/-- Halbeisen 10.S.ellentuck_singletons_meagre. Every countable subset of the Ellentuck space is meagre. -/
theorem ellentuck_countable_isMeagreSet (A : Set EllentuckSpace) (hA : A.Countable) :
    IsMeagreSet A := by
  sorry

/-- Halbeisen 10.S.ellentuck_singletons_meagre. A subset of a meagre subset of the Ellentuck space is
meagre. -/
theorem ellentuck_isMeagreSet_of_subset {A B : Set EllentuckSpace} (hBA : B ⊆ A)
    (hA : IsMeagreSet A) : IsMeagreSet B := by
  sorry

/-- Halbeisen 10.S.ellentuck_singletons_meagre. A countable union of meagre subsets of the Ellentuck space
is meagre. -/
theorem ellentuck_isMeagreSet_sUnion_of_countable {𝓜 : Set (Set EllentuckSpace)} (h𝓜 : 𝓜.Countable)
    (hmeagre : ∀ M ∈ 𝓜, IsMeagreSet M) : IsMeagreSet (⋃₀ 𝓜) := by
  sorry

/-- Halbeisen 10.S.ellentuck_singletons_meagre. The empty subset of the Ellentuck space is meagre. This is
the empty-set clause of the ideal described in the item. -/
theorem ellentuck_isMeagreSet_empty : IsMeagreSet (∅ : Set EllentuckSpace) := by
  sorry

/-- Halbeisen 10.S.ellentuck_singletons_meagre. The union of two meagre subsets of the Ellentuck space is
meagre, so the meagre sets are closed under finite unions. -/
theorem ellentuck_isMeagreSet_union {A B : Set EllentuckSpace} (hA : IsMeagreSet A)
    (hB : IsMeagreSet B) : IsMeagreSet (A ∪ B) := by
  sorry

end Halbeisen
