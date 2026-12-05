/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.replacement_reformulation: images of sets under class functions lie in sets

The item reformulates the Axiom Schema of Replacement: for every class function `F` and every set `A`, the
collection of values `F x` with `x ∈ A` is contained in some set. Classes are read as in the chapter glossary: a
class function is a total map `F : ZFSet.{u} → ZFSet.{u}`, and the schema is read for every Lean predicate. The
collection `F[A]` is written out as the predicate `∃ x ∈ A, F x = y`, so that no set has to be formed in advance.

The sentence that follows in the book, that the Axiom Schema of Separation yields slightly more, is the content of
Fact 3.6 (the collection `F[A]` is itself a set), and is stated there, not here. The claim that this reformulation
is equivalent to the Axiom Schema of Replacement over the other axioms is a meta claim about provability and is
not formalized (deferred, class DEFERRED_META).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.replacement_reformulation. For every class function `F` and every pure set `A`, the values of
`F` on the members of `A` are all contained in some pure set. -/
theorem image_contained_in_set (F : ZFSet.{u} → ZFSet.{u}) (A : ZFSet.{u}) :
    ∃ B : ZFSet.{u}, ∀ y : ZFSet.{u}, (∃ x ∈ A, F x = y) → y ∈ B := by
  refine ⟨ZFSet.range (fun a : A => F a.1), fun y hy => ?_⟩
  obtain ⟨x, hxA, hFx⟩ := hy
  exact ZFSet.mem_range.2 ⟨⟨x, hxA⟩, hFx⟩

end Halbeisen
