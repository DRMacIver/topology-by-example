/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.UncountableDuplicate

/-!
# Size of a duplicate with uncountable fibres

There are precisely continuum many leaves for each original point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.UncountableDuplicate

/-- The cardinal bound of the continuum is preserved and reflected. -/
theorem leContinuum_iff {X : Type*} : #(Space X) ≤ 𝔠 ↔ #X ≤ 𝔠 := by
  constructor
  · have hi : Function.Injective (root : X → Space X) :=
      fun _ _ h ↦ congrArg proj h
    exact fun h ↦ (mk_le_of_injective hi).trans h
  intro h
  have hs : Function.Surjective (Sum.elim root leaf : X ⊕ Tag X → Space X) := by
    intro p
    rcases cases_point p with ⟨x, rfl⟩ | ⟨d, rfl⟩
    · exact ⟨Sum.inl x, rfl⟩
    exact ⟨Sum.inr d, rfl⟩
  refine (mk_le_of_surjective hs).trans ?_
  simp only [mk_sum, lift_id, mk_congr (label (X := X)), mk_prod, mk_real, lift_uzero,
    lift_continuum]
  exact (add_le_add h ((mul_le_mul' h le_rfl).trans (mul_eq_self aleph0_le_continuum).le)).trans
    (add_eq_self aleph0_le_continuum).le

end TopologyByExample.UncountableDuplicate
