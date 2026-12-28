/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Factorization.Relation
public import TopologyByExample.Forcing.Boolean.CheckTerm

/-!
# Specifying a relation name inside a formula

A ground relation between conditions and labels is a name for the
labels hit by the generic filter. Its name can be specified in an
earlier model, even if the carrier and the top condition vary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open TransitiveModel

open TreePoset CaptureFormula

/-- A formula for the name, with no hypotheses on the parameters. -/
def RelationCode (V : Set ZFSet.{u}) (o A X R a : ZFSet.{u}) : Prop :=
  ∀ z ∈ V, z ∈ a ↔ ∃ p ∈ A, ∃ x ∈ X, z = ZFSet.pair (check o x) p ∧ ZFSet.pair p x ∈ R

theorem uniform_relationCode : Uniform.{u} fun V _ ρ ↦
    RelationCode V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  unfold RelationCode
  uform_auto [Term.checkName]

variable {V : Set ZFSet.{u}} [TransitiveModel V] (P : ForcingPoset V) {X R a : ZFSet.{u}}

theorem relationCode_iff (ha : a ∈ V) (hx : X ∈ V) (hr : R ∈ V) :
    RelationCode V P.one P.P X R a ↔ a = P.relationName X R := by
  have h (z) : z ∈ P.relationName X R ↔ ∃ p ∈ P.P, ∃ x ∈ X,
      z = ZFSet.pair (check P.one x) p ∧ ZFSet.pair p x ∈ R := by
    rw [relationName, ZFSet.mem_pairSep]
    constructor
    · rintro ⟨_, _, p, hp, rfl, x, hx, rfl, hu⟩
      exact ⟨p, hp, x, hx, rfl, hu⟩
    rintro ⟨p, hp, x, hx, rfl, hu⟩
    exact ⟨_, mem_dom_check_iff.mpr ⟨x, hx, rfl⟩, p, hp, rfl, x, hx, rfl, hu⟩
  refine ⟨fun he ↦ ZFSet.ext fun z ↦ ?_, fun e z _ ↦ e ▸ h z⟩
  exact ⟨fun hz ↦ (h z).mpr ((he z (trans ha hz)).mp hz),
    fun hz ↦ (he z (trans (P.relationName_mem hx hr) hz)).mpr ((h z).mp hz)⟩

end TopologyByExample.Forcing.ForcingPoset
