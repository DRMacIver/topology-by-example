/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch02

/-!
# Halbeisen 2.S.s7_model_of_gt: the permutations of seven items as a model of GT

Halbeisen 2.S.s7_model_of_gt. The group of permutations of a seven-element set, with the product
read as composition and the identity permutation as the neutral element, is a model of the group
theory GT. The formalisation states this for the three sentences of GT through the glossary notion
`Halbeisen.IsGTModel`, which reads the sentences of `Halbeisen.gtTheory` in a structure; the general
satisfaction relation of the book is not defined in the glossary, so it is not formalised here. The
product is `*` on `Equiv.Perm (Fin 7)`, which is composition (`Equiv.Perm.mul_def`); the other
order of composition gives the opposite structure, which is also a group and hence also a model.

The book also counts the permutations of seven bells, of which a peal of Stedman Triples runs through
all 5040; this counting claim is stated as `Halbeisen.perm_seven_card`. The remarks on bells, peals
and the physical reality of models are motivation and are not formalised.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 2.S.s7_model_of_gt. The permutations of seven items, with composition as the binary
operation and the identity permutation as the neutral element, satisfy the sentences of GT. -/
theorem perm_seven_isGTModel : IsGTModel (fun x y : Equiv.Perm (Fin 7) => x * y) 1 :=
  isGTModel_of_group (Equiv.Perm (Fin 7))

/-- Halbeisen 2.S.s7_model_of_gt (the count of the permutations of seven items). There are 5040
permutations of a seven-element set. -/
theorem perm_seven_card : Fintype.card (Equiv.Perm (Fin 7)) = 5040 := by
  rw [Fintype.card_perm, Fintype.card_fin]
  rfl

end Halbeisen
