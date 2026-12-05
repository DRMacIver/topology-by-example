/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.foundation_implies_regularity: every pure set is Mirimanoff regular

This item notes that the consequence of foundation, namely that no infinite membership-descending sequence
exists, says that every set is regular in Mirimanoff's sense, which is the content of the Axiom of Regularity.
The formalization states that conclusion for every pure set `x : ZFSet.{u}`, using the glossary predicate
`ZFSet.MirimanoffRegular`. Foundation is not a hypothesis: in the glossary it is a proposition that holds in
`ZFSet` (`ZFAx.foundation_holds`), so the implication is stated by its conclusion, as the glossary does for
`ZFAx.Regularity`. The proof takes a descending membership sequence from a pure set and derives a contradiction from
the well-foundedness of membership on `ZFSet`, which is the content of Foundation. The converse (the Axiom of Regularity implies the Axiom of
Foundation, which the book says needs a non-trivial form of choice) is an unprovability claim and is not
formalized (deferred meta class). No other claim of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.foundation_implies_regularity. Every pure set `x` is Mirimanoff regular: no infinite
sequence of sets starts at `x` and descends by membership. -/
theorem every_set_mirimanoff_regular : ∀ x : ZFSet.{u}, ZFSet.MirimanoffRegular x := by
  intro x
  unfold ZFSet.MirimanoffRegular
  rintro ⟨f, -, hf⟩
  obtain ⟨n, hn⟩ := WellFounded.not_rel_apply_succ (r := fun a b : ZFSet.{u} => a ∈ b) f
  exact hn (hf n)

end Halbeisen
