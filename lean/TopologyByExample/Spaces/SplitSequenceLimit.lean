/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitSequenceTest
public import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Metric images of sequences of distinct tips

Shrink each row so that its image is close to its tip, then
follow the resulting direction. The images of the marked points
converge and the distances to the tip images tend to zero.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SplitSequences.Data

open Set Space Topology Filter

variable {X F : Type} [TopologicalSpace F] (M : Data X F)

/-- Along a graph going up at least one level per index the marked
points converge to its limit. -/
theorem marks_tendsto (x : ℕ ↪ X) (n : ℕ → ℕ) (hn : ∀ i, i ≤ n i) :
    let d := Direction.graph x n id Function.injective_id hn
    Tendsto (fun i ↦ M.mark d (x i, n i)) atTop (𝓝 (limit d)) := by
  intro d
  refine tendsto_def.mpr fun U h ↦ ?_
  obtain ⟨V, hs, ho, hp⟩ := mem_nhds_iff.mp h
  obtain ⟨k, hk⟩ := ray_of_open ho hp
  exact mem_atTop_sets.mpr ⟨k, fun i hi ↦ hs (hk
    (M.mark_ray (d := d) (u := (x i, n i)) ⟨i, rfl⟩ (hi.trans (hn i))))⟩

theorem metric_limit {Y : Type*} [MetricSpace Y] {f : M.Space → Y} (hf : Continuous f)
    (x : ℕ ↪ X) : ∃ y : Y, Tendsto (fun i ↦ f (tip (x i))) atTop (𝓝 y) := by
  let r (i : ℕ) := 1 / ((i : ℝ) + 1)
  have hr (i : ℕ) : 0 < r i := by unfold r; positivity
  let U (i : ℕ) := f ⁻¹' Metric.ball (f (tip (x i))) (r i)
  have hp (i : ℕ) : tip (x i) ∈ U i := Metric.mem_ball_self (hr i)
  choose g hg using fun i ↦ row_of_open (Metric.isOpen_ball.preimage hf) (hp i)
  let n (i : ℕ) := g i + i
  have hn (i : ℕ) : i ≤ n i := Nat.le_add_left _ _
  let d := Direction.graph x n id Function.injective_id hn
  refine ⟨f (limit d), ((hf.tendsto _).comp (M.marks_tendsto x n hn)).congr_dist ?_⟩
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
    tendsto_one_div_add_atTop_nhds_zero_nat (fun _ ↦ dist_nonneg) ?_
  intro i
  exact (Metric.mem_ball.mp
    (hg i (show M.mark d (x i, n i) ∈ M.row (x i) (g i) from
      site_row.mpr ⟨rfl, Nat.le_add_right _ _⟩))).le

end TopologyByExample.SplitSequences.Data
