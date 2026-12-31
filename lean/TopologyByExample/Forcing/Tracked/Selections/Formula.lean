/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Formula.Initial
public import TopologyByExample.Forcing.Tracked.Selections.Guard

/-!
# Coding the preparatory order with a constraint on the omitted point

The order and the constraint must use the same list and the same
omitted point. The additional parameter of the choice formula is
the fixed family of basic open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked.Selections

open TransitiveModel TreePoset FarRelationRows NamedOrder NoNewReals CompactPoints.Cells

variable {V : Set ZFSet.{u}} [TransitiveModel V] {B R X r : ZFSet.{u}}

theorem uniform_guard : Uniform.{u} fun V _ ρ ↦ Guard V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  unfold Guard Refines Covers In Far realsIn
  uform_auto

/-- A preparatory order with the countable refinement property. -/
@[expose] def First (V : Set ZFSet.{u}) [TransitiveModel V] (B r R : ZFSet.{u}) : Prop :=
  ∃ k ∈ V, ∃ z ∈ V, Formula.FirstFor V r R k z ∧ Guard V B R k z

theorem first : Uniform.{u} fun V _ ρ ↦ First V (ρ 2) (ρ 0) (ρ 1) := by
  unfold First
  uform_auto [Formula.firstFor, uniform_guard]

theorem first_iff (hX : X ∈ V) (hr : r ∈ V) (ho : IsOrderOn X r) :
    First V B r R ↔ ∃ A : Preparation (orderPoset hX hr ho),
      A.R = R ∧ Guard V B A.R A.k A.z := by
  constructor
  · rintro ⟨k, -, z, -, h, g⟩
    obtain ⟨A, rfl, rfl, rfl⟩ := (Formula.firstFor_iff hX hr ho).mp h
    exact ⟨A, rfl, g⟩
  · rintro ⟨A, rfl, g⟩
    exact ⟨_, A.start.points.filt_mem, _, A.start.mem,
      (Formula.firstFor_iff hX hr ho).mpr ⟨A, rfl, rfl, rfl⟩, g⟩

/-- The choice formula for the preparatory stages. -/
def form (V : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  Realize V first.{u}.choose ρ

theorem pure_form : PureFormula form.{u} :=
  ⟨first.{u}.choose, fun _ _ _ _ ↦ Iff.rfl⟩

theorem form_iff (hr : r ∈ V) (hR : R ∈ V) (hB : B ∈ V) :
    form V (vars r R fun _ ↦ B) ↔ First V B r R := by
  refine first.{u}.choose_spec V (vars r R fun _ ↦ B) ?_
  rintro (_ | _ | i)
  exacts [hr, hR, hB]

end TopologyByExample.Forcing.Tracked.Selections
