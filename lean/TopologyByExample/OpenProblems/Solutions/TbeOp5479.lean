/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit

/-!
# TBE-OP-5479: disconnected, locally connected, nowhere locally compact Polish space

We prove
`FrontierMined.PolishSpacesRowMUA3x128NotConnectedAndLocallyConnectedAndNowhereLocallyCompact`
using `Bool × (ℕ → ℝ)`. `Bool` is discrete (hence locally connected and disconnected), and `ℕ → ℝ`
is nowhere locally compact and locally connected (open cylinder boxes of open intervals form a
basis of convex, hence connected, neighborhoods).
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5479

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit

private theorem not_compact_real : ¬CompactSpace ℝ := fun _ ↦ by
  have hb : Bornology.IsBounded (Set.univ : Set ℝ) := isCompact_univ.isBounded
  obtain ⟨C, hC⟩ := hb.subset_closedBall (0 : ℝ)
  have hmem : |C| + 1 ∈ Metric.closedBall (0 : ℝ) C := hC (Set.mem_univ _)
  rw [Metric.mem_closedBall, Real.dist_eq, sub_zero, abs_of_pos (by positivity)] at hmem
  linarith [le_abs_self C]

private theorem piNat_real_locallyConnected : LocallyConnectedSpace (ℕ → ℝ) := by
  refine ⟨fun x ↦ ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨U, ⟨hUo, hxU, _⟩, hUs⟩ ↦
    Filter.mem_of_superset (hUo.mem_nhds hxU) hUs⟩⟩⟩
  rw [nhds_pi, Filter.mem_pi'] at hs
  obtain ⟨I, t, ht, hsub⟩ := hs
  choose r hr_pos hr_sub using fun i : ℕ ↦ Metric.mem_nhds_iff.1 (ht i)
  let U : Set (ℕ → ℝ) := Set.pi (I : Set ℕ) fun i ↦ Metric.ball (x i) (r i)
  refine ⟨U, ⟨?_, ?_, ?_⟩, ?_⟩
  · exact isOpen_set_pi I.finite_toSet fun i _ ↦ Metric.isOpen_ball
  · intro i _; exact Metric.mem_ball_self (hr_pos i)
  · refine ⟨⟨x, fun i _ ↦ Metric.mem_ball_self (hr_pos i)⟩, ?_⟩
    exact (convex_pi fun i _ ↦ convex_ball (x i) (r i)).isPreconnected
  · intro y hy; exact hsub (fun i hi ↦ hr_sub i (hy i hi))

/-- TBE-OP-5479: `Bool × (ℕ → ℝ)` is a disconnected, locally connected, nowhere locally compact
Polish space. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA3x128NotConnectedAndLocallyConnectedAndNowhereLocallyCompact := by
  have _ : NowhereLocallyCompactSpace (ℕ → ℝ) := piNat_nowhereLocallyCompact not_compact_real
  have _ : LocallyConnectedSpace (ℕ → ℝ) := piNat_real_locallyConnected
  exact ⟨Bool × (ℕ → ℝ), inferInstance, inferInstance,
    not_preconnected_prod_left (not_preconnected_of_discrete (a := false) (b := true) (by decide)),
    inferInstance, prod_nowhereLocallyCompact_of_right, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5479
