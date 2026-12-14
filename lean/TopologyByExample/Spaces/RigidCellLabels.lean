/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.SetTheory.Ordinal.FixedPoint

/-!
# Cardinal labels for cells

We choose an infinite set large enough to label all its elements by distinct cardinals
strictly between the cardinality of the power set of the reals and that of the set itself.
An ordinal fixed point supplies enough labels. At each level we can use the same index set
for the cells and for the points in their interiors, and partition the next level of cells
into families of the prescribed cardinalities.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public noncomputable section

open Ordinal Cardinal Metric
open scoped Cardinal Ordinal

namespace TopologyByExample.RigidCellLabels

/-- The initial ordinal used to place all labels above the specified bound. -/
@[expose] def start : Ordinal.{0} := ((2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ 𝔠)).ord

/-- A fixed point of the shifted enumeration of infinite initial ordinals. -/
@[expose] def bound : Ordinal.{0} := nfp (fun α ↦ omega (start + α)) 0

private theorem card_bound : bound.card = ℵ_ (start + bound) := by
  have h : omega (start + bound) = bound :=
    nfp_fp (isNormal_omega.comp (isNormal_add_right start)) 0
  exact (congrArg Ordinal.card h).symm.trans (card_omega _)

/-- The common index set of the levels. -/
def CellIndex := bound.ToType

private theorem large (α : Ordinal.{0}) : 2 ^ 𝔠 < ℵ_ (start + α) :=
  (cantor (2 ^ 𝔠)).trans_le <|
    (le_aleph_ord _).trans (aleph.monotone (le_add_right (le_refl start)))

/-- The set of indices has cardinality strictly greater than the power set of the reals. -/
theorem large_index : 2 ^ 𝔠 < #CellIndex := by
  unfold CellIndex
  rw [mk_toType, card_bound]
  exact large _

private theorem infinite_size : ℵ₀ ≤ #CellIndex :=
  aleph0_le_continuum.trans ((cantor _).trans large_index).le

/-- A distinguished index. -/
def a₀ : CellIndex := Classical.choice (mk_ne_zero_iff.mp (aleph0_pos.trans_le infinite_size).ne')

private def index : ℕ × CellIndex ≃ CellIndex := by
  refine Classical.choice (Cardinal.eq.mp ?_)
  rw [mk_prod, Cardinal.lift_id, Cardinal.lift_id, mk_nat]
  exact mul_eq_right infinite_size infinite_size aleph0_pos.ne'

/-- The number of cells to attach at each point. -/
def label (p : ℕ × CellIndex) : Cardinal.{0} :=
  ℵ_ (start + typein (α := bound.ToType) (· < ·) (index p))

/-- The number of incident cells uniquely identifies a point. -/
theorem label_injective : Function.Injective label :=
  aleph.injective.comp ((isNormal_add_right start).strictMono.injective.comp
    ((typein_injective (α := bound.ToType) (· < ·)).comp index.injective))

/-- Each label is larger than the power set of the reals. -/
theorem large_label (p : ℕ × CellIndex) : 2 ^ 𝔠 < label p := large _

/-- Even the smallest label dominates the continuum. -/
theorem continuum_le_label (p : ℕ × CellIndex) : 𝔠 ≤ label p :=
  ((cantor 𝔠).trans (large_label p)).le

private theorem upper (p : ℕ × CellIndex) : label p < #CellIndex := by
  unfold CellIndex
  rw [mk_toType, card_bound]
  exact aleph.strictMono ((isNormal_add_right start).strictMono (typein_lt_self (index p)))

private theorem ball_size (n : ℕ) : #↥(ball (0 : Fin n → ℝ) 1) ≤ 𝔠 := by
  refine (mk_subtype_le _).trans ?_
  rw [mk_arrow, Cardinal.lift_id, Cardinal.lift_id, mk_real]
  exact (power_le_power_left continuum_pos.ne' (mk_le_aleph0_iff.mpr inferInstance)).trans
    continuum_power_aleph0.le

/-- The points of a level can be indexed by its cells and coordinates in the open ball. -/
def levelEquiv (n : ℕ) : (CellIndex × ↥(ball (0 : Fin n → ℝ) 1)) ≃ CellIndex := by
  refine Classical.choice (Cardinal.eq.mp ?_)
  rw [mk_prod, Cardinal.lift_id, Cardinal.lift_id]
  apply mul_eq_left infinite_size ((ball_size n).trans ((cantor _).trans large_index).le)
  exact mk_ne_zero_iff.mpr ⟨⟨0, mem_ball_self zero_lt_one⟩⟩

/-- At each level the cells above a point can be enumerated by the point's label. -/
def fiberEquiv (n : ℕ) : CellIndex ≃ Σ a : CellIndex, (label (n, a)).out := by
  refine Classical.choice (Cardinal.eq.mp ?_)
  apply le_antisymm
  · have hn (a : CellIndex) : Nonempty (label (n, a)).out := by
      rw [← mk_ne_zero_iff, mk_out]
      exact (continuum_pos.trans_le (continuum_le_label _)).ne'
    exact mk_le_of_injective (f := fun a ↦ ⟨a, Classical.choice (hn a)⟩)
      (fun _ _ h ↦ congrArg Sigma.fst h)
  · rw [mk_sigma]
    simp only [mk_out]
    refine (sum_le_sum _ (fun _ ↦ #CellIndex) fun a ↦ (upper (n, a)).le).trans ?_
    rw [sum_const, Cardinal.lift_id, mul_eq_self infinite_size]

end TopologyByExample.RigidCellLabels
