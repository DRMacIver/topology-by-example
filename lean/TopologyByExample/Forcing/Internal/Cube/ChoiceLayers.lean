/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.CohenProfile
public import TopologyByExample.Forcing.Symmetric.SupportChain
public import TopologyByExample.Forcing.Symmetric.Cohen.Unions
public import TopologyByExample.Forcing.Symmetric.Regularity

/-!
# Separating choice principles with or without Foundation

Use the basic Cohen model, finite supports on the closed forcing and
larger supports on that same forcing. Each row gives one model of the
specified theory. This also works after requiring the failure of full
Choice and explicitly fixing the truth value of Foundation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel InternalCube

namespace AxiomSystem

/-- The three profiles witnessed by our symmetric extensions.
All three models fail full Choice. -/
structure ChoiceLayers (T : AxiomSystem) : Prop where
  bottom : ∃ N : MembershipModel.{u}, N.Models T.theory ∧ ¬ N.Holds choiceFunctions ∧
    ¬ N.Holds dependentChoice ∧ ¬ N.Holds countableChoice ∧ ¬ N.Holds countableRealChoice
  middle : ∃ N : MembershipModel.{u}, N.Models T.theory ∧ ¬ N.Holds choiceFunctions ∧
    ¬ N.Holds dependentChoice ∧ ¬ N.Holds countableChoice ∧ N.Holds countableRealChoice
  upper : ∃ N : MembershipModel.{u}, N.Models T.theory ∧ ¬ N.Holds choiceFunctions ∧
    N.Holds dependentChoice ∧ N.Holds countableChoice ∧ N.Holds countableRealChoice

theorem choiceLayers_of_models (T : AxiomSystem)
    (h : ∀ (M : Set ZFSet.{u}) [TransitiveZF M], ¬ ChoiceIn M →
      ∃ N : MembershipModel.{u + 1}, N.Models T.theory ∧ N.SameChoice M) :
    ChoiceLayers.{u + 1} (T.add .countableUnions) := by
  obtain ⟨M⟩ := exists_ctm.{u}
  let κ := InfiniteCardinalIn.omega M.carrier
  obtain ⟨G, hg, _⟩ := exists_generic_of_countable M.countable (Symmetric.High.forcing κ)
    (Symmetric.High.forcing κ).one_mem_P
  constructor
  · obtain ⟨H, hh, _⟩ := exists_generic_of_countable M.countable (Symmetric.Cohen.forcing M.carrier)
      (Symmetric.Cohen.forcing M.carrier).one_mem_P
    let W := Symmetric.Cohen.model M hh
    obtain ⟨N, hn, hp⟩ := h W.carrier W.holds
    have hu := N.profile_countableUnions.mpr (hp.unions.mpr (Symmetric.Cohen.unions M hh))
    exact ⟨N, (N.models_add _ _).mpr ⟨hn, hu⟩, mt hp.choice.mp W.holds,
      mt hp.dc.mp (Symmetric.Cohen.not_dependentChoice M hh),
      mt hp.cc.mp (Symmetric.Cohen.not_countableChoice M hh),
      mt hp.reals.mp (Symmetric.Cohen.not_realChoice M hh)⟩
  · let W := Symmetric.High.FiniteSupport.model κ hg
    have hc := Symmetric.High.FiniteSupport.not_choice κ hg
    obtain ⟨N, hn, hp⟩ := h W.carrier hc
    have hu := N.profile_countableUnions.mpr
      (hp.unions.mpr (Symmetric.High.FiniteSupport.unions κ hg))
    exact ⟨N, (N.models_add _ _).mpr ⟨hn, hu⟩, mt hp.choice.mp hc,
      mt hp.dc.mp (Symmetric.High.FiniteSupport.not_dependentChoice κ hg),
      mt hp.cc.mp (Symmetric.High.FiniteSupport.not_countableChoice κ hg), hp.reals.mpr W.holds⟩
  · let W := Symmetric.High.model κ hg
    have hc := Symmetric.High.no_choice κ hg
    obtain ⟨N, hn, hp⟩ := h W.carrier hc
    have hu := N.profile_countableUnions.mpr (hp.unions.mpr W.holds.countableChoice.unions)
    exact ⟨N, (N.models_add _ _).mpr ⟨hn, hu⟩, mt hp.choice.mp hc, hp.dc.mpr W.holds,
      hp.cc.mpr W.holds.countableChoice,
      hp.reals.mpr W.holds.countableChoice.reals⟩

