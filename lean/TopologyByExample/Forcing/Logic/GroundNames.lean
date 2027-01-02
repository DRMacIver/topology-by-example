/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Presentation

/-!
# Ground names and bounded absoluteness

A name for a ground set has the ordinary ground elements as
permanent generators. Only the construction of a faithful
valuation from these generators needs well-foundedness.
Absoluteness for a given faithful valuation does not.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

open MembershipModel

namespace NameModel

universe w

variable {P : ForcingOrder.{u}} {S : NameModel.{u,v} P}
  {p q r : P.Condition} {φ ψ : ZFFormula} {ρ σ : Nat → S.Name}
  {V : MembershipModel.{w}}

/-- A faithful copy of a membership structure in a forcing domain. -/
structure Ground (S : NameModel P) (V : MembershipModel.{w}) where
  /-- The name of a ground object. -/
  name : V.Domain → S.Name
  /-- Distinct ground objects are never identified. -/
  faithful : ∀ p x y, S.eq p (name x) (name y) → x = y
  /-- Ground elements generate all members, up to local equality. -/
  generate : ∀ p a x, S.mem p x (name a) ↔
    P.DenseBelow p (fun q => ∃ y, V.mem y a ∧ S.eq q x (name y))

namespace Ground

variable (g : S.Ground V)

theorem holds_eq (p : P.Condition) (x y : V.Domain) :
    S.eq p (g.name x) (g.name y) ↔ x = y :=
  ⟨g.faithful p x y, fun h => h ▸ S.eq_refl p _⟩

theorem holds_mem (p : P.Condition) (x y : V.Domain) :
    S.mem p (g.name x) (g.name y) ↔ V.mem x y := by
  rw [g.generate]
  constructor
  · intro h
    obtain ⟨q, _, z, hz, he⟩ := h.exists
    exact (g.faithful q x z he).symm ▸ hz
  exact fun h q _ => ⟨q, P.refl _, x, h, S.eq_refl _ _⟩

theorem delta (h : φ.IsDelta0Formula) (p : P.Condition) (ρ : Nat → V.Domain) :
    S.force p φ (g.name ∘ ρ) ↔ V.eval φ ρ := by
  induction h generalizing p ρ with
  | mem i j => exact g.holds_mem p _ _
  | eq i j => exact g.holds_eq p _ _
  | and _ _ ih ik => exact and_congr (ih p ρ) (ik p ρ)
  | not _ ih =>
    exact ⟨fun hn h => hn p (P.refl p) ((ih p ρ).mpr h),
      fun hn q _ h => hn ((ih q ρ).mp h)⟩
  | @bex i ψ _ ih =>
    rw [force_bex, eval_bex]
    have e (x) : g.name ∘ cons x ρ = cons (g.name x) (g.name ∘ ρ) := by
      funext n
      cases n <;> rfl
    constructor
    · intro h
      obtain ⟨q, _, x, hx, hf⟩ := h.exists
      obtain ⟨r, hr, y, hy, he⟩ := ((g.generate q (ρ i) x).mp hx).exists
      exact ⟨y, hy, (ih r _).mp ((e y).symm ▸ (hf.mono hr).replace he)⟩
    rintro ⟨x, hx, hf⟩ q _
    exact ⟨q, P.refl _, g.name x, (g.holds_mem q x (ρ i)).mpr hx, e x ▸ (ih q _).mpr hf⟩

include g in
theorem infinity (h : V.Holds zfcInfinity) (p : P.Condition) :
    S.Forces p zfcInfinity := by
  obtain ⟨d⟩ := V.nonempty
  obtain ⟨a, ha⟩ := h (fun _ => d)
  have he := (g.delta (isDelta0_isOmega 0) p (cons a fun _ => d)).mpr ha
  apply (forces_iff (φ := zfcInfinity) rfl (fun _ => g.name d)).mpr
  refine force.ex_intro (x := g.name a) ?_
  exact (force_congr (fun i _ => by cases i <;> rfl)).mp he

end Ground

end NameModel

end TopologyByExample.Forcing
