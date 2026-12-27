/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Upper
public import Mathlib.Topology.MetricSpace.HausdorffDistance

/-!
# Hausdorff continuity of set-valued maps

Uniform approximation of nearby values in both directions is
equivalent to convergence for the extended Hausdorff distance,
even for unbounded or empty values.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Metric Set Filter Topology

namespace TopologyByExample.Banach

variable {X Y : Type*} [TopologicalSpace X] [MetricSpace Y] {F : X → Set Y}

/-- Nearby values lie in each other's arbitrarily small metric thickenings. -/
def HausdorffContinuous (F : X → Set Y) : Prop :=
  ∀ x, ∀ ε : ℝ, 0 < ε → ∀ᶠ y in 𝓝 x,
    F x ⊆ thickening ε (F y) ∧ F y ⊆ thickening ε (F x)

/-- The extended Hausdorff distance characterization. -/
theorem hausdorffContinuous_iff :
    HausdorffContinuous F ↔ ∀ x, Tendsto (fun y ↦ hausdorffEDist (F x) (F y)) (𝓝 x) (𝓝 0) := by
  constructor
  · intro h x
    apply ENNReal.tendsto_nhds_zero.mpr
    intro ε hp
    obtain ⟨δ, hδ, hδε⟩ := ENNReal.lt_iff_exists_nnreal_btwn.mp hp
    have hpos : 0 < (δ : ℝ) := ENNReal.coe_pos.mp hδ
    filter_upwards [h x δ hpos] with y hy
    refine le_trans ?_ hδε.le
    rw [← ENNReal.ofReal_coe_nnreal]
    exact hausdorffEDist_le_of_infEDist (fun _ hz ↦ (hy.1 hz).le) (fun _ hz ↦ (hy.2 hz).le)
  · intro h x ε he
    filter_upwards [(h x).eventually_lt_const (ENNReal.ofReal_pos.mpr he)] with y hy
    refine ⟨fun _ hz ↦ ?_, fun _ hz ↦ ?_⟩
    · exact (infEDist_le_hausdorffEDist_of_mem hz).trans_lt hy
    · rw [hausdorffEDist_comm] at hy
      exact (infEDist_le_hausdorffEDist_of_mem hz).trans_lt hy

theorem HausdorffContinuous.upper (h : HausdorffContinuous F) (x : X) :
    HausdorffUpperAt F x :=
  fun ε hp ↦ (h x ε hp).mono fun _ hy ↦ hy.2

theorem HausdorffContinuous.lowerHemicontinuous (h : HausdorffContinuous F) :
    LowerHemicontinuous F := by
  rw [lowerHemicontinuous_iff_isOpen_inter_nonempty]
  intro U ho
  apply isOpen_iff_mem_nhds.mpr
  rintro x ⟨z, hz, hu⟩
  obtain ⟨ε, he, hs⟩ := Metric.isOpen_iff.mp ho z hu
  filter_upwards [h x ε he] with y hy
  obtain ⟨w, hw, hd⟩ := mem_thickening_iff.mp (hy.1 hz)
  exact ⟨w, hw, hs (mem_ball.mpr ((dist_comm _ _).trans_lt hd))⟩

end TopologyByExample.Banach
