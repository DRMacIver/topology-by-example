/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.CohenProfile
public import TopologyByExample.Forcing.Internal.Cube.CantorForcing
public import TopologyByExample.Forcing.Internal.HpChoice
public import TopologyByExample.Forcing.Internal.ParacompactFormula
public import TopologyByExample.Forcing.Symmetric.SupportChain
public import TopologyByExample.Forcing.Symmetric.Cohen.Unions

/-!
# Cantor space with countable choice fixed negatively

Sequential compactness survives in both examples. Countable tightness,
sequentiality and the Fréchet–Urysohn property have opposite answers
in the two models. Use identical sentences in both forcing relations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel InternalCube

namespace InternalCube

/-- ZF with the failure of countable choice, using the ordinary ω-indexed sentence. -/
def withoutCC : AxiomSystem := AxiomSystem.zf.assuming (.not countableChoice) rfl

theorem withoutCC_iff (M : Set ZFSet.{u}) [TransitiveZF M] :
    withoutCC.TrueIn M ↔ ¬ CountableChoiceIn M :=
  CountableChoiceIn.statement.not.trueIn_zf

theorem good_cantor {M : Set ZFSet.{u}} [TransitiveZF M] (h : RealChoiceIn M) :
    CantorSeqCompact M ∧ CantorSequential M ∧ CantorTight M ∧ CantorFrechet M := by
  have hf := cantor_frechet_iff.mpr h
  exact ⟨seqCompact_of_countable omega_mem isCountableIn_omega,
    Internal.FrechetUrysohn.sequential (S := cube (M := M) omega_mem) hf,
    cantor_tight_iff.mpr h, hf⟩

/-- Keep the countable-union principle while forbidding arbitrary countable choice. -/
def unionsWithoutCC : AxiomSystem := withoutCC.add .countableUnions

theorem unionsWithoutCC_iff (M : Set ZFSet.{u}) [TransitiveZF M] :
    unionsWithoutCC.TrueIn M ↔ ¬ CountableChoiceIn M ∧ CountableUnionsIn M := by
  rw [unionsWithoutCC, AxiomSystem.trueIn_add_iff, withoutCC_iff,
    MembershipModel.profile_countableUnions]
  exact and_congr_right fun _ ↦ CountableUnionsIn.statement.holds_ofClass M

/-- All the examples can retain countability of countable unions. -/
theorem independent_with_unions :
    unionsWithoutCC.Independent CantorTight.statement.{0}.sentence ∧
    unionsWithoutCC.Independent CantorSequential.statement.{0}.sentence ∧
    unionsWithoutCC.Independent CantorFrechet.statement.{0}.sentence := by
  obtain ⟨M⟩ := exists_ctm.{0}
  let κ := InfiniteCardinalIn.omega M.carrier
  obtain ⟨H, hh, _⟩ := exists_generic_of_countable M.countable (Symmetric.High.forcing κ)
    (Symmetric.High.forcing κ).one_mem_P
  let N := Symmetric.High.FiniteSupport.model κ hh
  obtain ⟨_, hs, ht, hf⟩ := good_cantor N.holds
  have h₁ := (unionsWithoutCC_iff N.carrier).mpr
    ⟨Symmetric.High.FiniteSupport.not_countableChoice κ hh,
      Symmetric.High.FiniteSupport.unions κ hh⟩
  obtain ⟨G, hg, _⟩ := exists_generic_of_countable M.countable (Symmetric.Cohen.forcing M.carrier)
    (Symmetric.Cohen.forcing M.carrier).one_mem_P
  have h₂ := (unionsWithoutCC_iff (Symmetric.Cohen.model M hg).carrier).mpr
    ⟨Symmetric.Cohen.not_countableChoice M hg, Symmetric.Cohen.unions M hg⟩
  exact ⟨CantorTight.statement.independent h₁ ht h₂ (Symmetric.Cohen.not_tight M hg),
    CantorSequential.statement.independent h₁ hs h₂
      (Symmetric.Cohen.seqCompact_not_sequential M hg).2,
    CantorFrechet.statement.independent h₁ hf h₂
      (fun h ↦ Symmetric.Cohen.not_realChoice M hg (cantor_frechet_iff.mp h))⟩

theorem independent_without_cc :
    withoutCC.Independent CantorTight.statement.{0}.sentence ∧
    withoutCC.Independent CantorSequential.statement.{0}.sentence ∧
    withoutCC.Independent CantorFrechet.statement.{0}.sentence := by
  obtain ⟨ht, hs, hf⟩ := independent_with_unions
  have h : unionsWithoutCC.Extends withoutCC := withoutCC.add_extends .countableUnions
  exact ⟨ht.restrict h, hs.restrict h, hf.restrict h⟩

end InternalCube

namespace Symmetric

theorem Cohen.forces_cantor {Δ : Set ZFSet.{u} → Prop} (M : CTMOf Δ) :
    (Cohen.system M.carrier).Forces (Cohen.forcing M.carrier).one
      (CountableChoiceIn.statement.not.and (RealChoiceIn.statement.not.and
        (CantorSeqCompact.statement.and (CantorSequential.statement.not.and
          (CantorTight.statement.not.and CantorFrechet.statement.not))))) := by
  let S := Cohen.system M.carrier
  have hf : S.Forces (Cohen.forcing M.carrier).one
      (RealChoiceIn.statement.not.and CantorSequential.statement.not) := by
    apply System.force_top M
    exact fun _ hg ↦ ⟨Cohen.not_realChoice M hg, (Cohen.seqCompact_not_sequential M hg).2⟩
  obtain ⟨hr, hs⟩ := IsNameDomain.forces_and.mp hf
  have hn := hr.contra (s := CountableChoiceIn.statement)
    AxiomSystem.zf_implies_zermelo AxiomSystem.reals_of_countable
  exact hn.and (hr.and ((S.domain.cantor_seqCompact hr.mem).and
    (hs.and hr.cantor_negative)))

theorem Cohen.forces_not_J_Hp {Δ : Set ZFSet.{u} → Prop} (M : CTMOf Δ) :
    (Cohen.system M.carrier).Forces (Cohen.forcing M.carrier).one
      (Internal.J.statement.not.and Internal.Hp.statement.not) := by
  apply System.force_top M
  intro G hg
  exact ⟨Cohen.not_J M hg, Internal.not_hp_of_not_choice (Cohen.model M hg).holds⟩

theorem High.FiniteSupport.forces_cantor {M : CTM.{u}} (κ : InfiniteCardinalIn M.carrier) :
    (High.FiniteSupport.system κ).Forces (High.forcing κ).one
      (CountableChoiceIn.statement.not.and (RealChoiceIn.statement.and
        (CantorSeqCompact.statement.and (CantorSequential.statement.and
          (CantorTight.statement.and CantorFrechet.statement))))) := by
  let S := High.FiniteSupport.system κ
  have hf : S.Forces (High.forcing κ).one
      (CountableChoiceIn.statement.not.and RealChoiceIn.statement) := by
    apply System.force_top M
    exact fun _ hg ↦ ⟨High.FiniteSupport.not_countableChoice κ hg,
      (High.FiniteSupport.model κ hg).holds⟩
  obtain ⟨hn, hr⟩ := IsNameDomain.forces_and.mp hf
  exact hn.and (hr.and hr.cantor)

end Symmetric

end TopologyByExample.Forcing
