/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Theory

/-!
# Isomorphisms of membership models

A bijection reflecting and preserving membership transports the
whole first-order interface, including open formulas, schemata and
theories with extra sentences.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

namespace MembershipModel

/-- A membership-preserving and membership-reflecting bijection. -/
structure Iso (M : MembershipModel.{u}) (N : MembershipModel.{v}) where
  /-- The action on objects. -/
  map : M.Domain → N.Domain
  /-- Each object has at most one preimage. -/
  inj : ∀ {x y}, map x = map y → x = y
  /-- Each object has a preimage. -/
  onto : ∀ y, ∃ x, map x = y
  /-- The membership relation is carried along. -/
  mem : ∀ x y, M.mem x y ↔ N.mem (map x) (map y)

namespace Iso

variable {M : MembershipModel.{u}} {N : MembershipModel.{v}} (f : M.Iso N)

theorem eval (φ : ZFFormula) (ρ : Nat → M.Domain) :
    M.eval φ ρ ↔ N.eval φ (f.map ∘ ρ) := by
  induction φ generalizing ρ with
  | mem _ _ => exact f.mem _ _
  | eq _ _ => exact ⟨congrArg f.map, f.inj⟩
  | not _ ih => exact not_congr (ih ρ)
  | and _ _ ih ik => exact and_congr (ih ρ) (ik ρ)
  | ex _ ih =>
    have e (x : M.Domain) : f.map ∘ cons x ρ = cons (f.map x) (f.map ∘ ρ) := by
      funext i
      cases i <;> rfl
    constructor
    · rintro ⟨x, hx⟩
      exact ⟨f.map x, e x ▸ (ih _).mp hx⟩
    rintro ⟨y, hy⟩
    obtain ⟨x, rfl⟩ := f.onto y
    exact ⟨x, (ih _).mpr ((e x).symm ▸ hy)⟩

include f

theorem holds (φ : ZFFormula) : M.Holds φ ↔ N.Holds φ := by
  refine ⟨fun h σ => ?_, fun h ρ => (f.eval φ ρ).mpr (h _)⟩
  let ρ := fun i => Classical.choose (f.onto (σ i))
  have e : f.map ∘ ρ = σ := funext fun i => Classical.choose_spec (f.onto (σ i))
  exact e ▸ (f.eval φ ρ).mp (h ρ)

theorem models (T : ZFFormula → Prop) : M.Models T ↔ N.Models T :=
  forall_congr' fun φ => forall_congr' fun _ => f.holds φ

theorem profile (a : SetAxiom) : M.profile a ↔ N.profile a := f.models a.sentences

end Iso
end MembershipModel

end TopologyByExample.Forcing
