/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Forces.Graph
public import TopologyByExample.Forcing.Forces.Basic
public import TopologyByExample.Forcing.Logic.ForcingFilter

/-!
# Reading ground names as a first-order forcing structure

The domain may be any nonempty definable class of ground names.
No closure under constructions on these names is needed for the
logical forcing rules.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {P : ForcingPoset M}
  {H : ZFSet.{u} → Prop}

/-- The hypotheses on a domain of names for the truth lemma. -/
structure NameClass (P : ForcingPoset M) (H : ZFSet.{u} → Prop) : Prop where
  /-- A name is available to fill an assignment. -/
  inhabited : ∃ x, x ∈ M ∧ H x
  /-- Admissibility is definable in the ground. -/
  definable : Definable1 M H
  /-- All admitted objects are names. -/
  name : ∀ τ ∈ M, H τ → IsName P.P τ

namespace NameClass

variable (D : NameClass P H)

/-- The admitted ground names, with quantifiers restricted accordingly. -/
abbrev semantics : NameModel P.order := P.graph.restrict D.inhabited

/-- Forget the witnesses that an assignment uses admitted ground names. -/
abbrev raw (ρ : ℕ → D.semantics.Name) (i : ℕ) : ZFSet.{u} := (ρ i).val

theorem raw_cons (x : D.semantics.Name) (ρ : ℕ → D.semantics.Name) :
    D.raw (MembershipModel.cons x ρ) = envCons x.val (D.raw ρ) := by
  funext i
  cases i <;> rfl

theorem force_iff (p : P.order.Condition) (φ : ZFFormula) (ρ : ℕ → D.semantics.Name) :
    D.semantics.force p φ ρ ↔ ForcesOver P H φ p.val (D.raw ρ) := by
  induction φ generalizing p ρ with
  | mem i j => exact P.graph_member p _ _
  | eq i j => exact P.graph_equal p _ _
  | and _ _ ih ik => exact and_congr (ih p ρ) (ik p ρ)
  | not _ ih =>
    exact ⟨fun h ↦ ⟨p.property, fun q hq hqp hf ↦ h ⟨q, hq⟩ hqp ((ih ⟨q, hq⟩ ρ).mpr hf)⟩,
      fun h q hqp hf ↦ h.2 q.val q.property hqp ((ih q ρ).mp hf)⟩
  | ex _ ih =>
    constructor
    · intro h
      refine ⟨p.property, fun q hq hqp ↦ ?_⟩
      obtain ⟨r, hr, x, hf⟩ := h ⟨q, hq⟩ hqp
      refine ⟨r.val, r.property, hr, x.val, x.property.1, x.property.2, ?_⟩
      rw [← D.raw_cons]
      exact (ih r _).mp hf
    intro h q hqp
    obtain ⟨r, hr, hrq, x, hx, hH, hf⟩ := h.2 q.val q.property hqp
    refine ⟨⟨r, hr⟩, hrq, ⟨x, hx, hH⟩, (ih ⟨r, hr⟩ _).mpr ?_⟩
    exact (D.raw_cons ⟨x, hx, hH⟩ ρ).symm ▸ hf

end NameClass

end TopologyByExample.Forcing
