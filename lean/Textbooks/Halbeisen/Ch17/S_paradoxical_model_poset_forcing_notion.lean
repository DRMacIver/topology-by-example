/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch17

/-!
# Halbeisen 17.S.paradoxical_model_poset_forcing_notion: the poset of the paradoxical model is a forcing notion

The item asserts that the poset of the paradoxical model, the finite partial functions on `ω × ω` whose
value at `⟨n, m⟩` lies below `ω_n`, ordered by inclusion, is a forcing notion. The Lean poset is
`Halbeisen.ParadoxicalPoset`, whose order is the inclusion of graphs of finite partial functions, and
the claim is stated as `Halbeisen.IsForcingNotion Halbeisen.ParadoxicalPoset`. The codomain of the book's
poset is `ω_ω`, which the Lean type replaces by the row bound; the claim uses no value of a condition, so
nothing of the codomain needs restoring.

No claim of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 17.S.paradoxical_model_poset_forcing_notion. The poset of the paradoxical model, ordered by
inclusion, is a forcing notion. -/
theorem paradoxicalPoset_isForcingNotion : IsForcingNotion ParadoxicalPoset := by
  sorry

end Halbeisen
