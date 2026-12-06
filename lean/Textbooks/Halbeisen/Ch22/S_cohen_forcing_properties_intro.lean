/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch22

/-!
# Halbeisen 22.S.cohen_forcing_properties_intro: Cohen forcing is countable and satisfies the ccc

The item opens the section on the properties of Cohen forcing with a short argument: the poset is countable,
so it satisfies the countable chain condition. The Lean statements record the two in-scope claims about the
named poset `CohenSeqForcing` (the glossary's Cohen forcing of Chapter 22): countability as the `Countable`
class, and the countable chain condition as the glossary predicate `CCC`. The item's inference from the
first claim to the second is carried by the proof of the second statement.

Not formalized, as deferred meta claims (their notions are defined through generic extensions, which this
formalization does not model): that Cohen forcing is proper, which follows from the ccc; that Cohen forcing
lacks the Laver property, which follows from the fact that forcing notions with the Laver property add no
Cohen reals; and that Cohen forcing adds unbounded and splitting reals but no dominating reals.

No hypothesis is added to the statements. The notions used are glossary definitions with no dropped
conditions.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 22.S.cohen_forcing_properties_intro. Cohen forcing, the poset of finite sequences of natural
numbers, is countable. -/
theorem cohen_forcing_countable : Countable CohenSeqForcing :=
  inferInstance

/-- Halbeisen 22.S.cohen_forcing_properties_intro. Cohen forcing satisfies the countable chain condition: every
antichain of the poset is countable. -/
theorem cohen_forcing_ccc : CCC CohenSeqForcing := by
  -- Countability of the poset makes every antichain, being a set of conditions, countable.
  intro A _
  exact Set.to_countable A

end Halbeisen
