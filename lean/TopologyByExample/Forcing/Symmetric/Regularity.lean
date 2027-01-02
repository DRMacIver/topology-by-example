/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ChangeFoundation
public import TopologyByExample.Forcing.Symmetric.Closed

/-!
# Choice and Foundation vary independently, even with dependent choice

Use a closed symmetric extension for the negative sign of Choice, and
change the membership relation for the negative sign of Foundation.
The base model for forcing is always a transitive model of ZFC. The
output structures can be ill-founded. All sign choices are realized
with full Separation, functional Replacement and Collection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel


private theorem dc_model (c : Bool) :
    ∃ M : Set ZFSet.{u}, ∃ _ : TransitiveZF M, DependentChoiceIn M ∧ (ChoiceIn M ↔ c = true) := by
  obtain ⟨M⟩ := exists_ctm.{u}
  cases c
  · obtain ⟨N, _, hc, _⟩ := Symmetric.Closed.exists_model M
    exact ⟨N.carrier, inferInstance, N.holds, iff_of_false hc (by decide)⟩
  · exact ⟨M.carrier, inferInstance, TransitiveModel.dependentChoice,
      iff_of_true TransitiveModel.choice rfl⟩

/-- All four combinations are possible in the presence of DC. -/
theorem models_dc_choice_foundation (c r : Bool) :
    ∃ N : MembershipModel.{u + 1}, N.Models (AxiomSystem.regularity r).theory ∧
      N.Holds dependentChoice ∧ (N.Holds choiceFunctions ↔ c = true) := by
  obtain ⟨M, h, hd, hc⟩ := dc_model.{u} c
  obtain ⟨N, hn, hs⟩ := TransitiveZF.with_regularity M r
  exact ⟨N, hn, hs.dc.mpr hd, hs.choice.trans hc⟩

/-- Foundation is independent with DC and either sign of Choice. -/
theorem independent_foundation_with_dc (c : Bool) :
    (AxiomSystem.dcAndChoice c).Independent zfcFoundation := by
  obtain ⟨M, h, hd, hc⟩ := dc_model.{0} c
  exact independent_foundation_of_dc_choice c hd hc

/-- Choice is independent with DC and either sign of Foundation.
Use the choice-function sentence in both cases. -/
theorem independent_choice_with_regularity (r : Bool) :
    ((AxiomSystem.regularity r).add .dependentChoice).Independent choiceFunctions := by
  obtain ⟨M, hm, hd, hc⟩ := models_dc_choice_foundation.{0} true r
  obtain ⟨N, hn, hd', hc'⟩ := models_dc_choice_foundation.{0} false r
  exact AxiomSystem.independent_of_models
    ((M.models_add _ _).mpr ⟨hm, M.profile_dependentChoice.mpr hd⟩) (hc.mpr rfl)
    ((N.models_add _ _).mpr ⟨hn, N.profile_dependentChoice.mpr hd'⟩)
    (fun h ↦ Bool.noConfusion (hc'.mp h))

end TopologyByExample.Forcing
