/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ForcedFoundation
public import TopologyByExample.Forcing.Logic.ForcedUnions
public import TopologyByExample.Forcing.Logic.ForcedPowerset
public import TopologyByExample.Forcing.Logic.ForcedCollection
public import TopologyByExample.Forcing.Logic.GroundGenerators
public import TopologyByExample.Forcing.Logic.ForcingTheorem

/-!
# Which theories are forced by closure of names

Zermelo set theory without Foundation uses neither the witness
bound nor a well-founded order on names. The witness bound adds
Collection and hence functional Replacement. Accessibility of the
generators supplies Foundation independently.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

open MembershipModel

namespace NameModel

namespace Presentation

variable {P : ForcingOrder.{u}} {S : NameModel.{u,v} P} {A : S.Presentation}
  {p q r : P.Condition} {x y z a b : S.Name}

open AxiomSystem

theorem inductive_of_omega (h : S.Forces p zfcInfinity) :
    S.Forces p inductiveInfinity := by
  intro ρ q hq
  obtain ⟨r, hr, x, _, hz, hs, _⟩ := h ρ q hq
  exact ⟨r, hr, x, hz, hs⟩

/-- Conditions sufficient for the base used for Cantor cubes. -/
structure Closed (A : S.Presentation) : Prop where
  /-- The representation identifies names with the same members. -/
  extensional : ∀ p, S.Forces p zfcExtensionality
  /-- Closure under pairs. -/
  pairs : A.Pairs
  /-- Closure under unions. -/
  unions : A.Unions
  /-- Closure under definable cuts. -/
  cuts : A.Cuts
  /-- A bound for names with a given supply of generators. -/
  subsets : A.BoundsSubsets
  /-- The forcing has an inductive set. -/
  infinity : ∀ p, S.Forces p inductiveInfinity

theorem Closed.zermelo (h : A.Closed) (p : P.Condition) :
    S.ForcesTheory p zermeloWithoutFoundation.theory := by
  rintro φ (⟨a, ha, hφ⟩ | hφ)
  · cases a with
    | extensionality => exact Eq.mpr (congrArg (S.Forces p) hφ) (h.extensional p)
    | pairing => exact Eq.mpr (congrArg (S.Forces p) hφ) (h.pairs.forces p)
    | union => exact Eq.mpr (congrArg (S.Forces p) hφ) (h.unions.forces p)
    | powerset =>
      exact Eq.mpr (congrArg (S.Forces p) hφ) (h.subsets.forces h.cuts (h.extensional p))
    | infinity => exact Eq.mpr (congrArg (S.Forces p) hφ) (h.infinity p)
    | separation =>
      obtain ⟨ψ, n, _, rfl⟩ := hφ
      exact h.cuts.forces ψ n p
    | _ => exact False.elim ha
  exact False.elim hφ

private theorem zermelo_collection :
    (zermeloWithoutFoundation.add .collection).Implies withCollection := by
  apply implies_of_models
  intro M hm
  obtain ⟨hz, hc⟩ := (M.models_add _ _).mp hm
  have hp := ((M.models_iff _).mp hz).1
  refine (M.models_add _ _).mpr ⟨(M.models_iff _).mpr ⟨?_, fun _ hf => hf.elim⟩, hc⟩
  intro a ha
  cases a with
  | replacement => exact profile_replacement_of_collection (hp .separation trivial) hc
  | extensionality | pairing | union | powerset | separation | infinity => exact hp _ trivial
  | _ => exact False.elim ha

theorem Closed.with_collection (h : A.Closed) (hc : A.BoundsWitnesses) (p : P.Condition) :
    S.ForcesTheory p withCollection.theory := by
  apply ForcesTheory.implies _ zermelo_collection
  refine forces_add.mpr ⟨h.zermelo p, ?_⟩
  rintro φ ⟨ψ, n, _, rfl⟩
  exact hc.forces ψ n p

theorem Closed.zf (h : A.Closed) (hc : A.BoundsWitnesses) (hw : WellFounded A.Child)
    (p : P.Condition) : S.ForcesTheory p AxiomSystem.zf.theory := by
  apply ForcesTheory.implies _ regularity_true_implies_zf
  exact (forces_assuming (φ := zfcFoundation) rfl).mpr
    ⟨h.with_collection hc p, foundation hw p⟩

end Presentation

end NameModel

end TopologyByExample.Forcing
