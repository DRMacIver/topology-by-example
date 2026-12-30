/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
public import Mathlib.Order.Filter.Ultrafilter.Basic
import Mathlib.MeasureTheory.Covering.BesicovitchVectorSpace

/-!
# Using the same infinitesimal radii in all coordinates

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric MeasureTheory
open scoped ENNReal

namespace TopologyByExample.BooleanSierpinski

/-- A fixed ultrafilter of radii tending to zero through positive values. -/
def scale : Ultrafilter ℝ := Ultrafilter.of (𝓝[>] (0 : ℝ))

/-- Ordinary one-sided convergence implies convergence along these radii. -/
theorem scale_le : (scale : Filter ℝ) ≤ 𝓝[>] (0 : ℝ) := Ultrafilter.of_le _

/-- The radii are eventually positive. -/
theorem scale_pos : ∀ᶠ r in (scale : Filter ℝ), 0 < r := scale_le self_mem_nhdsWithin

/-- The fraction of a closed ball occupied by a set. -/
def fraction {A : Type*} [MetricSpace A] [MeasureSpace A]
    (U : Set A) (x : A) (r : ℝ) : ℝ≥0∞ :=
  volume (U ∩ closedBall x r) / volume (closedBall x r)

/-- Sets whose complement has density zero along the chosen radii. -/
def densityFilter (x : ℝ) : Filter ℝ where
  sets := {U | Tendsto (fraction Uᶜ x) (scale : Filter ℝ) (𝓝 0)}
  univ_sets := by
    change Tendsto (fraction (univ : Set ℝ)ᶜ x) _ _
    exact tendsto_const_nhds.congr' (Eventually.of_forall fun _ ↦ by simp [fraction])
  sets_of_superset {U V} hu hs := by
    refine ENNReal.tendsto_nhds_zero.mpr fun ε hε ↦ ?_
    filter_upwards [ENNReal.tendsto_nhds_zero.mp hu ε hε] with r hr
    exact (ENNReal.div_le_div_right (measure_mono
      (inter_subset_inter_left _ (compl_subset_compl.mpr hs))) _).trans hr
  inter_sets {U V} hu hv := by
    change Tendsto (fraction Uᶜ x) _ _ at hu
    change Tendsto (fraction Vᶜ x) _ _ at hv
    have h : Tendsto (fun r ↦ fraction Uᶜ x r + fraction Vᶜ x r)
        (scale : Filter ℝ) (𝓝 0) := by simpa only [zero_add] using hu.add hv
    refine ENNReal.tendsto_nhds_zero.mpr fun ε hε ↦ ?_
    filter_upwards [ENNReal.tendsto_nhds_zero.mp h ε hε] with r hr
    apply le_trans _ hr
    unfold fraction
    rw [compl_inter, union_inter_distrib_right, ← ENNReal.add_div]
    exact ENNReal.div_le_div_right (measure_union_le _ _) _

/-- The empty set cannot have density one. -/
instance densityFilter_neBot (x : ℝ) : (densityFilter x).NeBot := by
  constructor
  intro he
  have h : (∅ : Set ℝ) ∈ densityFilter x := by rw [he]; exact mem_bot
  change Tendsto (fraction (∅ : Set ℝ)ᶜ x) (scale : Filter ℝ) (𝓝 0) at h
  have h' : Tendsto (fraction (∅ : Set ℝ)ᶜ x) (scale : Filter ℝ) (𝓝 1) := by
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [scale_pos] with r hr
    simp only [fraction, compl_empty, univ_inter, Real.volume_closedBall]
    exact (ENNReal.div_self (by positivity) ENNReal.ofReal_ne_top).symm
  exact zero_ne_one (tendsto_nhds_unique h h')

/-- The ultrafilter at each real extends the common density rule. -/
def point (x : ℝ) : Ultrafilter ℝ := Ultrafilter.of (densityFilter x)

/-- The point accepts every set whose complement has density zero. -/
theorem mem_point {x : ℝ} {U : Set ℝ}
    (h : Tendsto (fraction Uᶜ x) (scale : Filter ℝ) (𝓝 0)) : U ∈ point x :=
  Ultrafilter.of_le (densityFilter x) h

/-- Each chosen ultrafilter converges to its specified real. -/
theorem converges (x : ℝ) : (point x : Filter ℝ) ≤ 𝓝 x := by
  intro U hu
  obtain ⟨δ, hd, hs⟩ := nhds_basis_closedBall.mem_iff.mp hu
  refine mem_point (tendsto_const_nhds.congr' ?_)
  have h : ∀ᶠ r in (scale : Filter ℝ), r < δ :=
    scale_le (eventually_nhdsWithin_of_eventually_nhds (gt_mem_nhds hd))
  filter_upwards [h] with r hr
  have hd' : Uᶜ ∩ closedBall x r = ∅ :=
    eq_empty_iff_forall_notMem.mpr fun _ ha ↦ ha.1 (hs (closedBall_subset_closedBall hr.le ha.2))
  simp [fraction, hd']

/-- Every set in an ultrafilter occupies a positive fraction of the
balls along the chosen radii. The bound can depend on the set and point. -/
theorem positive_fraction {x : ℝ} {U : Set ℝ} (hu : U ∈ point x) :
    ∃ ε : ℝ≥0∞, 0 < ε ∧ ∀ᶠ r in (scale : Filter ℝ), ε ≤ fraction U x r := by
  by_contra h
  have hz : Tendsto (fraction U x) (scale : Filter ℝ) (𝓝 0) := by
    refine ENNReal.tendsto_nhds_zero.mpr fun ε hε ↦ ?_
    by_contra he
    have hf : ∃ᶠ r in (scale : Filter ℝ), ε < fraction U x r := by
      exact fun hn ↦ he (hn.mono fun _ h ↦ le_of_not_gt h)
    exact h ⟨ε, hε, hf.eventually.mono fun _ hr ↦ hr.le⟩
  exact (Ultrafilter.compl_mem_iff_notMem.mp (mem_point (U := Uᶜ) (by rwa [compl_compl]))) hu

/-- No set of measure zero can pass a test. -/
theorem nonnull {x : ℝ} {U : Set ℝ} (hu : U ∈ point x) : volume U ≠ 0 := by
  obtain ⟨ε, hε, h⟩ := positive_fraction hu
  obtain ⟨r, hr⟩ := h.exists
  intro hz
  have : volume (U ∩ closedBall x r) = 0 := measure_mono_null inter_subset_left hz
  simp [fraction, this, hε.not_ge] at hr

/-- For a fixed measurable test, almost every member passes the test. -/
theorem ae_mem {U : Set ℝ} (hu : MeasurableSet U) : ∀ᵐ x ∂volume, x ∈ U → U ∈ point x := by
  filter_upwards [Besicovitch.ae_tendsto_measure_inter_div_of_measurableSet
    volume hu.compl] with x hx hm
  rw [indicator_of_notMem (not_not.mpr hm)] at hx
  exact mem_point (hx.mono_left scale_le)

/-- Members of the chosen ultrafilters have positive lower density along the
chosen radii, and in particular are not null. -/
theorem density_ultrafilters {x : ℝ} {U : Set ℝ} (hu : U ∈ point x) :
    (∃ ε : ℝ≥0∞, 0 < ε ∧ ∀ᶠ r in (scale : Filter ℝ), ε ≤ fraction U x r) ∧ volume U ≠ 0 :=
  ⟨positive_fraction hu, nonnull hu⟩

end TopologyByExample.BooleanSierpinski
