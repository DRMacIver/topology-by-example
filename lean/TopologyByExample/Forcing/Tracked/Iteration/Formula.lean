/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Formula.Choice
public import TopologyByExample.Forcing.Tracked.Joint

/-!
# A point order satisfying the joint closure condition

At a point stage we choose a coded presentation for the listed relation.
In addition to the usual requirements on its list and levels, we require
joint closure with the given space. The five fixed sets describing the
space are parameters of the formula used throughout the iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked.Schedule

open TransitiveModel NamedOrder TreePoset CompactPoints.Cells CompactPoints.Cells.Formula
open PointProduct.Single.Formula (Encoded encoded)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}} {r R X : ZFSet.{u}}

/-- A point order with closure in the product. -/
@[expose] def Selected (V : Set ZFSet.{u}) [TransitiveModel V] (T : Space.{u})
    (r R : ZFSet.{u}) : Prop :=
  ∃ k ∈ V, ∃ I ∈ V, Prepared V R k I ∧ Joint V T R k I ∧
    Encodes V r (CompactPoints.conds V R k I) (CompactPoints.CondLe k I)
      (FarRelationRows.cond V R k I ∅ ∅ ∅)

private abbrev Test (V : Set ZFSet.{u}) [TransitiveModel V] (R k I K X Z B t : ZFSet.{u}) :
    Prop :=
  Joint V ⟨K, X, Z, B, t⟩ R k I

private theorem test : Uniform.{u} fun V _ ρ ↦
    Test V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) :=
  uniform_joint

theorem selected : Uniform.{u} fun V _ ρ ↦
    Selected V ⟨ρ 2, ρ 3, ρ 4, ρ 5, ρ 6⟩ (ρ 0) (ρ 1) := by
  have h : Uniform.{u} fun V _ ρ ↦
      ∃ k ∈ V, ∃ I ∈ V, Prepared V (ρ 1) k I ∧
        Test V (ρ 1) k I (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) ∧ ∃ P ∈ V, ∃ L ∈ V, ∃ o ∈ V,
          Raw V (ρ 1) k I P L o ∧ ∃ κ ∈ V, ∃ s ∈ V, Encoded V P L o κ s (ρ 0) := by
    uform_auto [prepared, test, raw, encoded]
  refine h.of_iff fun _ _ _ _ ↦ ⟨?_, ?_⟩
  · rintro ⟨k, hk, I, hI, E, J, P, hP, L, hL, o, -, ⟨h₁, h₂, rfl⟩, h⟩
    exact ⟨k, hk, I, hI, E, J, P, hP, L, hL, h₁, h₂, h⟩
  · rintro ⟨k, hk, I, hI, E, J, P, hP, L, hL, h₁, h₂, h⟩
    exact ⟨k, hk, I, hI, E, J, P, hP, L, hL, _, E.setting.poset.one_mem, ⟨h₁, h₂, rfl⟩, h⟩

theorem selected_iff (hX : X ∈ V) (hr : r ∈ V) (ho : IsOrderOn X r) :
    Selected V T r R ↔ ∃ A : Presentation (orderPoset hX hr ho),
      A.R = R ∧ Joint V T A.R A.k A.I := by
  constructor
  · rintro ⟨k, -, I, -, E, J, h⟩
    obtain ⟨c⟩ := (encodes_iff hX hr ho E.setting.poset
      (E := CompactPoints.CondLe k I) rfl).mp h
    exact ⟨⟨R, k, I, E, c⟩, rfl, J⟩
  · rintro ⟨A, rfl, J⟩
    exact ⟨_, A.S.filt_mem, _, A.S.seq_mem, A.ready, J,
      (encodes_iff hX hr ho A.S.poset rfl).mpr ⟨A.coding⟩⟩

/-- Fixed parameters of the order predicate. -/
@[expose] def params (T : Space.{u}) : ℕ → ZFSet.{u} :=
  envCons T.K <| envCons T.X <| envCons T.R <| envCons T.B fun _ ↦ T.tails

omit [TransitiveModel V] in
theorem params_mem (hT : T.Internal V) : ∀ n, params T n ∈ V := by
  rintro (_ | _ | _ | _ | n)
  exacts [hT.k_mem, hT.x_mem, hT.r_mem, hT.b_mem, hT.tails_mem]

/-- The formula used when choosing the coded relation. -/
@[expose] def form (V : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  Realize V selected.{u}.choose ρ

theorem pure_form : PureFormula form.{u} :=
  ⟨selected.{u}.choose, fun _ _ _ _ ↦ Iff.rfl⟩

theorem form_iff (hr : r ∈ V) (hR : R ∈ V) (hp : ∀ n, params T n ∈ V) :
    form V (vars r R (params T)) ↔ Selected V T r R := by
  refine selected.{u}.choose_spec V (vars r R (params T)) ?_
  rintro (_ | _ | i)
  exacts [hr, hR, hp i]

end TopologyByExample.Forcing.Tracked.Schedule
