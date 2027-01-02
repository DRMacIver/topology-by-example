/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Nonregular

/-!
# Fixing the truth value of a sentence

A theory can require or forbid a single sentence. A transposition
supplies countermodels with the same answers to the non-ordinal
choice principles and to each schema. The base theory here retains
Collection in addition to functional Replacement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

namespace AxiomSystem

/-- Explicitly assert a sentence or its negation. -/
def deciding (T : AxiomSystem) (φ : ZFFormula) (h : φ.IsSentence) : Bool → AxiomSystem
  | true => T.assuming φ h
  | false => T.assuming (.not φ) h

/-- ZF without Foundation, retaining Collection. This uses inductive Infinity. -/
def withCollection : AxiomSystem := zfWithoutFoundation.add .collection

/-- Settle Foundation and leave the choice principles open. -/
def regularity (b : Bool) : AxiomSystem := withCollection.deciding zfcFoundation rfl b

end AxiomSystem

namespace MembershipModel

variable {M N : MembershipModel.{u}}

theorem models_deciding (M : MembershipModel.{u}) (T : AxiomSystem)
    {φ : ZFFormula} (hs : φ.IsSentence) (b : Bool) :
    M.Models (T.deciding φ hs b).theory ↔ M.Models T.theory ∧ (M.Holds φ ↔ b = true) := by
  cases b
  · rw [AxiomSystem.deciding, M.models_assuming T (φ := .not φ) hs, M.holds_not hs]
    simp
  · rw [AxiomSystem.deciding, models_assuming]
    simp

theorem models_regularity (M : MembershipModel.{u}) (b : Bool) :
    M.Models (AxiomSystem.regularity b).theory ↔
      M.Models AxiomSystem.withCollection.theory ∧ (M.Holds zfcFoundation ↔ b = true) :=
  M.models_deciding _ _ b

open AxiomSystem

theorem models_drop_foundation :
    M.Models (zf.drop .foundation).theory ↔ M.Models withCollection.theory := by
  constructor
  · intro h
    have hp := ((M.models_iff _).mp h).1
    have hi := infinity_of_omega (hp .omegaInfinity ⟨by decide, trivial⟩)
    have hs := hp .separation ⟨by decide, trivial⟩
    have hc := hp .collection ⟨by decide, trivial⟩
    refine (M.models_add _ _).mpr ⟨(M.models_iff _).mpr ⟨?_, fun _ hf => hf.elim⟩, hc⟩
    intro a ha
    cases a with
    | infinity => exact hi
    | replacement => exact profile_replacement_of_collection hs hc
    | extensionality | pairing | union | powerset | separation =>
      exact hp _ ⟨by decide, trivial⟩
    | _ => exact False.elim ha
  intro h
  obtain ⟨hb, hc⟩ := (M.models_add _ _).mp h
  letI := hb.has .extensionality trivial
  letI := hb.has .separation trivial
  have hp := ((M.models_iff _).mp hb).1
  refine (M.models_iff _).mpr ⟨?_, fun _ hf => hf.elim⟩
  intro a ha
  cases a with
  | foundation => exact (ha.1 rfl).elim
  | omegaInfinity => exact omega_of_infinity (hp .infinity trivial)
  | collection => exact hc
  | extensionality | pairing | union | powerset | separation => exact hp _ trivial
  | _ => exact False.elim ha.2

theorem models_zf_iff :
    M.Models zf.theory ↔ M.Models withCollection.theory ∧ M.Holds zfcFoundation := by
  rw [← models_drop_foundation]
  constructor
  · exact fun h => ⟨h.restrict (zf.extends_drop _), h _ (.inl ⟨.foundation, trivial, rfl⟩)⟩
  rintro ⟨h, hf⟩ φ (⟨a, ha, hφ⟩ | hφ)
  · by_cases he : a = SetAxiom.foundation
    · subst a
      exact Eq.mpr (congrArg M.Holds hφ) hf
    exact h φ (.inl ⟨a, ⟨he, ha⟩, hφ⟩)
  exact h φ (.inr hφ)


