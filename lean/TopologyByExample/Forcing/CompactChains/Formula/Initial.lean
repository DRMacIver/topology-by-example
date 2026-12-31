/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Formula.Choice
public import TopologyByExample.Forcing.CompactChains.Initial

/-!
# Choosing a copy of the preparatory forcing

The countable conditions, their comparison and the requirement that
an element be largest have uniform definitions from the point list
and the ultrafilter omitted by this list.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells.Formula

open TransitiveModel TreePoset FarRelationRows NamedOrder NoNewReals
open PointProduct.Single.Formula (Encoded encoded)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R X r : ZFSet.{u}}

theorem initial : Uniform.{u} fun V _ ρ ↦ Initial V (ρ 0) (ρ 1) (ρ 2) := by
  have h : Uniform.{u} fun V _ ρ ↦ PointList V (ρ 0) (ρ 1) ∧ FilterOn V (· ∈ ρ 2) ∧
      (∀ ξ ∈ aleph1In V, ∃ A ∈ realsIn V, In (ρ 1) ξ A ∧
        ∃ a ∈ realsIn V, a ∈ ρ 2 ∧ Far (ρ 0) A a) ∧ NoFree V (ρ 0) := by
    unfold FilterOn co In Far realsIn
    uform_auto [pointList, noFree]
  refine h.of_iff fun V _ ρ hρ ↦ ?_
  rw [filterOn_iff (fun _ h ↦ trans (hρ 2) h)]
  exact ⟨fun h ↦ ⟨h.1, hρ 2, h.2.1, h.2.2.1, h.2.2.2⟩,
    fun S ↦ ⟨S.points, S.ultra, S.away, S.noFree⟩⟩

/-- A possible largest element of the preparatory order. -/
@[expose] def Top (V : Set ZFSet.{u}) [TransitiveModel V] (R k z o : ZFSet.{u}) : Prop :=
  o ∈ closers V (aleph1In V) R k z ∧
    ∀ p ∈ closers V (aleph1In V) R k z, CloserLe V R k p o

theorem top : Uniform.{u} fun V _ ρ ↦ Top V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  have h : Uniform.{u} fun V _ ρ ↦
      (ρ 3 ⊆ aleph1In V ∧ IsCountableIn V (ρ 3) ∧ Adh V (ρ 0) (ρ 1) (ρ 3) (· ∈ ρ 2)) ∧
      ∀ p ∈ V, (p ⊆ aleph1In V ∧ IsCountableIn V p ∧ Adh V (ρ 0) (ρ 1) p (· ∈ ρ 2)) →
        CloserLe V (ρ 0) (ρ 1) p (ρ 3) := by
    unfold CloserLe Adh In Far realsIn
    uform_auto
  exact h.of_iff fun _ _ _ hρ ↦ by
    simp only [Top, mem_closers aleph1In_mem, hρ 3, true_and, and_imp]

/-- Conditions and comparison in the preparatory order. -/
@[expose] def ClosedOrder (V : Set ZFSet.{u}) [TransitiveModel V] (R k z P L : ZFSet.{u}) : Prop :=
  (∀ p ∈ V, p ∈ P ↔ p ∈ closers V (aleph1In V) R k z) ∧
  (∀ w ∈ V, w ∈ L ↔ ∃ q ∈ P, ∃ p ∈ P, w = ZFSet.pair q p ∧ CloserLe V R k q p)

theorem closedOrder : Uniform.{u} fun V _ ρ ↦ ClosedOrder V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  unfold ClosedOrder closers
  simp only [ZFSet.mem_sep]
  unfold ctbl CloserLe Adh In Far realsIn
  uform_auto

/-- A preparatory order with a specified list and omitted point. -/
@[expose] def FirstFor (V : Set ZFSet.{u}) [TransitiveModel V] (r R k z : ZFSet.{u}) : Prop :=
  Initial V R k z ∧ ∃ o ∈ V, Top V R k z o ∧
    Encodes V r (closers V (aleph1In V) R k z) (CloserLe V R k) o

