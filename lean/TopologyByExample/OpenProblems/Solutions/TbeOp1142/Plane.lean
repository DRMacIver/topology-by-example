/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
public import Mathlib.MeasureTheory.Measure.WithDensity
public import Mathlib.Dynamics.Ergodic.MeasurePreserving

/-!
# Pasting area-preserving changes of variables

A horizontal dilation lifts to an area-preserving map of the plane by the reciprocal vertical
dilation. Countably many changes of variables may be pasted on matching measurable partitions.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set MeasureTheory MeasureTheory.Measure

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1142

/-- The plane with its usual Lebesgue measure. -/
abbrev Plane := ℝ × ℝ

/-- A measurable automorphism of the plane preserving area. -/
structure Motion where
  /-- The underlying measurable bijection. -/
  e : Plane ≃ᵐ Plane
  /-- Invariance of Lebesgue measure. -/
  mp : MeasurePreserving e volume volume

/-- Horizontal affine rescaling with the area correction in the second coordinate. -/
def stretch (c d : ℝ) (hc : 0 < c) : Motion where
  e := {
    toFun := fun p ↦ (c * p.1 + d, c⁻¹ * p.2)
    invFun := fun p ↦ (c⁻¹ * (p.1 - d), c * p.2)
    left_inv := by rintro ⟨x, y⟩; simp [hc.ne']
    right_inv := by rintro ⟨x, y⟩; simp [hc.ne']
    measurable_toFun := by
      change Measurable (fun p : Plane ↦ (c * p.1 + d, c⁻¹ * p.2))
      fun_prop
    measurable_invFun := by
      change Measurable (fun p : Plane ↦ (c⁻¹ * (p.1 - d), c * p.2))
      fun_prop }
  mp := by
    have h : MeasurePreserving (Prod.map (c * ·) (c⁻¹ * ·) : Plane → Plane) volume volume := by
      refine ⟨by fun_prop, ?_⟩
      rw [Measure.volume_eq_prod, ← map_prod_map _ _ (measurable_const_mul c)
        (measurable_const_mul c⁻¹), Real.map_volume_mul_left hc.ne',
        Real.map_volume_mul_left (inv_ne_zero hc.ne'), prod_smul_left, prod_smul_right,
        smul_smul, ← ENNReal.ofReal_mul (abs_nonneg _)]
      simp [hc.ne']
    exact ((measurePreserving_add_right (volume : Measure ℝ) d).prod
      (MeasurePreserving.id (volume : Measure ℝ))).comp h

private theorem piece_formula {ι : Type*} (i : Plane → ι) (f : ι → Plane → Plane)
    (s : Set Plane) :
    (fun x ↦ f (i x) x) ⁻¹' s = ⋃ k, i ⁻¹' {k} ∩ f k ⁻¹' s := by
  ext x
  simp only [mem_preimage, mem_iUnion, mem_inter_iff, mem_singleton_iff]
  exact ⟨fun h ↦ ⟨i x, rfl, h⟩, fun ⟨_, rfl, h⟩ ↦ h⟩

private theorem measurable_choose_piece {ι : Type*} [Countable ι] (i : Plane → ι)
    (hi : ∀ k, MeasurableSet (i ⁻¹' {k})) (f : ι → Plane → Plane)
    (hf : ∀ k, Measurable (f k)) : Measurable fun x ↦ f (i x) x := by
  intro s hs
  rw [piece_formula]
  exact MeasurableSet.iUnion fun k ↦ (hi k).inter (hf k hs)

private theorem split_measure {ι : Type*} [Countable ι] (i : Plane → ι)
    (hi : ∀ k, MeasurableSet (i ⁻¹' {k})) {s : Set Plane} (hs : MeasurableSet s) :
    volume s = ∑' k, volume (i ⁻¹' {k} ∩ s) := by
  have he : s = ⋃ k, i ⁻¹' {k} ∩ s := by ext x; simp
  conv_lhs => rw [he]
  apply measure_iUnion _ fun k ↦ (hi k).inter hs
  intro k l h
  exact disjoint_left.mpr fun _ hx hy ↦ h (hx.1.symm.trans hy.1)

/-- Glue global motions along countable measurable partitions if each motion takes its source
piece exactly onto the corresponding target piece. -/
def paste {ι : Type*} [Countable ι] (i j : Plane → ι)
    (hi : ∀ k, MeasurableSet (i ⁻¹' {k})) (hj : ∀ k, MeasurableSet (j ⁻¹' {k}))
    (f : ι → Motion) (matchPiece : ∀ k x, i x = k ↔ j ((f k).e x) = k) : Motion where
  e := {
    toFun := fun x ↦ (f (i x)).e x
    invFun := fun y ↦ (f (j y)).e.symm y
    left_inv := by
      intro x
      dsimp only
      rw [(matchPiece (i x) x).mp rfl]
      exact MeasurableEquiv.symm_apply_apply _ _
    right_inv := by
      intro y
      have h : i ((f (j y)).e.symm y) = j y := (matchPiece _ _).mpr (by simp)
      dsimp only
      rw [h]
      exact MeasurableEquiv.apply_symm_apply _ _
    measurable_toFun := by
      exact measurable_choose_piece i hi (fun k ↦ (f k).e) fun k ↦ (f k).e.measurable
    measurable_invFun := by
      exact measurable_choose_piece j hj (fun k ↦ (f k).e.symm) fun k ↦ (f k).e.symm.measurable }
  mp := by
    let g x := (f (i x)).e x
    have hg : Measurable g := measurable_choose_piece i hi _ fun k ↦ (f k).e.measurable
    refine ⟨hg, ?_⟩
    change Measure.map g volume = volume
    ext s hs
    rw [Measure.map_apply hg hs, split_measure i hi (hg hs), split_measure j hj hs]
    apply tsum_congr
    intro k
    rw [← (f k).mp.measure_preimage ((hj k).inter hs).nullMeasurableSet]
    congr 1
    ext x
    change (i x = k ∧ g x ∈ s) ↔ j ((f k).e x) = k ∧ (f k).e x ∈ s
    constructor
    · rintro ⟨hx, h⟩
      exact ⟨(matchPiece _ _).mp hx, by simpa [g, hx] using h⟩
    · rintro ⟨hx, h⟩
      have hi' := (matchPiece _ _).mpr hx
      exact ⟨hi', by simpa [g, hi'] using h⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1142
