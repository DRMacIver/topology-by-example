/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.CountableUnions
public import TopologyByExample.Forcing.Logic.SetLanguage
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations

/-!
# Reading the membership language on a transitive class

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Language

open TransitiveModel ZFFormula
open scoped MembershipModel

variable {M : Set ZFSet.{u}} [TransitiveZF M]

/-- The structure on the members of M. -/
abbrev view (M : Set ZFSet.{u}) [TransitiveZF M] := MembershipModel.ofClass M TransitiveZF.nonempty

/-- A set together with its membership proof. -/
abbrev Obj (M : Set ZFSet.{u}) [TransitiveZF M] := (view M).Domain

/-- The naturals in the structure. -/
abbrev omega (M : Set ZFSet.{u}) [TransitiveZF M] : Obj M := ⟨ZFSet.omega, omega_mem⟩

variable {a b x y f : Obj M}

theorem mem : x ∈ a ↔ x.val ∈ a.val := Iff.rfl

theorem included : a ⊆ b ↔ a.val ⊆ b.val :=
  ⟨fun h _ hx ↦ h ⟨_, trans a.property hx⟩ hx, fun h _ ↦ @h _⟩

theorem naturals : (view M).Naturals a ↔ a.val = ZFSet.omega := by
  let ρ : Nat → Obj M := fun _ ↦ a
  exact ((view M).eval_isNaturalNumbers 0 ρ).symm.trans
    ((MembershipModel.eval_ofClass _ _ ρ).trans (realize_isNaturalNumbers a.property))

theorem bounded : (view M).BoundedBy a b ↔ HasInjectionIn M a.val b.val := by
  let ρ := MembershipModel.cons a fun _ ↦ b
  exact (MembershipModel.eval_ofClass _ (embedsIn 0 1) ρ).trans
    (realize_embedsIn a.property b.property)

theorem countable : (view M).BoundedBy a (omega M) ↔ IsCountableIn M a.val := bounded

theorem maps : (view M).Maps a b f ↔ ZFSet.IsFunc a.val b.val f.val := by
  let ρ := MembershipModel.cons a (MembershipModel.cons b fun _ ↦ f)
  exact (MembershipModel.eval_ofClass _ (isFunc 0 1 2) ρ).trans
    (realize_isFunc trans a.property b.property f.property)

theorem edge_iff : (view M).Edge f x y ↔ ZFSet.pair x.val y.val ∈ f.val := by
  let ρ := MembershipModel.cons f (MembershipModel.cons x fun _ ↦ y)
  exact (MembershipModel.eval_ofClass _ (edge 0 1 2) ρ).trans (realize_edge f.property)

theorem union : (view M).UnionOf a b ↔ b.val = ZFSet.sUnion a.val := by
  let ρ := MembershipModel.cons a fun _ ↦ b
  exact ((view M).eval_unionOf 0 1 ρ).symm.trans
    ((MembershipModel.eval_ofClass _ _ ρ).trans (realize_unionOf a.property b.property))

theorem exists_naturals {P : Obj M → Prop} :
    (∃ w, (view M).Naturals w ∧ P w) ↔ P (omega M) := by
  constructor
  · rintro ⟨w, hw, hp⟩
    have he : w = omega M := Subtype.ext (naturals.mp hw)
    exact he ▸ hp
  exact fun h ↦ ⟨_, naturals.mpr rfl, h⟩

end TopologyByExample.Forcing.Language
