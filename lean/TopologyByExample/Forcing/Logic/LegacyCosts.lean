/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.LegacyCountermodel

/-!
# How changing the choice sentence changes proof dependencies

When ZF is extended by the original ordinal-surjection Choice sentence,
Foundation and that sentence are each indispensable for a proof
of sequentiality of Cantor space. The same property follows with
neither assumption when choice functions are included directly.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula


open MembershipModel MembershipModel.Topology

namespace AxiomSystem

/-- The current presentation retains Choice after dropping Foundation. -/
theorem zfc_drop_choice :
    Provable (zfc.drop .foundation).theory choiceFunctions :=
  .ax (.inl ⟨.choice, ⟨by decide, .inl rfl⟩, rfl⟩)

theorem legacyZFC_choice : Provable legacyZFC.theory choiceFunctions :=
  add_proves choice_equivalence.forward rfl

theorem legacyZFC_choice_needs :
    legacyZFC.Needs choiceFunctions .foundation ∧
      legacyZFC.Needs choiceFunctions .legacyOrdinalChoice := by
  apply (SwitchInvariant.choice .choice).needsLegacy legacyZFC_choice
  obtain ⟨M, _, hm, h⟩ := CantorProfile.zf_model false
  exact fun d => Bool.noConfusion (h.choice.mp (hm.sound d))

theorem reals_of_choice :
    Provable zermeloWithoutFoundation.theory (choiceFunctions.imp countableRealChoice) :=
  dependent_of_choice.chain (countable_of_dependent.chain reals_of_countable)

theorem sequential_of_choice : Provable (zermeloWithoutFoundation.add .choice).theory
    CantorSequential.formula :=
  add_proves (reals_of_choice.chain CantorSequential.of_choice) rfl

theorem zfc_drop_implies_choice :
    (zfc.drop .foundation).Implies (zermeloWithoutFoundation.add .choice) := by
  apply implies_of_models
  intro M hm
  refine (M.models_add _ _).mpr ⟨?_, M.profile_choice.mpr (hm.sound zfc_drop_choice)⟩
  apply zermelo_fragment.extends_system.implies.models
  apply models_drop_foundation.mp
  apply hm.restrict
  rintro φ (⟨a, ⟨hf, ha⟩, e⟩ | e)
  · exact .inl ⟨a, ⟨hf, .inr ha⟩, e⟩
  exact e.elim

theorem zfc_drop_sequential :
    Provable (zfc.drop .foundation).theory CantorSequential.formula :=
  zfc_drop_implies_choice.replay sequential_of_choice

theorem legacyZFC_cantor_costs {p : ZFFormula} (h : SwitchInvariant.{0} p)
    (hyes : Provable zermeloWithoutFoundation.theory (countableRealChoice.imp p))
    (hno : ¬ Provable zf.theory p) :
    legacyZFC.Needs p .foundation ∧ legacyZFC.Needs p .legacyOrdinalChoice :=
  h.needsLegacy (zfc_equivalence.1.replay
    (add_proves (zf_implies_zermelo.replay (reals_of_choice.chain hyes)) rfl)) hno

theorem legacyZFC_sequential_needs :
    legacyZFC.Needs CantorSequential.formula .foundation ∧
      legacyZFC.Needs CantorSequential.formula .legacyOrdinalChoice :=
  legacyZFC_cantor_costs .cantorSequential CantorSequential.of_choice independent_sequential.1

theorem legacyZFC_tight_needs :
    legacyZFC.Needs CantorTight.formula .foundation ∧
      legacyZFC.Needs CantorTight.formula .legacyOrdinalChoice :=
  legacyZFC_cantor_costs .cantorTight CantorTight.equivalence.backward independent_cantor.1.1

theorem legacyZFC_frechet_needs :
    legacyZFC.Needs CantorFrechet.formula .foundation ∧
      legacyZFC.Needs CantorFrechet.formula .legacyOrdinalChoice :=
  legacyZFC_cantor_costs .cantorFrechet CantorFrechet.equivalence.backward independent_cantor.2.1

end AxiomSystem

end TopologyByExample.Forcing
