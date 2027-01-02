/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCp.Real
public import TopologyByExample.Theorems.AlphaTwoTests
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Distinct values near a path endpoint

A nonconstant path need not be injective, or even move immediately.
Use a boundary point of the fibre of its initial value. This supplies
infinitely many distinct nearby values that can be used to distinguish
functions in an array.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology Metric
open scoped unitInterval

namespace TopologyByExample.PointwiseFunctionSpace

open SelectionPrinciples Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {a b : Y}

/-- Select distinct values on a path tending to its initial point. -/
theorem path_values [T1Space Y] (p : Path a b) (hab : a ≠ b) :
    ∃ u : ℕ → I, Injective (p ∘ u) ∧ Tendsto (p ∘ u) atTop (𝓝 a) := by
  have hc : IsClosed (p ⁻¹' {a}) := isClosed_singleton.preimage p.continuous
  have hn : ¬IsOpen (p ⁻¹' {a}) := by
    intro ho
    have he := (show IsClopen (p ⁻¹' {a}) from ⟨hc, ho⟩).eq_univ ⟨0, p.source⟩
    exact hab ((show p 1 = a from he.symm.subset trivial).symm.trans p.target)
  rw [isOpen_iff_mem_nhds] at hn
  push Not at hn
  obtain ⟨t, ht, hn⟩ := hn
  change p t = a at ht
  have hi (n) : (p '' ball t (accuracy n)).Infinite := by
    intro hf
    have hU := (hf.sdiff (t := {a})).isClosed.isOpen_compl
    have hm : p t ∈ (p '' ball t (accuracy n) \ {a})ᶜ := fun h ↦ h.2 ht
    apply hn
    filter_upwards [ball_mem_nhds t (accuracy_pos n),
      p.continuous.continuousAt.preimage_mem_nhds (hU.mem_nhds hm)] with z hz hz'
    exact by_contra fun h ↦ hz' ⟨mem_image_of_mem p hz, h⟩
  obtain ⟨v, hv, h⟩ := choose_distinct _ hi
  choose u hu he using h
  have htu : Tendsto u atTop (𝓝 t) := by
    refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
    filter_upwards [accuracy_tendsto.eventually_lt_const hε] with i hi
    exact (mem_ball.mp (hu i)).trans hi
  refine ⟨u, (show p ∘ u = v from funext he).symm ▸ hv, ?_⟩
  simpa only [ht] using (p.continuous.tendsto t).comp htu

/-- Follow a path starting at the chosen parameter u for small
values and ending at b for large values. -/
theorem marker (p : Path a b) (u : I) (f : C(X, ℝ)) {r : ℝ} (hr : 0 < r) :
    ∃ z : PointwiseFunctionSpace X Y,
      (∀ x, |f x| ≤ r → z.toFun x = p u) ∧ (∀ x, 2 * r ≤ |f x| → z.toFun x = b) := by
  let w (x : X) := (|f x| - r) / r
  have hw : Continuous w := (f.continuous.abs.sub continuous_const).div_const _
  let q (x : X) : I := projIcc (0 : ℝ) 1 zero_le_one (w x)
  have hq : Continuous q := continuous_projIcc.comp hw
  refine ⟨⟨⟨fun x ↦ p (max u (q x)), p.continuous.comp (continuous_const.max hq)⟩⟩,
    fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · have he : q x = 0 := projIcc_of_le_left _ (div_nonpos_of_nonpos_of_nonneg
      (sub_nonpos.mpr hx) hr.le)
    change p (max u (q x)) = _
    rw [he, max_eq_left (show (0 : I) ≤ u from u.property.1)]
  have he : q x = 1 := projIcc_of_right_le _ ((one_le_div hr).mpr (by linarith))
  change p (max u (q x)) = _
  rw [he, max_eq_right (show u ≤ (1 : I) from u.property.2), p.target]

end TopologyByExample.PointwiseFunctionSpace
