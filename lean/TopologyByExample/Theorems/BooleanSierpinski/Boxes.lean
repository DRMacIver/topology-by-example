/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BooleanSierpinski.Scale
import Mathlib.MeasureTheory.Covering.BesicovitchVectorSpace

/-!
# Density estimates for rectangles of measurable tests

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric MeasureTheory
open scoped ENNReal

namespace TopologyByExample.BooleanSierpinski

variable {n : ℕ}

private theorem volume_le {A : Type*} [MeasureSpace A] {U W : Set A}
    (h : volume (U \ W) = 0) (B : Set A) : volume (U ∩ B) ≤ volume (W ∩ B) := by
  calc
    volume (U ∩ B) ≤ volume ((U \ W) ∪ (W ∩ B)) :=
      measure_mono fun x hx ↦ (em (x ∈ W)).symm.imp (fun hn ↦ ⟨hx.1, hn⟩) (fun hw ↦ ⟨hw, hx.2⟩)
    _ ≤ volume (U \ W) + volume (W ∩ B) := measure_union_le _ _
    _ = volume (W ∩ B) := by rw [h, zero_add]

private theorem box_bound {x : Fin n → ℝ} {U : Fin n → Set ℝ} {W : Set (Fin n → ℝ)}
    (ha : volume (univ.pi U \ W) = 0) {ε : Fin n → ℝ≥0∞} {r : ℝ} (hr : 0 < r)
    (h : ∀ i, ε i ≤ fraction (U i) (x i) r) :
    (∏ i, ε i) ≤ fraction W x r := by
  have hm (i) : ε i * volume (closedBall (x i) r) ≤ volume (U i ∩ closedBall (x i) r) := by
    have ht := h i
    unfold fraction at ht
    rw [Real.volume_closedBall,
      ENNReal.le_div_iff_mul_le (.inl (by positivity)) (.inl ENNReal.ofReal_ne_top)] at ht
    rwa [Real.volume_closedBall]
  unfold fraction
  have hp : volume (closedBall x r) ≠ 0 := by
    rw [Real.volume_pi_closedBall x hr.le]
    positivity
  have hf : volume (closedBall x r) ≠ ∞ := by
    rw [Real.volume_pi_closedBall x hr.le]
    exact ENNReal.ofReal_ne_top
  rw [ENNReal.le_div_iff_mul_le (.inl hp) (.inl hf)]
  refine le_trans ?_ (volume_le ha _)
  rw [closedBall_pi _ hr.le, ← pi_inter_distrib, volume_pi_pi, volume_pi_pi,
    ← Finset.prod_mul_distrib]
  exact Finset.prod_le_prod fun i _ ↦ hm i

/-- At points where all the tests pass, the box they define occupies
a positive fraction of the cubes along the fixed ultrafilter of radii.
Containment in a larger measurable set modulo null sets is enough. -/
theorem positive_box {x : Fin n → ℝ} {U : Fin n → Set ℝ} {W : Set (Fin n → ℝ)}
    (ha : volume (univ.pi U \ W) = 0) (h : ∀ i, U i ∈ point (x i)) :
    ∃ ε : ℝ≥0∞, 0 < ε ∧ ∀ᶠ r in (scale : Filter ℝ), ε ≤ fraction W x r := by
  choose ε hε he using fun i ↦ positive_fraction (h i)
  refine ⟨∏ i, ε i, pos_iff_ne_zero.mpr (Finset.prod_ne_zero_iff.mpr fun i _ ↦ (hε i).ne'), ?_⟩
  filter_upwards [scale_pos, eventually_all.mpr he] with r hr hm
  exact box_bound ha hr hm

/-- Almost every tuple in a measurable box passes all its tests. -/
theorem ae_box {U : Fin n → Set ℝ} (h : ∀ i, MeasurableSet (U i)) :
    ∀ᵐ x : Fin n → ℝ ∂volume, x ∈ univ.pi U → ∀ i, U i ∈ point (x i) := by
  have hm (i : Fin n) : ∀ᵐ x : Fin n → ℝ ∂volume, x i ∈ U i → U i ∈ point (x i) :=
    (Measure.quasiMeasurePreserving_eval (fun _ : Fin n ↦ (volume : Measure ℝ)) i).ae (ae_mem (h i))
  filter_upwards [ae_all_iff.mpr hm] with x hx hU i
  exact hx i (hU i trivial)

/-- At almost every point, the positive-fraction condition for a
measurable set implies ordinary membership. -/
theorem ae_positive_mem {W : Set (Fin n → ℝ)} (hw : MeasurableSet W) :
    ∀ᵐ x ∂volume, (∃ ε : ℝ≥0∞, 0 < ε ∧
      ∀ᶠ r in (scale : Filter ℝ), ε ≤ fraction W x r) → x ∈ W := by
  filter_upwards [Besicovitch.ae_tendsto_measure_inter_div_of_measurableSet volume hw] with x hx h
  obtain ⟨ε, hε, he⟩ := h
  by_contra hn
  rw [indicator_of_notMem hn] at hx
  exact hε.not_ge (ge_of_tendsto (hx.mono_left scale_le) he)

end TopologyByExample.BooleanSierpinski
