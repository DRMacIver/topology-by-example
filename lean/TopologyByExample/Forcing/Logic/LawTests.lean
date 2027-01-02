/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ForcingMaps
public import TopologyByExample.Forcing.Logic.ForcedAccumulation

/-!
# Writing and reusing first-order laws

These examples exercise the public commands, including explicit
names for a parameter, bare membership, a schema-free background
and a proof needing no named axioms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


namespace Examples

/-- Two sets have a common member. -/
def Overlap (M : MembershipModel.{u}) (a b : M.Domain) : Prop :=
  ∃ x ∈ a, x ∈ b

derive_membership Overlap
derive_forcing Overlap

theorem Overlap.symm {a b : M.Domain} (h : Overlap M a b) : Overlap M b a := by
  obtain ⟨x, ha, hb⟩ := h
  exact ⟨x, hb, ha⟩

derive_law Overlap.symm
derive_forcing_law Overlap.symm as Overlap.forcing.symm

/-- Test simplification of a reflexive equality under an existential binder. -/
theorem hasPoint (M : MembershipModel.{u}) : ∃ x : M.Domain, x = x := by
  obtain ⟨x⟩ := M.nonempty
  exact ⟨x, rfl⟩

derive_law hasPoint
derive_forcing_law hasPoint as forced_hasPoint

theorem bound {q0 y0 : M.Domain} (h0 : q0 ⊆ y0) :
    ∀ z ∈ q0, ∃ a ∈ y0, a = z := fun z hz => ⟨z, h0 z hz, rfl⟩

derive_law bound
derive_forcing_law bound as forced_bound

theorem empty_unique [M.Has .extensionality] {x y : M.Domain}
    (h : M.IsZero x) (k : M.IsZero y) : x = y := h.unique k

derive_law empty_unique
derive_forcing_law empty_unique as forced_empty_unique

/-- Two different sufficient fragments for the same sentence. -/
def EmptyExists (M : MembershipModel.{u}) : Prop := ∃ x, M.IsZero x

derive_membership EmptyExists
derive_forcing EmptyExists

theorem by_separation (M : MembershipModel.{u}) [M.Has .separation] : EmptyExists M := by
  obtain ⟨a⟩ := M.nonempty
  exact ⟨M.cut a (fun x => x ≠ x), fun _ hx => (mem_cut.mp hx).2 rfl⟩

theorem by_infinity (M : MembershipModel.{u}) [M.Has .infinity] : EmptyExists M := by
  obtain ⟨_, ha⟩ := profile_infinity.mp (Has.holds (M := M))
  obtain ⟨e, _, he⟩ := ha.zero
  exact ⟨e, he⟩

derive_law by_separation
derive_law by_infinity
derive_forcing_law by_separation as forced_by_separation
derive_forcing_law by_infinity as forced_by_infinity

example : bySeparation.assumptions = [.separation] := rfl
example : byInfinity.assumptions = [.infinity] := rfl
example : bySeparation.formula = byInfinity.formula := rfl

example : Overlap.symm.assumptions = [] := rfl
example : Maps.total.assumptions = [] := rfl
example : Maps.unique.assumptions = [.extensionality, .pairing] := rfl
example : emptyUnique.assumptions = [.extensionality] := rfl

universe v

variable {P : ForcingOrder.{u}} {S : NameModel.{u,v} P} {p : P.Condition}
  {a b f x y z : S.Name}

example : P.DenseBelow p (fun q => ∃ x, S.eq q x x) :=
  forced_hasPoint (S := S) (p := p)

example (h : Overlap.forcing S p a b) : Overlap.forcing S p b a := h.symm

example (h : S.ForcesTheory p AxiomSystem.zf.theory)
    (hf : Maps.forcing S p a b f) (hx : Edge.forcing S p f x y) (hz : Edge.forcing S p f x z) :
    S.eq p y z := hf.unique hx hz h.named

example (h : Included.forcing S p a b) (hx : S.mem p x a) :
    P.DenseBelow p (fun q => ∃ y, S.mem q y b ∧ S.eq q y x) :=
  forced_bound (q0 := a) (y0 := b) h hx

end Examples

end TopologyByExample.Forcing.MembershipModel
