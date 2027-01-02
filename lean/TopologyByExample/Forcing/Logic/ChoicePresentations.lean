/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.OrdinalEnumeration
public import TopologyByExample.Forcing.Logic.ExpandedZF
public import TopologyByExample.Forcing.Logic.ChoiceHierarchy

/-!
# The two presentations of Choice and the older ZFC axiom

A surjection from a strictly well-ordered ordinal is enough for Choice
without Foundation. Replacing strict ordinals by hereditary transitive
sets requires a separate argument. In ZF the two presentations agree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


derive_law OrdinalChoice.choice
derive_law OrdinalChoice.legacy
derive_law ordinalChoice_of_legacy
derive_law ordinalChoice_of_choice

section

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

theorem choice_of_legacy [M.Has .foundation] (h : M.Holds zfcChoice) :
    M.Holds choiceFunctions := (ordinalChoice_of_legacy h).choice

theorem legacy_of_choice [M.Has .replacement] (h : M.Holds choiceFunctions) :
    M.Holds zfcChoice := (ordinalChoice_of_choice h).legacy

theorem ordinalChoice_iff [M.Has .replacement] : M.OrdinalChoice ↔ M.Holds choiceFunctions :=
  ⟨OrdinalChoice.choice, ordinalChoice_of_choice⟩

theorem legacy_iff [M.Has .replacement] [M.Has .foundation] :
    M.Holds zfcChoice ↔ M.Holds choiceFunctions :=
  ⟨choice_of_legacy, legacy_of_choice⟩

derive_law choice_of_legacy
derive_law legacy_of_choice
derive_law ordinalChoice_iff
derive_law legacy_iff

end

open AxiomSystem

theorem OrdinalChoice.equivalence :
    Provable zfWithoutFoundation.theory (OrdinalChoice.formula.iff choiceFunctions) :=
  ordinalChoice_iff.proof.over zfWithoutFoundation

theorem choice_equivalence : Provable zf.theory (zfcChoice.iff choiceFunctions) :=
  legacy_iff.proof.over_zf

theorem Models.choice_iff (h : M.Models zf.theory) : M.Holds zfcChoice ↔ M.Holds choiceFunctions :=
  ⟨fun k => (M.holds_imp _ _ (by rfl)).mp (h.sound choice_equivalence.forward) k,
    fun k => (M.holds_imp _ _ (by rfl)).mp (h.sound choice_equivalence.backward) k⟩

theorem models_zfc_choice :
    M.Models zfc.theory ↔ M.Models zf.theory ∧ M.Holds choiceFunctions :=
  M.models_zfc.trans (and_congr_right fun h => h.choice_iff)

theorem models_zfNotChoice_functions :
    M.Models zfNotChoice.theory ↔ M.Models zf.theory ∧ ¬ M.Holds choiceFunctions :=
  M.models_zfNotChoice.trans (and_congr_right fun h => not_congr h.choice_iff)

end TopologyByExample.Forcing.MembershipModel

namespace TopologyByExample.Forcing.AxiomSystem

open MembershipModel

theorem zfc_equivalence : zfc.Implies (zf.add .choice) ∧ (zf.add .choice).Implies zfc := by
  have e (M : MembershipModel.{0}) : M.Models zfc.theory ↔ M.Models (zf.add .choice).theory :=
    M.models_zfc_choice.trans ((and_congr_right fun _ => M.profile_choice.symm).trans
      (M.models_add zf .choice).symm)
  exact ⟨implies_of_models fun M => (e M).mp, implies_of_models fun M => (e M).mpr⟩

theorem zfc_implies_dc : zfc.Implies zfDC := by
  apply implies_of_models
  intro M h
  obtain ⟨hm, hc⟩ := M.models_zfc_choice.mp h
  have law := hm.sound (zf_implies_zermelo.replay dependent_of_choice)
  exact (M.models_add zf .dependentChoice).mpr
    ⟨hm, M.profile_dependentChoice.mpr ((M.holds_imp _ _ (by rfl)).mp law hc)⟩

end TopologyByExample.Forcing.AxiomSystem
