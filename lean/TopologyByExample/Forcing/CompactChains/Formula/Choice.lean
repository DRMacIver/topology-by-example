/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Formula.Order
public import TopologyByExample.Forcing.PointChains.Formula.Coded
public import TopologyByExample.Forcing.PointChains.Formula.Coding

/-!
# Choosing a copy of the point order

The argument of the choice formula is the relation of being far.
Whenever there is a presentation on the prescribed ambient set, the
choice gives an order whose generic extension has a free sequence for
this relation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells.Formula

open TransitiveModel TreePoset FarRelationRows NamedOrder NoNewReals
open PointProduct.Single.Formula (Encoded encoded encoded_iff)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R X r : ZFSet.{u}}

/-- A listing of the forcing with conditions in U, comparison E and largest element o. -/
@[expose] def Encodes (V : Set ZFSet.{u}) (r U : ZFSet.{u})
    (E : ZFSet.{u} → ZFSet.{u} → Prop) (o : ZFSet.{u}) : Prop :=
  ∃ P ∈ V, ∃ L ∈ V, (∀ p ∈ V, p ∈ P ↔ p ∈ U) ∧
    (∀ z ∈ V, z ∈ L ↔ ∃ q ∈ P, ∃ p ∈ P, z = ZFSet.pair q p ∧ E q p) ∧
    ∃ κ ∈ V, ∃ s ∈ V, Encoded V P L o κ s r

theorem encodes_iff (hX : X ∈ V) (hr : r ∈ V) (ho : IsOrderOn X r)
    (Q : ForcingPoset V) {E : ZFSet.{u} → ZFSet.{u} → Prop}
    (hle : Q.le = ZFSet.pairSep E Q.P Q.P) :
    Encodes V r Q.P E Q.one ↔ Nonempty (Coding (orderPoset hX hr ho) Q) := by
  rw [Coding.nonempty_iff]
  constructor
  · rintro ⟨P, hP, L, hL, hp, hl, κ, hκ, s, hs, h⟩
    obtain rfl : P = Q.P := ZFSet.ext fun p ↦
      ⟨fun h ↦ (hp _ (trans hP h)).mp h, fun h ↦ (hp _ (trans Q.P_mem h)).mpr h⟩
    have hm := Q.le_mem
    obtain rfl : L = Q.le := by
      rw [hle] at hm ⊢
      exact ZFSet.ext fun z ↦ ⟨fun h ↦ ZFSet.mem_pairSep.mpr ((hl z (trans hL h)).mp h),
        fun h ↦ (hl z (trans hm h)).mpr (ZFSet.mem_pairSep.mp h)⟩
    exact ⟨κ, hκ, s, hs, (encoded_iff hκ hs hr).mp h⟩
  · rintro ⟨κ, hκ, s, hs, h⟩
    exact ⟨_, Q.P_mem, _, Q.le_mem, fun _ _ ↦ Iff.rfl, fun _ _ ↦ by rw [hle, ZFSet.mem_pairSep],
      κ, hκ, s, hs, (encoded_iff hκ hs hr).mpr h⟩

/-- The order is a copy of the point forcing at some prepared list. -/
@[expose] def Selected (V : Set ZFSet.{u}) [TransitiveModel V] (r R : ZFSet.{u}) : Prop :=
  ∃ k ∈ V, ∃ I ∈ V, Prepared V R k I ∧
    Encodes V r (CompactPoints.conds V R k I) (CompactPoints.CondLe k I) (cond V R k I ∅ ∅ ∅)

/-- The three sets specifying the original point order. -/
@[expose] def Raw (V : Set ZFSet.{u}) [TransitiveModel V] (R k I P L o : ZFSet.{u}) : Prop :=
  (∀ p ∈ V, p ∈ P ↔ p ∈ CompactPoints.conds V R k I) ∧
  (∀ z ∈ V, z ∈ L ↔ ∃ q ∈ P, ∃ p ∈ P, z = ZFSet.pair q p ∧ CompactPoints.CondLe k I q p) ∧
  o = cond V R k I ∅ ∅ ∅

theorem raw : Uniform.{u} fun V _ ρ ↦ Raw V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) := by
  unfold Raw FarRelationRows.cond pars realsIn
  uform_auto [conditions, comparison]

theorem selected : Uniform.{u} fun V _ ρ ↦ Selected V (ρ 0) (ρ 1) := by
  have h : Uniform.{u} fun V _ ρ ↦
      ∃ k ∈ V, ∃ I ∈ V, Prepared V (ρ 1) k I ∧ ∃ P ∈ V, ∃ L ∈ V, ∃ o ∈ V,
        Raw V (ρ 1) k I P L o ∧ ∃ κ ∈ V, ∃ s ∈ V, Encoded V P L o κ s (ρ 0) := by
    uform_auto [prepared, raw, encoded]
  refine h.of_iff fun _ _ _ _ ↦ ⟨?_, ?_⟩
  · rintro ⟨k, hk, I, hI, E, P, hP, L, hL, o, -, ⟨h₁, h₂, rfl⟩, h⟩
    exact ⟨k, hk, I, hI, E, P, hP, L, hL, h₁, h₂, h⟩
  · rintro ⟨k, hk, I, hI, E, P, hP, L, hL, h₁, h₂, h⟩
    exact ⟨k, hk, I, hI, E, P, hP, L, hL, _, E.setting.poset.one_mem, ⟨h₁, h₂, rfl⟩, h⟩

theorem selected_iff (hX : X ∈ V) (hr : r ∈ V) (ho : IsOrderOn X r) :
    Selected V r R ↔ ∃ A : Presentation (orderPoset hX hr ho), A.R = R := by
  constructor
  · rintro ⟨k, -, I, -, E, h⟩
    obtain ⟨c⟩ := (encodes_iff hX hr ho E.setting.poset
      (E := CompactPoints.CondLe k I) rfl).mp h
    exact ⟨⟨R, k, I, E, c⟩, rfl⟩
  · rintro ⟨A, rfl⟩
    exact ⟨_, A.S.filt_mem, _, A.S.seq_mem, A.ready,
      (encodes_iff hX hr ho A.S.poset rfl).mpr ⟨A.coding⟩⟩

/-- The formula on order relations used for the point stage. -/
def form (V : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  Realize V selected.{u}.choose ρ

theorem pure_form : PureFormula form.{u} :=
  ⟨selected.{u}.choose, fun _ _ _ _ ↦ Iff.rfl⟩

theorem form_iff (hr : r ∈ V) (hR : R ∈ V) :
    form V (vars r R fun _ ↦ ∅) ↔ Selected V r R := by
  refine selected.{u}.choose_spec V (vars r R fun _ ↦ ∅) ?_
  rintro (_ | _ | i)
  exacts [hr, hR, empty_mem V]

end TopologyByExample.Forcing.CompactPoints.Cells.Formula
