/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Operator.Bilinear
public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Topology.Algebra.Module.ContinuousLinearMap.PiProd
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Baire.Lemmas

/-!
# Small linear functionals avoiding prescribed values

One can simultaneously avoid countably many affine hyperplanes in the
space of continuous linear functionals. Each condition can be achieved
by a small perturbation along a coordinate functional.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {ι : Type*} [Fintype ι]
local notation "V" => ι → ℝ
local notation "Row" => (V) →L[ℝ] ℝ

omit [Fintype ι] in
private theorem dense_avoiding_row [Finite ι] {x : V} (hx : x ≠ 0) (a : ℝ) :
    Dense {d : Row | d x ≠ a} := by
  let := Fintype.ofFinite ι
  refine Metric.dense_iff.mpr fun d ε hε ↦ ?_
  obtain ⟨j, hj⟩ : ∃ j, x j ≠ 0 := not_forall.mp (fun h ↦ hx (funext h))
  let r : Row := ContinuousLinearMap.proj j
  let f (t : ℝ) := d + t • r
  have hc : Continuous f := continuous_const.add (continuous_id.smul continuous_const)
  have hb : f ⁻¹' ball d ε ∈ 𝓝 (0 : ℝ) :=
    hc.continuousAt (isOpen_ball.mem_nhds (by simpa [f] using hε))
  obtain ⟨t, ht, he⟩ := (dense_compl_singleton ((a - d x) / x j)).inter_nhds_nonempty hb
  refine ⟨f t, he, fun h ↦ ht ((eq_div_iff hj).mpr ?_)⟩
  change d x + t * x j = a at h
  exact eq_sub_of_add_eq' h

/-- An arbitrarily small linear functional can avoid a prescribed value at
each of countably many nonzero vectors. -/
theorem exists_small_row {J : Type*} [Countable J] (x : J → (V)) (a : J → ℝ)
    (hx : ∀ j, x j ≠ 0) {η : ℝ} (hη : 0 < η) :
    ∃ d : Row, ‖d‖ < η ∧ ∀ j, d (x j) ≠ a j := by
  let U (j : J) := {d : Row | d (x j) ≠ a j}
  have ho (j : J) : IsOpen (U j) := isOpen_ne_fun
    (ContinuousLinearMap.apply ℝ ℝ (x j)).continuous continuous_const
  have hd : Dense (⋂ j, U j) :=
    dense_iInter_of_isOpen ho fun j ↦ dense_avoiding_row (hx j) _
  obtain ⟨d, h, he⟩ := Metric.dense_iff.mp hd 0 η hη
  exact ⟨d, mem_ball_zero_iff.mp h, mem_iInter.mp he⟩

end TopologyByExample.FixedPointIndex