theorem Models.reduct (h : M.Models AxiomSystem.zf.theory) :
    M.Models AxiomSystem.withCollection.theory :=
  (models_zf_iff.mp h).1

theorem Agrees.refl (M : MembershipModel.{u}) : M.Agrees M :=
  fun _ _ _ => Iff.rfl

theorem Agrees.choice (h : N.Agrees M) : N.Holds choiceFunctions ↔ M.Holds choiceFunctions :=
  N.profile_choice.symm.trans
    ((h .choice (by decide) (by decide)).trans M.profile_choice)

theorem Agrees.dc (h : N.Agrees M) : N.Holds dependentChoice ↔ M.Holds dependentChoice :=
  N.profile_dependentChoice.symm.trans
    ((h .dependentChoice (by decide) (by decide)).trans M.profile_dependentChoice)

theorem Agrees.cc (h : N.Agrees M) : N.Holds countableChoice ↔ M.Holds countableChoice :=
  N.profile_countableChoice.symm.trans
    ((h .countableChoice (by decide) (by decide)).trans M.profile_countableChoice)

theorem Agrees.unions (h : N.Agrees M) : N.Holds countableUnions ↔ M.Holds countableUnions :=
  N.profile_countableUnions.symm.trans
    ((h .countableUnions (by decide) (by decide)).trans M.profile_countableUnions)

theorem Agrees.reals (h : N.Agrees M) : N.Holds countableRealChoice ↔ M.Holds countableRealChoice :=
  N.profile_realChoice.symm.trans
    ((h .realChoice (by decide) (by decide)).trans M.profile_realChoice)

/-- Change Foundation while transporting any additional assertion which
survives one nonregular switch. The assertion can refer to M as well. -/
theorem Models.regularity_preserving (h : M.Models AxiomSystem.zf.theory) (b : Bool)
    {P : MembershipModel.{u} → Prop} (hp : P M)
    (keep : ∀ [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
      [M.Has .separation] [M.Has .infinity] {s : Switch M} {w : M.Domain},
      s.Nonregular w → P s.model) :
    ∃ N : MembershipModel.{u}, N.Models (AxiomSystem.regularity b).theory ∧ N.Agrees M ∧ P N := by
  cases b
  · obtain ⟨hm, hc⟩ := (M.models_add _ _).mp h.reduct
    have := hm.has .extensionality trivial
    have := hm.has .pairing trivial
    have := hm.has .union trivial
    have := hm.has .powerset trivial
    have := hm.has .infinity trivial
    have := hm.has .separation trivial
    obtain ⟨w, hw⟩ := exists_naturals (M := M)
    obtain ⟨s, hs⟩ := hw.nonregular
    have he := s.agrees hw hs.numbers hs.reals
    have hf := (self_singleton hs.self).1
    refine ⟨s.model, (s.model.models_regularity false).mpr
      ⟨(s.model.models_add _ _).mpr ⟨he.withoutFoundation hm, ?_⟩,
        ⟨fun t => (hf t).elim, fun e => Bool.noConfusion e⟩⟩, he, keep hs⟩
    exact (he .collection (by decide) (by decide)).mpr hc
  · have hf : M.Holds zfcFoundation := h _ (.inl ⟨.foundation, trivial, rfl⟩)
    exact ⟨M, (M.models_regularity true).mpr ⟨h.reduct, iff_of_true hf rfl⟩, .refl M, hp⟩

/-- Choose the state of Foundation while keeping the choice profile
of a given ZF model. No transitivity hypothesis is needed. -/
theorem Models.regularity (h : M.Models AxiomSystem.zf.theory) (b : Bool) :
    ∃ N : MembershipModel.{u}, N.Models (AxiomSystem.regularity b).theory ∧ N.Agrees M := by
  obtain ⟨N, hn, he, _⟩ := h.regularity_preserving b (P := fun _ => True) trivial
    (by intros; exact trivial)
  exact ⟨N, hn, he⟩

end MembershipModel

end TopologyByExample.Forcing
