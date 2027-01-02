/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Axioms
public import TopologyByExample.Forcing.Logic.Soundness

/-!
# Selecting and tracking axioms

A theory consists of named axioms and optional additional sentences.
The profile of a model records the named axioms it actually satisfies.
A proof that it models a theory places a lower bound on this profile.
Omitting an axiom and asserting its negation are different operations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

/-- A selection of named axioms and a possibly infinite family of extra sentences. -/
structure AxiomSystem where
  /-- The named axioms requested of the model. -/
  uses : SetAxiom → Prop
  /-- Additional sentences, for instance an instance of determinacy. -/
  extra : ZFFormula → Prop := fun _ => False
  /-- Additional assumptions must be sentences. -/
  closed : ∀ φ, extra φ → φ.IsSentence := by intro _ h; contradiction

namespace AxiomSystem

/-- All the actual sentences, including every instance of a selected schema. -/
def theory (S : AxiomSystem) (φ : ZFFormula) : Prop :=
  (∃ a, S.uses a ∧ a.sentences φ) ∨ S.extra φ

theorem isSentence (S : AxiomSystem) {φ : ZFFormula} (h : S.theory φ) : φ.IsSentence := by
  rcases h with ⟨_, _, hs⟩ | h
  · exact SetAxiom.closed hs
  · exact S.closed φ h

/-- Require an additional named axiom. -/
def add (S : AxiomSystem) (a : SetAxiom) : AxiomSystem :=
  { S with uses := fun b => b = a ∨ S.uses b }

/-- Drop a named requirement. The other axioms and the extra sentences stay unchanged. -/
def drop (S : AxiomSystem) (a : SetAxiom) : AxiomSystem :=
  { S with uses := fun b => b ≠ a ∧ S.uses b }

/-- Add a sentence, without changing the named axioms. -/
def assuming (S : AxiomSystem) (φ : ZFFormula) (hs : φ.IsSentence) : AxiomSystem where
  uses := S.uses
  extra ψ := ψ = φ ∨ S.extra ψ
  closed ψ h := h.elim (fun e => e.symm ▸ hs) (S.closed ψ)

/-- ZF with functional Replacement. Collection is a theorem of this system. -/
def zf : AxiomSystem where
  uses
    | .extensionality | .foundation | .pairing | .union | .powerset | .omegaInfinity
    | .separation | .replacement => True
    | _ => False

/-- The earlier presentation of ZF. Use this to retain Collection when
dropping Foundation or Power Set. -/
def zfWithCollection : AxiomSystem where
  uses
    | .extensionality | .foundation | .pairing | .union | .powerset | .omegaInfinity
    | .separation | .collection => True
    | _ => False

/-- ZFC with choice functions. Dropping Foundation leaves Choice intact. -/
def zfc : AxiomSystem := zf.add .choice

/-- ZF with the original TBE Choice sentence, retained for existing certificates.
The comparison with choice functions depends on Foundation. -/
def legacyZFC : AxiomSystem := zf.add .legacyOrdinalChoice

/-- ZF with countable choice for arbitrary sets. -/
def zfCC : AxiomSystem := zf.add .countableChoice

/-- ZF with countable choice for sets of reals. -/
def zfRealChoice : AxiomSystem := zf.add .realChoice

/-- ZF with dependent choice. -/
def zfDC : AxiomSystem := zf.add .dependentChoice

/-- ZF together with the failure of choice functions. -/
def zfNotChoice : AxiomSystem := zf.assuming (.not choiceFunctions) rfl

/-- Dependent choice holds, but the axiom of choice fails. -/
def zfDCNotChoice : AxiomSystem := zfDC.assuming (.not choiceFunctions) rfl

/-- A presentation without Foundation, using inductive Infinity and functional
Replacement. Use `add .choice` to request choice functions in this setting. -/
def zfWithoutFoundation : AxiomSystem where
  uses
    | .extensionality | .pairing | .union | .powerset | .infinity
    | .separation | .replacement => True
    | _ => False

/-- A proof that one theory includes another is enough to transport every proof. -/
def Extends (U T : AxiomSystem) : Prop := ∀ φ, T.theory φ → U.theory φ

theorem add_extends (S : AxiomSystem) (a : SetAxiom) : (S.add a).Extends S := by
  rintro φ (⟨b, hb, h⟩ | h)
  · exact .inl ⟨b, .inr hb, h⟩
  · exact .inr h

theorem extends_drop (S : AxiomSystem) (a : SetAxiom) : S.Extends (S.drop a) := by
  rintro φ (⟨b, hb, h⟩ | h)
  · exact .inl ⟨b, hb.2, h⟩
  · exact .inr h

theorem assuming_extends (S : AxiomSystem) (φ : ZFFormula) (hs : φ.IsSentence) :
    (S.assuming φ hs).Extends S := fun _ h => h.imp_right Or.inr

end AxiomSystem

namespace MembershipModel

variable (M : MembershipModel.{u})

