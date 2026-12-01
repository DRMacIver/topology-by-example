/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinProfileBasic

/-!
# A dense-in-itself subset of Rudin's space

Consider points taking the value `ω₁ * ω₁` at infinitely many coordinates.
This subset is nonempty. In any basic neighbourhood, one of those coordinates
can be lowered to an ordinal of cofinality `ω₁`; infinitely many distinguished
coordinates remain, so the new point still belongs to the subset.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- A convenient limit of ordinals of cofinality `ω₁`. -/
def squareOmegaOne : Ordinal.{0} := ω₁ * ω₁

/-- This ordinal has cofinality `ℵ₁`. -/
theorem cof_squareOmegaOne : squareOmegaOne.cof = ℵ₁ := by
  rw [squareOmegaOne, Ordinal.cof_mul (Ordinal.omega_pos _).ne'
    (Cardinal.isSuccLimit_omega 1).isSuccPrelimit, Cardinal.cof_omega_one]

/-- It fits strictly below the second initial ordinal. -/
theorem squareOmegaOne_lt_omegaTwo : squareOmegaOne < Ordinal.omega 2 :=
  Ordinal.isPrincipal_mul_omega 2
    (Ordinal.omega_strictMono (by norm_num)) (Ordinal.omega_strictMono (by norm_num))

/-- Values of cofinality `ℵ₁` approach this ordinal from below. -/
theorem exists_cofinality_one_below_square {a : Ordinal.{0}} (ha : a < squareOmegaOne) :
    ∃ b : Ordinal.{0}, a < b ∧ b < squareOmegaOne ∧ b.cof = ℵ₁ := by
  obtain ⟨c, hc, hac⟩ :=
    ((Ordinal.isNormal_mul_right (Ordinal.omega_pos 1)).lt_iff_exists_lt
      (Cardinal.isSuccLimit_omega 1)).1 ha
  refine ⟨inflate c, hac.trans_le (mul_le_mul_right le_self_add ω₁), ?_, cof_inflate c⟩
  exact mul_lt_mul_of_pos_left ((Cardinal.isSuccLimit_omega 1).add_one_lt hc)
    (Ordinal.omega_pos _)

/-- A point taking the distinguished value at every coordinate except the first. -/
def squareTailPoint : Space where
  coord
    | 0 => constantOmegaOne.coord 0
    | n + 1 => coordinate (n + 1) squareOmegaOne
        (squareOmegaOne_lt_omegaTwo.le.trans (Ordinal.omega.monotone (by norm_cast; omega)))
  cofinalities := by
    refine ⟨2, fun n ↦ ?_⟩
    cases n <;> simp only [constantOmegaOne, ordinal_coordinate, Cardinal.cof_omega_one,
      cof_squareOmegaOne]
    all_goals exact ⟨Cardinal.aleph0_lt_aleph_one, Cardinal.aleph.strictMono (by norm_num)⟩

/-- Points with infinitely many distinguished coordinates. -/
def infiniteSquareCoordinates : Set Space :=
  {x | {n : ℕ | 0 < n ∧ ordinal (x.coord n) = squareOmegaOne}.Infinite}

/-- The subset has a point. -/
theorem infiniteSquareCoordinates_nonempty : infiniteSquareCoordinates.Nonempty := by
  refine ⟨squareTailPoint, ?_⟩
  have he : {n : ℕ | 0 < n ∧ ordinal (squareTailPoint.coord n) = squareOmegaOne} = Ioi 0 := by
    ext n
    cases n <;> simp [squareTailPoint]
  change {n : ℕ | 0 < n ∧ ordinal (squareTailPoint.coord n) = squareOmegaOne}.Infinite
  rw [he]
  apply (infinite_range_of_injective Nat.succ_injective).mono
  rintro _ ⟨n, rfl⟩
  exact Nat.succ_pos n

/-- Every neighbourhood of a point in this subset contains a different point of it. -/
theorem preperfect_infiniteSquareCoordinates : Preperfect infiniteSquareCoordinates := by
  rw [preperfect_iff_nhds]
  intro x hx U hU
  obtain ⟨V, hVU, hVo, hxV⟩ := mem_nhds_iff.1 hU
  obtain ⟨lower, hxl, hbox⟩ := exists_box_self_subset hVo hxV
  obtain ⟨n, hn, hxn⟩ := hx.nonempty
  have hln : ordinal (lower n) < squareOmegaOne := by
    rw [← hxn]
    exact ordinal_lt_ordinal.2 ((hxl n).1)
  obtain ⟨b, hlb, hbq, hbc⟩ := exists_cofinality_one_below_square hln
  let c : Coordinate n := coordinate n b ((hbq.le.trans hxn.ge).trans (ordinal_le _))
  have hc : ℵ₀ < (ordinal c).cof := by
    rw [show ordinal c = b from ordinal_coordinate _ _ _, hbc]
    exact Cardinal.aleph0_lt_aleph_one
  let y := replaceCoordinate x n c hc
  have hyn : ordinal (y.coord n) = b := by
    simp only [y, replaceCoordinate, Function.update_self]
    exact ordinal_coordinate _ _ _
  have hybox : y ∈ box lower x.coord := by
    intro k
    by_cases hkn : k = n
    · subst k
      constructor
      · exact ordinal_lt_ordinal.1 (hyn ▸ hlb)
      · exact ordinal_le_ordinal.1 (hyn ▸ hbq.le.trans hxn.ge)
    · simpa only [y, replaceCoordinate, Function.update_of_ne hkn] using hxl k
  refine ⟨y, ⟨hVU (hbox hybox), ?_⟩, ?_⟩
  · apply (hx.sdiff (finite_singleton n)).mono
    intro k hk
    have hkn : k ≠ n := by simpa using hk.2
    exact ⟨hk.1.1, by simpa only [y, replaceCoordinate, Function.update_of_ne hkn] using hk.1.2⟩
  · intro he
    have hb : b = squareOmegaOne := by rw [← hyn, he, hxn]
    exact hbq.ne hb

/-- Rudin's space is not scattered. -/
theorem not_scatteredSpace : ¬ScatteredSpace Space := by
  intro h
  let := h
  have he := ScatteredSpace.eq_empty_of_preperfect infiniteSquareCoordinates
    preperfect_infiniteSquareCoordinates
  exact infiniteSquareCoordinates_nonempty.ne_empty he

end TopologyByExample.RudinDowker
