/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.MeasureTheory.Measure.Haar.Basic
public import Mathlib.MeasureTheory.Group.Circle
public import Mathlib.MeasureTheory.Group.Integral
public import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap

/-!
# Averages over the circle with continuous parameters

Use the invariant probability measure on the circle. Continuity of the
average only needs compactness in the integration variable, with no
countability condition on the parameter space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

namespace CircleMean

open MeasureTheory

/-- The rotation-invariant probability measure. -/
abbrev μ : Measure Circle :=
  Measure.haarMeasure (⟨⟨univ, isCompact_univ⟩, by simp⟩ : PositiveCompacts Circle)

instance : IsProbabilityMeasure μ := ⟨Measure.haarMeasure_self⟩

variable {V : Type} [NormedAddCommGroup V]

theorem integrable {f : Circle → V} (h : Continuous f) : Integrable f μ :=
  h.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)

variable [NormedSpace ℝ V]

theorem bound {f : Circle → V} {C : ℝ} (h : ∀ w, ‖f w‖ ≤ C) :
    ‖∫ w, f w ∂μ‖ ≤ C := by
  simpa using norm_integral_le_of_norm_le_const (μ := μ) (f := f) (C := C)
    (Eventually.of_forall h)

/-- Integrate a continuous family over the fixed compact circle. -/
theorem continuous_mean {X : Type} [TopologicalSpace X] {f : X → Circle → V}
    (h : Continuous (uncurry f)) : Continuous (fun x ↦ ∫ w, f x w ∂μ) := by
  have hf (x) : Continuous (f x) := h.comp (continuous_const.prodMk continuous_id)
  apply continuous_iff_continuousAt.mpr
  intro x
  refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  let U := {p : X × Circle | ‖f p.1 p.2 - f x p.2‖ < ε / 2}
  have ho : IsOpen U := isOpen_lt (h.sub ((hf x).comp continuous_snd)).norm continuous_const
  have hs : ({x} : Set X) ×ˢ univ ⊆ U := by
    rintro ⟨y, z⟩ ⟨(rfl : y = x), -⟩
    exact show ‖f y z - f y z‖ < ε / 2 from by rw [sub_self, norm_zero]; exact half_pos hε
  obtain ⟨W, _, hw, -, hx, hv, e⟩ :=
    generalized_tube_lemma isCompact_singleton isCompact_univ ho hs
  filter_upwards [hw.mem_nhds (singleton_subset_iff.mp hx)] with y hy
  rw [dist_eq_norm_sub, ← integral_sub (integrable (hf y)) (integrable (hf x))]
  exact (bound (C := ε/2) fun w ↦ (show ‖f y w - f x w‖ < ε / 2 from
    e (show (y, w) ∈ W ×ˢ _ from ⟨hy, hv (mem_univ _)⟩)).le).trans_lt (half_lt_self hε)

end CircleMean

end TopologyByExample.MaltsevCompact.K
