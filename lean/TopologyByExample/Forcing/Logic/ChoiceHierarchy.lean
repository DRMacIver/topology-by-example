/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.CountableUnion
public import TopologyByExample.Forcing.Logic.ChoiceCosts

/-!
# The hierarchy of choice principles over bounded set theory

These implications use choice functions, inductive Infinity and
subsets of ω for reals. They do not substitute ordinal versions
of these principles in models without Foundation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

open ZFFormula

variable {T : ZFFormula → Prop} {p q r : ZFFormula}


open MembershipModel

namespace AxiomSystem

private theorem choice_rule (p q : ZFFormula) (hp : p.IsSentence)
    (h : ∀ (M : MembershipModel.{0}) [M.Has .extensionality] [M.Has .pairing] [M.Has .union]
      [M.Has .powerset] [M.Has .separation] {w : M.Domain}, M.Naturals w →
        M.Holds p → M.Holds q) : Provable zermeloWithoutFoundation.theory (p.imp q) := by
  apply prove_zermelo
  intro M _ _ _ _ _ w hw
  exact (M.holds_imp _ _ hp).mpr (h M hw)

theorem dependent_of_choice :
    Provable zermeloWithoutFoundation.theory (choiceFunctions.imp dependentChoice) := by
  apply choice_rule
  · rfl
  intro M _ _ _ _ _ w hw h
  exact M.profile_dependentChoice.mp (hw.dependent_of_choice (M.profile_choice.mpr h))

theorem countable_of_dependent :
    Provable zermeloWithoutFoundation.theory (dependentChoice.imp countableChoice) := by
  apply choice_rule
  · rfl
  intro M _ _ _ _ _ w hw h
  exact M.profile_countableChoice.mp (hw.countable_of_dependent (M.profile_dependentChoice.mpr h))

theorem reals_of_countable :
    Provable zermeloWithoutFoundation.theory (countableChoice.imp countableRealChoice) := by
  apply choice_rule
  · rfl
  intro M _ _ _ _ _ w hw h
  exact M.profile_realChoice.mp (hw.real_of_countable (M.profile_countableChoice.mpr h))

theorem unions_of_countable :
    Provable zermeloWithoutFoundation.theory (countableChoice.imp countableUnions) := by
  apply choice_rule
  · rfl
  intro M _ _ _ _ _ w hw h
  exact M.profile_countableUnions.mp (hw.unions_of_countable (M.profile_countableChoice.mpr h))

open MembershipModel.Topology

theorem countable_proves_tight :
    Provable (zermeloWithoutFoundation.add .countableChoice).theory CantorTight.formula :=
  add_proves (reals_of_countable.chain CantorTight.equivalence.backward) rfl

theorem dependent_proves_tight :
    Provable (zermeloWithoutFoundation.add .dependentChoice).theory CantorTight.formula :=
  add_proves (countable_of_dependent.chain
    (reals_of_countable.chain CantorTight.equivalence.backward)) rfl

/-- The named real-choice assumption can be dispensed with when countable choice is kept. -/
theorem realChoice_redundant (p : ZFFormula)
    (h : Provable ((zermeloWithoutFoundation.add .countableChoice).add .realChoice).theory p) :
    Provable (zermeloWithoutFoundation.add .countableChoice).theory p := by
  apply h.cut
  rintro φ (⟨a, (rfl | ha), hφ⟩ | hφ)
  · change φ = countableRealChoice at hφ
    subst φ
    exact add_proves reals_of_countable rfl
  · exact .ax (.inl ⟨a, ha, hφ⟩)
  · exact .ax (.inr hφ)

theorem zfc_implies_dc : zfc.Implies zfDC := by
  apply implies_of_models
  intro M h
  obtain ⟨hm, hc⟩ := M.models_zfc.mp h
  have law := hm.sound (zf_implies_zermelo.replay dependent_of_choice)
  exact (M.models_add zf .dependentChoice).mpr
    ⟨hm, M.profile_dependentChoice.mpr ((M.holds_imp _ _ (by rfl)).mp law hc)⟩

end AxiomSystem

end TopologyByExample.Forcing
