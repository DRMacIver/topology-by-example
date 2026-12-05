/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch16

/-!
# Halbeisen 16.S.dihedral_s3_example: the groups of order six as structures in the language of groups

The item compares three groups of order six, regarded as structures in the language of groups. The
dihedral group of order six is isomorphic to the symmetric group `S₃`, whereas the cyclic group `C₆`
is not isomorphic to `S₃`. For the second claim the item names a formula, `x₁ ∘ x₂ = x₂ ∘ x₁`, which
separates the two groups: it holds for all pairs of elements of `C₆` and fails for some pair in `S₃`.
The Lean groups are Mathlib's `DihedralGroup 3`, `Equiv.Perm (Fin 3)` and `Multiplicative (ZMod 6)`.
Isomorphism is the glossary's equivalence of structures `≃[groupLanguage]`, and the formula is the
local construction `commFormula`, with the free variables `x₁`, `x₂` written as `0` and `1`. The book
does not fix the language of groups; the glossary records the standard choice as a judgement call.

No part of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open FirstOrder FirstOrder.Language

-- LOCAL DEF
/-- Halbeisen 16.S.dihedral_s3_example (the formula `φ(x₁, x₂)`). The formula of the language of groups
in the free variables `0` and `1` that says the two terms `x₀ · x₁` and `x₁ · x₀` are equal. Local to
this item. -/
def commFormula : groupLanguage.Formula (Fin 2) :=
  Term.equal
    (Term.func (GroupLanguageFunc.mul : groupLanguage.Functions 2) ![Term.var 0, Term.var 1])
    (Term.func (GroupLanguageFunc.mul : groupLanguage.Functions 2) ![Term.var 1, Term.var 0])

/-- Halbeisen 16.S.dihedral_s3_example. The dihedral group of order six is isomorphic to the symmetric
group `S₃`, as structures in the language of groups. -/
theorem dihedral_six_isomorphic_symmetric_three :
    Nonempty (DihedralGroup 3 ≃[groupLanguage] Equiv.Perm (Fin 3)) := by
  sorry

/-- Halbeisen 16.S.dihedral_s3_example. No isomorphism, in the language of groups, joins the group `C₆`
(the one of order six that is cyclic) with `S₃`. -/
theorem cyclic_six_not_isomorphic_symmetric_three :
    ¬ Nonempty (Multiplicative (ZMod 6) ≃[groupLanguage] Equiv.Perm (Fin 3)) := by
  sorry

/-- Halbeisen 16.S.dihedral_s3_example. The formula `commFormula` holds for every pair of elements of the
cyclic group of order six. -/
theorem commFormula_realize_cyclic_six :
    ∀ a b : Multiplicative (ZMod 6), commFormula.Realize ![a, b] := by
  sorry

/-- Halbeisen 16.S.dihedral_s3_example. The formula `commFormula` fails for some pair of elements of the
symmetric group `S₃`. -/
theorem commFormula_fails_symmetric_three :
    ∃ a b : Equiv.Perm (Fin 3), ¬ commFormula.Realize ![a, b] := by
  sorry

end Halbeisen
