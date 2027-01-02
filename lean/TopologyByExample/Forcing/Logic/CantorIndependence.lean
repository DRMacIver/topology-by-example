/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.CantorProfiles

/-!
# Independence and a choice requirement for Cantor space

These are independence statements for the project's deductive
calculus. The positive and negative models have both been built
in Lean. No ambient transitive model is a hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula


open MembershipModel.Topology

namespace AxiomSystem

theorem independent_realChoice : zf.Independent countableRealChoice := by
  obtain ⟨P, _, hp, h⟩ := CantorProfile.zf_model true
  obtain ⟨N, _, hn, k⟩ := CantorProfile.zf_model false
  exact independent_of_models hp (h.reals.mpr rfl) hn (fun e => Bool.noConfusion (k.reals.mp e))

theorem independent_sequential : zf.Independent CantorSequential.formula := by
  obtain ⟨P, _, hp, h⟩ := CantorProfile.zf_model true
  obtain ⟨N, _, hn, k⟩ := CantorProfile.zf_model false
  exact independent_of_models hp ((CantorSequential.holds _).mpr (h.sequential.mpr rfl)) hn
    (fun e => Bool.noConfusion (k.sequential.mp ((CantorSequential.holds _).mp e)))

theorem independent_cantor :
    zf.Independent CantorTight.formula ∧ zf.Independent CantorFrechet.formula :=
  zf_implies_zermelo.cantor_independent independent_realChoice

theorem independent_cantor_regularity (b : Bool) :
    (regularity b).Independent CantorSequential.formula ∧
    (regularity b).Independent CantorTight.formula ∧
    (regularity b).Independent CantorFrechet.formula :=
  ⟨SwitchInvariant.cantorSequential.independent b independent_sequential,
    SwitchInvariant.cantorTight.independent b independent_cantor.1,
    SwitchInvariant.cantorFrechet.independent b independent_cantor.2⟩

theorem cantor_requires_realChoice :
    zfRealChoice.Needs CantorSequential.formula .realChoice ∧
    zfRealChoice.Needs CantorTight.formula .realChoice ∧
    zfRealChoice.Needs CantorFrechet.formula .realChoice := by
  obtain ⟨M, _, h, _, hs, _, _, hc⟩ := BinaryCohen.witness
  exact ⟨needs_of_countermodel
    (add_proves (zf_implies_zermelo.replay CantorSequential.of_choice) rfl) h hs,
    zf_implies_zermelo.cantor_needs h hc⟩

end AxiomSystem

end TopologyByExample.Forcing
