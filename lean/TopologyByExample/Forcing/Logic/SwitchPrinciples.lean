/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Principles
public import TopologyByExample.Forcing.Logic.AxiomSigns
public import TopologyByExample.Forcing.Logic.SwitchSpaces
public import TopologyByExample.Forcing.Logic.PermutationAlpha
public import TopologyByExample.Forcing.Logic.PermutationAlternatives
public import TopologyByExample.Forcing.Logic.PermutationParacompact
public import TopologyByExample.Forcing.Logic.SwitchModFinite
public import TopologyByExample.Forcing.Logic.SwitchMenger

/-!
# Dropping Foundation with all fourteen answers fixed

The model can have nonstandard naturals. One switch preserves all the
answers simultaneously, including negative answers. It also keeps
the choice principles and any schemas covered by agreement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}

open Internal

/-- The same axiom profile away from Foundation and the two older ordinal
formulations, and the same truth values for every topology principle. -/
structure SameProfile (N M : MembershipModel.{u}) : Prop where
  /-- Agreement on individual axioms and schemas. -/
  axioms : N.Agrees M
  /-- Agreement on topology, with internal quantifiers on both sides. -/
  topology : ∀ c : Principle, c.read N ↔ c.read M

namespace SameProfile

variable {N : MembershipModel.{u}}

theorem refl (M : MembershipModel.{u}) : M.SameProfile M := ⟨.refl _, fun _ => Iff.rfl⟩

theorem test (h : N.SameProfile M) (t : Test) : t.read N ↔ t.read M := by
  cases t with
  | yes c => exact h.topology c
  | no c => exact not_congr (h.topology c)

theorem row (h : N.SameProfile M) (r : Row) : Row.read r N ↔ Row.read r M :=
  forall_congr' fun t => forall_congr' fun _ => h.test t

theorem sentence (h : N.SameProfile M) (c : Principle) : N.Holds c.formula ↔ M.Holds c.formula :=
  (c.meaning N).trans ((h.topology c).trans (c.meaning M).symm)

end SameProfile

theorem Switch.Nonregular.sameProfile [M.Has .extensionality] [M.Has .pairing] [M.Has .union]
    [M.Has .powerset] [M.Has .separation] [M.Has .infinity] {s : Switch M} {w : M.Domain}
    (h : s.Nonregular w) : s.model.SameProfile M := by
  refine ⟨s.agrees h.natural h.numbers h.reals, fun c => ?_⟩
  cases c with
  | L => exact h.arithmetic.l_iff
  | N => exact h.arithmetic.n_iff
  | K => exact h.arithmetic.k_iff
  | T => exact h.arithmetic.t_iff
  | A => exact h.arithmetic.a_iff
  | B => exact h.arithmetic.b_iff
  | J => exact h.arithmetic.j_iff
  | V => exact h.arithmetic.v_iff
  | I => exact h.arithmetic.i_iff
  | Hp => exact h.arithmetic.hp_iff
  | F => exact h.f_iff
  | Mp => exact h.arithmetic.mp_iff
  | Al => exact h.arithmetic.al_iff
  | Tr => exact h.arithmetic.tr_iff

/-- Neither Replacement nor any form of Choice is needed for this step. -/
theorem sameProfile_nonregular (M : MembershipModel.{u}) [M.Has .extensionality]
    [M.Has .pairing] [M.Has .union] [M.Has .powerset] [M.Has .infinity] [M.Has .separation] :
    ∃ N : MembershipModel.{u}, N.SameProfile M ∧ ¬ N.Holds zfcFoundation ∧
      ∃ x, ∀ y, N.mem y x ↔ y = x := by
  obtain ⟨w, hw⟩ := exists_naturals (M := M)
  obtain ⟨s, h⟩ := hw.nonregular
  exact ⟨s.model, h.sameProfile, (self_singleton h.self).1, _, h.self⟩

theorem Models.changeFoundation (h : M.Models AxiomSystem.zf.theory) (b : Bool) :
    ∃ N : MembershipModel.{u}, N.Models (AxiomSystem.regularity b).theory ∧ N.SameProfile M := by
  obtain ⟨N, hn, _, he⟩ := h.regularity_preserving b (P := fun N => N.SameProfile M)
    (.refl M) (by
      intro _ _ _ _ _ _ s w hs
      exact hs.sameProfile)
  exact ⟨N, hn, he⟩

end TopologyByExample.Forcing.MembershipModel
