/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch28

/-!
# Halbeisen 28.S.bracket_ge: members of a bracket family are stronger conditions

Item 28.S.bracket_ge is a remark: for a condition `T` of Shelah's product tree forcing and a finite set
`s`, every subtree `T_η` in the bracket family `[T | s]` is a condition at least as strong as `T`. The
order of `ShelahTreeForcing V` puts stronger conditions higher, so `T ≤ T_η` means `T_η ⊆ T`. The remark
implicitly asserts that `T_η` is a condition (its comparison with `T` is made in the forcing), so the Lean
statement concludes that `T_η` is a condition together with the comparison. The standing hypothesis that
`V` is a P-family, under which the book works throughout this section, is included. The statement is
formalized in full; its proof is not part of this stage.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 28.S.bracket_ge. For a P-family `V`, a condition `T` and a finite set `s` of naturals, each
member `S` of the bracket family `[T | s]` is a condition, and it is at least as strong as `T`. -/
theorem bracket_ge (V : Set (Set ℕ)) (hV : IsPFamily V) (T : ShelahTreeForcing V) (s : Finset ℕ)
    (S : Set ProductTreeNode) (hS : S ∈ bracketFamily T.1 s) :
    ∃ hSc : S ∈ shelahConditions V, (⟨S, hSc⟩ : ShelahTreeForcing V) ≥ T := by
  sorry

end Halbeisen
