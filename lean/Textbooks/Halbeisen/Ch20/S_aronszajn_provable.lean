/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch20

/-!
# Halbeisen 20.S.aronszajn_provable: the existence of Aronszajn trees is a ZFC theorem

The remark asserts a ZFC-provable existence result for Aronszajn trees. The in-scope claim is the
existence theorem itself: some tree of height `ω₁` with countable branches and countable levels
exists, that is, a type with a relation satisfying the glossary's `OrderTree.IsAronszajnTree`. The
statement is taken in `Type`, since the glossary's ordinal `ω₁` is `Ordinal.{0}`. Provability in
ZFC is a metamathematical notion, and the Lean theorem is its formal counterpart: a proof of
this theorem is a proof from the foundations used by the formalization.

The remark also contrasts this with the status of Suslin trees, and mentions consistency results
about them. Both are claims about provability and consistency, so they are deferred parts of the
item and are not formalized here. Suslin trees are not stated in this file either.

No hypothesis is added, and the statement is not weakened. The book's construction of the tree
through the sequence of Lemma 20.5 is part of the proof, and is not needed for the statement.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 20.S.aronszajn_provable. There exists an Aronszajn tree: a tree of height `ω₁` in
which every branch and every level is countable. -/
theorem exists_aronszajnTree :
    ∃ (T : Type) (lt : T → T → Prop), OrderTree.IsAronszajnTree lt := by
  sorry

end Halbeisen
