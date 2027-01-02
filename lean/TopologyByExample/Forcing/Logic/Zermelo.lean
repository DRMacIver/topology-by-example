/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Supports
public import TopologyByExample.Forcing.Logic.NaturalNumbers

/-!
# The elementary set axioms used for bounded mathematics

Zermelo set theory here uses the inductive form of Infinity.
The smaller presentation omits Foundation. It includes no instance
of Replacement, Collection or Choice as a named requirement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

open ZFFormula

variable {T : ZFFormula → Prop} {p q r : ZFFormula}


namespace AxiomSystem

/-- The six named axioms used for the constructions on ω. -/
def zermeloWithoutFoundation : AxiomSystem where
  uses
    | .extensionality | .pairing | .union | .powerset | .infinity | .separation => True
    | _ => False

/-- Restore Foundation. -/
def zermelo : AxiomSystem := zermeloWithoutFoundation.add .foundation

theorem zermelo_fragment : zermeloWithoutFoundation.Fragment zfWithoutFoundation := by
  refine ⟨fun a => ?_, rfl⟩
  cases a <;> first | exact fun h => h | exact fun h => False.elim h

/-- Prove a sentence by working inside an arbitrary model with just
the six specified assumptions. Infinity is used to supply ω. -/
theorem prove_zermelo
    (h : ∀ (M : MembershipModel.{0}) [M.Has .extensionality] [M.Has .pairing] [M.Has .union]
      [M.Has .powerset] [M.Has .separation] (w : M.Domain), M.Naturals w → M.Holds p) :
    Provable zermeloWithoutFoundation.theory p := by
  apply zermeloWithoutFoundation.prove
  intro M hm
  letI := hm.has .extensionality trivial
  letI := hm.has .pairing trivial
  letI := hm.has .union trivial
  letI := hm.has .powerset trivial
  letI := hm.has .separation trivial
  letI := hm.has .infinity trivial
  obtain ⟨w, hw⟩ := MembershipModel.exists_naturals (M := M)
  exact h M w hw

end AxiomSystem

namespace MembershipModel

variable {M : MembershipModel.{u}}

theorem models_zermeloWithoutFoundation [M.Has .extensionality] [M.Has .pairing] [M.Has .union]
    [M.Has .powerset] [M.Has .separation] [M.Has .infinity] :
    M.Models AxiomSystem.zermeloWithoutFoundation.theory := by
  refine (M.models_iff _).mpr ⟨?_, fun _ hf => hf.elim⟩
  intro a ha
  cases a with
  | extensionality | pairing | union | powerset | separation | infinity => exact Has.holds
  | _ => exact ha.elim

end MembershipModel

end TopologyByExample.Forcing
