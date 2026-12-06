/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.equivalence_classes_disjoint: equivalence classes are equal or disjoint

The item recalls that, for an equivalence relation `∼` on a set `S` and any two elements `x, y ∈ S`, the
class of `x` and the class of `y` are either equal or disjoint. The relation is a `Set (α × α)` with
`IsEquivalenceOn S R` as its hypothesis (the book's standing assumption that `∼` is an equivalence relation on
`S`), and the classes are the glossary's `equivClass S R`, which are the subsets of `S` of the elements related
to a given point. The statement is about arbitrary types `α : Type u`, since the item concerns no particular set.

Reading choice: the book's "either … or …" is stated here as an inclusive disjunction. The two alternatives
in fact exclude each other, because each class contains its own point, but that stronger exclusive form is not
the content of the item and is not stated.

The item is a restatement of the glossary fact `equivClass_eq_or_disjoint`, so its proof is an appeal to that
lemma. The book omits its own proof as obvious; the glossary lemma supplies the argument: if `x ∼ y` the two
classes coincide by transitivity and symmetry, and otherwise no element lies in both.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.equivalence_classes_disjoint. Let `R` be an equivalence relation on `S`, and let `x, y ∈ S`.
Then the class of `x` equals the class of `y`, or the two classes are disjoint. -/
theorem equivalence_classes_eq_or_disjoint {α : Type u} {S : Set α} {R : Set (α × α)}
    (hR : IsEquivalenceOn S R) {x y : α} (hx : x ∈ S) (hy : y ∈ S) :
    equivClass S R x = equivClass S R y ∨ Disjoint (equivClass S R x) (equivClass S R y) :=
  equivClass_eq_or_disjoint hR hx hy

end Halbeisen
