/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Automorphisms
public import TopologyByExample.Forcing.Logic.ForcingRules

/-!
# Symmetry of first-order forcing

A change of conditions and names preserving the two atoms
preserves every formula. Surjectivity of the change of names
is used when transporting witnesses in the reverse direction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

open MembershipModel

namespace NameModel

variable {P : ForcingOrder.{u}} {S : NameModel.{u,v} P}
  {p q r : P.Condition} {φ ψ : ZFFormula} {ρ σ : Nat → S.Name}

/-- A transformation of names over an order automorphism. -/
structure Action (S : NameModel P) (g : P.Aut) where
  /-- Relabel an admitted name. -/
  rename : S.Name → S.Name
  /-- Every admitted name arises by relabelling. -/
  onto : ∀ y, ∃ x, rename x = y
  /-- Relabelling preserves and reflects forced equality. -/
  equal : ∀ p x y, S.eq (g.act p) (rename x) (rename y) ↔ S.eq p x y
  /-- Relabelling preserves and reflects forced membership. -/
  member : ∀ p x y, S.mem (g.act p) (rename x) (rename y) ↔ S.mem p x y

namespace Action

variable {g : P.Aut} (a : S.Action g)

theorem force (p : P.Condition) (φ : ZFFormula) (ρ : Nat → S.Name) :
    S.force (g.act p) φ (a.rename ∘ ρ) ↔ S.force p φ ρ := by
  induction φ generalizing p ρ with
  | mem i j => exact a.member _ _ _
  | eq i j => exact a.equal _ _ _
  | and _ _ ih ik => exact and_congr (ih p ρ) (ik p ρ)
  | not _ ih =>
    constructor
    · exact fun h q hq hf => h _ ((g.le _ _).mpr hq) ((ih q ρ).mpr hf)
    intro h q hq hf
    obtain ⟨q, rfl⟩ := g.onto q
    exact h q ((g.le _ _).mp hq) ((ih q ρ).mp hf)
  | ex φ ih =>
    have he (x) : a.rename ∘ cons x ρ = cons (a.rename x) (a.rename ∘ ρ) := by
      funext i
      cases i <;> rfl
    constructor
    · intro h q hq
      obtain ⟨r, hr, x, hx⟩ := h _ ((g.le _ _).mpr hq)
      obtain ⟨r, rfl⟩ := g.onto r
      obtain ⟨x, rfl⟩ := a.onto x
      exact ⟨r, (g.le _ _).mp hr, x, (ih r _).mp ((he x).symm ▸ hx)⟩
    intro h q hq
    obtain ⟨q, rfl⟩ := g.onto q
    obtain ⟨r, hr, x, hx⟩ := h q ((g.le _ _).mp hq)
    exact ⟨g.act r, (g.le _ _).mpr hr, a.rename x, he x ▸ (ih r _).mpr hx⟩

include a in
theorem sentence (p : P.Condition) (h : φ.IsSentence) :
    S.Forces (g.act p) φ ↔ S.Forces p φ := by
  obtain ⟨x⟩ := S.nonempty
  let ρ := fun _ : Nat => x
  exact (forces_iff h (a.rename ∘ ρ)).trans ((a.force p φ ρ).trans (forces_iff h ρ).symm)

end Action

end NameModel

end TopologyByExample.Forcing