theorem firstFor : Uniform.{u} fun V _ ρ ↦ FirstFor V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  have h : Uniform.{u} fun V _ ρ ↦
      Initial V (ρ 1) (ρ 2) (ρ 3) ∧ ∃ o ∈ V, Top V (ρ 1) (ρ 2) (ρ 3) o ∧
        ∃ P ∈ V, ∃ L ∈ V, ClosedOrder V (ρ 1) (ρ 2) (ρ 3) P L ∧
          ∃ κ ∈ V, ∃ s ∈ V, Encoded V P L o κ s (ρ 0) := by
    uform_auto [initial, top, closedOrder, encoded]
  exact h.of_iff fun _ _ _ _ ↦ by simp only [FirstFor, Encodes, ClosedOrder, and_assoc]

theorem firstFor_iff {k z : ZFSet.{u}} (hX : X ∈ V) (hr : r ∈ V) (ho : IsOrderOn X r) :
    FirstFor V r R k z ↔ ∃ A : Preparation (orderPoset hX hr ho),
      A.R = R ∧ A.k = k ∧ A.z = z := by
  constructor
  · rintro ⟨E, o, -, ⟨hm, ht⟩, h⟩
    have ht' (p) (hp : p ∈ E.poset.P) : E.poset.Le p o :=
      (descend_le E.points E.mem E.ultra).mpr ⟨hp, hm, ht p hp⟩
    obtain ⟨c⟩ := (encodes_iff hX hr ho (withTop E.poset hm ht')
      (E := CloserLe V R k) rfl).mp h
    exact ⟨⟨R, k, z, o, E, hm, ht', c⟩, rfl, rfl, rfl⟩
  · rintro ⟨A, rfl, rfl, rfl⟩
    exact ⟨A.start, A.o, trans A.start.poset.P_mem A.mem,
      ⟨A.mem, fun p hp ↦ (descend_le A.start.points A.start.mem A.start.ultra).mp
        (A.top p hp) |>.2.2⟩,
      (encodes_iff hX hr ho (withTop A.start.poset A.mem A.top) rfl).mpr ⟨A.coding⟩⟩

/-- A named order suitable for adding a sequence of levels. -/
@[expose] def First (V : Set ZFSet.{u}) [TransitiveModel V] (r R : ZFSet.{u}) : Prop :=
  ∃ k ∈ V, ∃ z ∈ V, FirstFor V r R k z

theorem first : Uniform.{u} fun V _ ρ ↦ First V (ρ 0) (ρ 1) := by
  unfold First
  uform_auto [firstFor]

theorem first_iff (hX : X ∈ V) (hr : r ∈ V) (ho : IsOrderOn X r) :
    First V r R ↔ ∃ A : Preparation (orderPoset hX hr ho), A.R = R := by
  constructor
  · rintro ⟨k, -, z, -, h⟩
    obtain ⟨A, hA, -⟩ := (firstFor_iff hX hr ho).mp h
    exact ⟨A, hA⟩
  · rintro ⟨A, rfl⟩
    exact ⟨_, A.start.points.filt_mem, _, A.start.mem,
      (firstFor_iff hX hr ho).mpr ⟨A, rfl, rfl, rfl⟩⟩

/-- The formula on order relations used for the preparatory stage. -/
def firstForm (V : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  Realize V first.{u}.choose ρ

theorem pure_firstForm : PureFormula firstForm.{u} :=
  ⟨first.{u}.choose, fun _ _ _ _ ↦ Iff.rfl⟩

theorem firstForm_iff (hr : r ∈ V) (hR : R ∈ V) :
    firstForm V (vars r R fun _ ↦ ∅) ↔ First V r R := by
  refine first.{u}.choose_spec V (vars r R fun _ ↦ ∅) ?_
  rintro (_ | _ | i)
  exacts [hr, hR, empty_mem V]

end TopologyByExample.Forcing.CompactPoints.Cells.Formula
