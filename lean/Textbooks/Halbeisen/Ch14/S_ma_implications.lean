/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch14

/-!
# Halbeisen 14.S.ma_implications: the chain MA, MA(σ-centred), MA(countable)

The item records two elementary facts about partial orders and then reads off a chain of implications between
Martin's Axiom and its variants for σ-centred and for countable posets. The Lean statements are four theorems. The
first two are facts about an arbitrary poset in an arbitrary universe: a countable poset is σ-centred, and a
σ-centred poset satisfies the countable chain condition (the glossary predicate `CCC`). The last two are the two
implications of the chain, stated with the glossary variant `MAProp` applied to the properties `IsSigmaCentred` and
`Countable`; the first takes the glossary predicate `MA` as its hypothesis-free antecedent. The composite implication
MA to MA(countable) is the composition of the two and is not stated separately. No hypothesis is added, and the
proofs are not given here. Nothing in the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

universe u

namespace Halbeisen

/-- Halbeisen 14.S.ma_implications. Every countable poset is σ-centred: it is the union of the countably many
singletons of its members, and each singleton is centred. -/
theorem countable_isSigmaCentred (P : Type u) [Preorder P] [Countable P] :
    IsSigmaCentred P := by
  sorry

/-- Halbeisen 14.S.ma_implications. Every σ-centred poset satisfies the countable chain condition: distinct
members of a forcing antichain cannot lie in a common centred set, so each centred set contributes at most one
member. -/
theorem isSigmaCentred_ccc (P : Type u) [Preorder P] (hP : IsSigmaCentred P) : CCC P := by
  sorry

/-- Halbeisen 14.S.ma_implications. Martin's Axiom implies MA(σ-centred), since every σ-centred poset satisfies
the countable chain condition. -/
theorem ma_implies_maProp_sigma_centred :
    MA → MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P) := by
  sorry

/-- Halbeisen 14.S.ma_implications. MA(σ-centred) implies MA(countable), since every countable poset is
σ-centred. -/
theorem maProp_sigma_centred_implies_maProp_countable :
    MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P) →
      MAProp (fun (P : Type) [Preorder P] => Countable P) := by
  sorry

end Halbeisen