/-- The model satisfies an axiom when it satisfies all its instances. -/
def profile (a : SetAxiom) : Prop := M.Models a.sentences

/-- A named presentation is evaluated by the ordinary semantics for formulas. -/
theorem models_iff (S : AxiomSystem) :
    M.Models S.theory ↔ (∀ a, S.uses a → M.profile a) ∧ M.Models S.extra := by
  constructor
  · exact fun h => ⟨fun a ha φ hφ => h φ (.inl ⟨a, ha, hφ⟩), fun φ hφ => h φ (.inr hφ)⟩
  · rintro ⟨ha, he⟩ φ (⟨a, hu, h⟩ | h)
    · exact ha a hu φ h
    · exact he φ h

theorem models_add (S : AxiomSystem) (a : SetAxiom) :
    M.Models (S.add a).theory ↔ M.Models S.theory ∧ M.profile a := by
  refine ⟨fun h => ⟨h.restrict (S.add_extends a),
    fun φ hφ => h φ (.inl ⟨a, .inl rfl, hφ⟩)⟩, ?_⟩
  rintro ⟨h, ha⟩ φ (⟨b, (rfl | hb), hφ⟩ | hφ)
  · exact ha φ hφ
  · exact h φ (.inl ⟨b, hb, hφ⟩)
  · exact h φ (.inr hφ)

theorem models_assuming (S : AxiomSystem) {φ : ZFFormula} (hs : φ.IsSentence) :
    M.Models (S.assuming φ hs).theory ↔ M.Models S.theory ∧ M.Holds φ := by
  refine ⟨fun h => ⟨h.restrict (S.assuming_extends φ hs), h φ (.inr (.inl rfl))⟩, ?_⟩
  rintro ⟨h, hp⟩ ψ (ha | rfl | he)
  · exact h ψ (.inl ha)
  · exact hp
  · exact h ψ (.inr he)

theorem profile_legacyOrdinalChoice : M.profile .legacyOrdinalChoice ↔ M.Holds zfcChoice :=
  ⟨fun h => h _ rfl, fun h _ e => Eq.mpr (congrArg M.Holds e) h⟩

theorem profile_choice : M.profile .choice ↔ M.Holds choiceFunctions :=
  ⟨fun h => h _ rfl, fun h _ e => Eq.mpr (congrArg M.Holds e) h⟩

theorem profile_countableChoice : M.profile .countableChoice ↔ M.Holds countableChoice :=
  ⟨fun h => h _ rfl, fun h _ e => Eq.mpr (congrArg M.Holds e) h⟩

theorem profile_countableUnions : M.profile .countableUnions ↔ M.Holds countableUnions :=
  ⟨fun h => h _ rfl, fun h _ e => Eq.mpr (congrArg M.Holds e) h⟩

theorem profile_realChoice : M.profile .realChoice ↔ M.Holds countableRealChoice :=
  ⟨fun h => h _ rfl, fun h _ e => Eq.mpr (congrArg M.Holds e) h⟩

theorem profile_dependentChoice : M.profile .dependentChoice ↔ M.Holds dependentChoice :=
  ⟨fun h => h _ rfl, fun h _ e => Eq.mpr (congrArg M.Holds e) h⟩

theorem models_legacyZFC :
    M.Models AxiomSystem.legacyZFC.theory ↔ M.Models AxiomSystem.zf.theory ∧ M.Holds zfcChoice :=
  (M.models_add _ _).trans (and_congr_right fun _ => M.profile_legacyOrdinalChoice)

theorem models_zfc :
    M.Models AxiomSystem.zfc.theory ↔ M.Models AxiomSystem.zf.theory ∧ M.Holds choiceFunctions :=
  (M.models_add _ _).trans (and_congr_right fun _ => M.profile_choice)

theorem models_zfNotChoice :
    M.Models AxiomSystem.zfNotChoice.theory ↔
      M.Models AxiomSystem.zf.theory ∧ ¬ M.Holds choiceFunctions :=
  (M.models_assuming _ (φ := .not choiceFunctions) rfl).trans
    (and_congr_right fun _ => M.holds_not rfl)

/-- Every ZF model belongs to exactly one side of the Choice split. -/
theorem choice_split :
    M.Models AxiomSystem.zf.theory ↔
      M.Models AxiomSystem.zfc.theory ∨ M.Models AxiomSystem.zfNotChoice.theory := by
  rw [models_zfc, models_zfNotChoice]
  exact ⟨fun h => (Classical.em (M.Holds choiceFunctions)).imp (And.intro h) (And.intro h),
    fun h => h.elim And.left And.left⟩

theorem not_both_choice (h : M.Models AxiomSystem.zfc.theory) :
    ¬ M.Models AxiomSystem.zfNotChoice.theory :=
  fun hn => (M.models_zfNotChoice.mp hn).2 (M.models_zfc.mp h).2

end MembershipModel

end TopologyByExample.Forcing