theorem layers_zfNotChoice : ChoiceLayers.{u + 1} (zfNotChoice.add .countableUnions) := by
  apply choiceLayers_of_models
  intro M _ hc
  refine ⟨_, (TransitiveZF.models_zfNotChoice_iff M).mpr hc, ?_⟩
  exact ⟨(ChoiceFunctionsIn.statement.holds_ofClass M).trans choiceFunctions_iff_choice,
    DependentChoiceIn.statement.holds_ofClass M, CountableChoiceIn.statement.holds_ofClass M,
    CountableUnionsIn.statement.holds_ofClass M, RealChoiceIn.statement.holds_ofClass M⟩

/-- Retain Collection and rule out choice functions, with either answer about Foundation. -/
@[expose] def regularityNotChoice (r : Bool) : AxiomSystem :=
  (regularity r).assuming (.not choiceFunctions) rfl

theorem layers_regularityNotChoice (r : Bool) :
    ChoiceLayers.{u + 1} ((regularityNotChoice r).add .countableUnions) := by
  apply choiceLayers_of_models
  intro M _ hc
  obtain ⟨N, hn, hp⟩ := TransitiveZF.with_regularity M r
  exact ⟨N, (N.models_assuming (regularity r) (φ := .not choiceFunctions) rfl).mpr
    ⟨hn, (N.holds_not (φ := choiceFunctions) rfl).mpr (mt hp.choice.mp hc)⟩, hp⟩

namespace ChoiceLayers

variable {T : AxiomSystem} (h : ChoiceLayers.{u} T)

include h

/-- Even with choice for sets of reals fixed positively, countable choice can vary. -/
theorem independent_countable : (T.add .realChoice).Independent countableChoice := by
  obtain ⟨A, ha, _, _, hp, hr⟩ := h.upper
  obtain ⟨B, hb, _, _, hq, hs⟩ := h.middle
  exact independent_of_models ((A.models_add _ _).mpr ⟨ha, A.profile_realChoice.mpr hr⟩) hp
    ((B.models_add _ _).mpr ⟨hb, B.profile_realChoice.mpr hs⟩) hq

/-- Even after ruling out countable choice, choice for sets of reals can vary. -/
theorem independent_real :
    (T.assuming (.not countableChoice) rfl).Independent countableRealChoice := by
  obtain ⟨A, ha, _, _, hc, hr⟩ := h.middle
  obtain ⟨B, hb, _, _, hd, hs⟩ := h.bottom
  exact independent_of_models ((A.models_assuming _ _).mpr
    ⟨ha, (A.holds_not (φ := countableChoice) rfl).mpr hc⟩) hr
    ((B.models_assuming _ _).mpr ⟨hb, (B.holds_not (φ := countableChoice) rfl).mpr hd⟩) hs

theorem independent_dependent : (T.add .realChoice).Independent dependentChoice := by
  obtain ⟨A, ha, _, hp, _, hr⟩ := h.upper
  obtain ⟨B, hb, _, hq, _, hs⟩ := h.middle
  exact independent_of_models ((A.models_add _ _).mpr ⟨ha, A.profile_realChoice.mpr hr⟩) hp
    ((B.models_add _ _).mpr ⟨hb, B.profile_realChoice.mpr hs⟩) hq

end ChoiceLayers
end AxiomSystem

end TopologyByExample.Forcing
