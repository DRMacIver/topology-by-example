/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch14

/-!
# Halbeisen 14.3: the poset of finite partial functions satisfies the chain condition

The item says that whenever the codomain `J` is countable, the poset `Fn(I, J)` of finite partial
functions from an arbitrary set `I` to `J`, ordered by the forcing order, satisfies the countable
chain condition. The Lean statement takes `Fn(I, J)` to be `FnPoset I J` and the chain condition to be
the glossary notion `CCC`, in which every forcing antichain is countable. The codomain is given the
instance `[Countable J]`, which admits finite as well as countably infinite sets, as the book's
convention does. The index set `I` is arbitrary.

The book's proof uses the Δ-system lemma (Halbeisen 14.2), which belongs to the proof stage and is not
needed for the statement.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u v

/-- Halbeisen 14.3. If `I` is an arbitrary set and `J` is countable, then the poset of finite partial
functions from `I` to `J` satisfies the countable chain condition. -/
theorem fnPoset_ccc {I : Type u} {J : Type v} [Countable J] : CCC (FnPoset I J) := by
  sorry

end Halbeisen
