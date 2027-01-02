/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ForcingRules
public import TopologyByExample.Forcing.Logic.SentenceLiteral

/-!
# One-step equations for forcing

These are the primitive simplification rules used by the forcing
views. Keeping them separate prevents an unfolding of the recursive
definition from expanding every nested proposition.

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

theorem force_stated (hc : φ.IsSentence) :
    S.force p (stated φ hc) ρ ↔ S.Forces p φ :=
  (forces_iff hc ρ).symm

theorem force_eq (i j : Nat) : S.force p (.eq i j) ρ ↔ S.eq p (ρ i) (ρ j) := Iff.rfl

theorem force_mem (i j : Nat) : S.force p (.mem i j) ρ ↔ S.mem p (ρ i) (ρ j) := Iff.rfl

theorem force_not : S.force p (.not φ) ρ ↔ ∀ q, P.le q p → ¬ S.force q φ ρ := Iff.rfl

theorem force_and : S.force p (.and φ ψ) ρ ↔ S.force p φ ρ ∧ S.force p ψ ρ := Iff.rfl

theorem force_ex : S.force p (.ex φ) ρ ↔
    P.DenseBelow p (fun q => ∃ x, S.force q φ (cons x ρ)) := Iff.rfl

/-- Replace the displayed predicate of a regular value by an equivalent one. -/
theorem regular_view {D : P.Condition → Prop} (φ : ZFFormula) (ρ : Nat → S.Name)
    (h : ∀ p, S.force p φ ρ ↔ D p) : P.Regular D := by
  have e : D = fun p => S.force p φ ρ := funext fun p => propext (h p).symm
  rw [e]
  exact S.regular _ _

theorem regular_sentence {D : P.Condition → Prop} (φ : ZFFormula)
    (h : ∀ p, S.Forces p φ ↔ D p) : P.Regular D := by
  refine ⟨fun {p q} h' hq => (h q).mp (((h p).mpr h').mono hq), fun {p} hd => (h p).mp ?_⟩
  exact fun ρ => force.of_dense (hd.map fun q _ hf => (h q).mpr hf ρ)

/-- Append a matching parameter to two assignments. -/
theorem compatible_cons {x y : S.Name} (h : S.eq p x y) (he : ∀ i, S.eq p (ρ i) (σ i)) :
    ∀ i, S.eq p (cons x ρ i) (cons y σ i)
  | 0 => h
  | i + 1 => he i

end NameModel

end TopologyByExample.Forcing
