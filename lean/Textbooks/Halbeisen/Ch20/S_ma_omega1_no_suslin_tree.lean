/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch20

/-!
# Halbeisen 20.S.ma_omega1_no_suslin_tree: Martin's Axiom for ℵ₁ excludes Suslin trees

This unnumbered remark of Chapter 20 says that Martin's Axiom for ℵ₁ implies that there is no Suslin
tree. It is stated for trees in the universe `u`, through the glossary's `OrderTree.IsSuslinTree`
(including the root requirement of the chapter) and the glossary's `MAκ` at the cardinal `ℵ₁`,
which is taken as an explicit hypothesis. The remark is a claim the book makes in passing, with
its own proof route through Lemma 20.2 and Proposition 20.3 (items 20.2 and 20.3), and this file
does not restate those items. Nothing in the item is deferred, and no hypothesis is added beyond
the glossary's form of Martin's Axiom.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open scoped Cardinal

universe u

/-- Halbeisen 20.S.ma_omega1_no_suslin_tree. Under Martin's Axiom for ℵ₁ there is no Suslin tree:
no tree on a type in universe `u` satisfies `OrderTree.IsSuslinTree`. -/
theorem no_suslinTree_of_maKappa_aleph_one (h : MAκ (Cardinal.aleph 1)) :
    ¬ ∃ (T : Type u) (lt : T → T → Prop), OrderTree.IsSuslinTree lt := by
  sorry

end Halbeisen
