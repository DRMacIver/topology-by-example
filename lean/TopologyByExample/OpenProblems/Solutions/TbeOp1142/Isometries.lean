/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.MetricSpace.Isometry
public import Mathlib.Topology.MetricSpace.Sequences
public import Mathlib.Topology.Algebra.Group.Basic

/-!
# Pointwise convergence of surjective isometries

On a separable metric space, testing at a countable dense set gives a second-countable
Hausdorff group topology on the full isometry group.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1142

/-- The isometries of a nonempty separable metric space admit a second-countable Hausdorff
group topology. -/
theorem exists_isometry_group_topology (E : Type*) [MetricSpace E] [SecondCountableTopology E]
    [Nonempty E] : ∃ t : TopologicalSpace (E ≃ᵢ E),
      @IsTopologicalGroup _ t _ ∧ @T2Space _ t ∧ @SecondCountableTopology _ t := by
  let F (g : E ≃ᵢ E) (n : ℕ) := g (denseSeq E n)
  let t : TopologicalSpace (E ≃ᵢ E) := .induced F inferInstance
  have he : IsEmbedding F := by
    refine ⟨⟨rfl⟩, fun g h heq ↦ ?_⟩
    apply IsometryEquiv.ext
    exact congrFun ((denseRange_denseSeq E).equalizer g.continuous h.continuous heq)
  have ev (x : E) : Continuous fun g : E ≃ᵢ E ↦ g x := by
    rw [continuous_iff_continuousAt]
    intro g
    apply Metric.tendsto_nhds.mpr
    intro ε hε
    obtain ⟨n, hn⟩ := (denseRange_denseSeq E).exists_dist_lt x (show 0 < ε / 3 by positivity)
    let z := denseSeq E n
    have hc := (continuous_apply n).comp he.continuous
    filter_upwards [Metric.tendsto_nhds.mp (hc.continuousAt (x := g)) (ε / 3)
      (by positivity)] with h hh
    change dist (h z) (g z) < ε / 3 at hh
    have h1 := dist_triangle (h x) (h z) (g x)
    have h2 := dist_triangle (h z) (g z) (g x)
    rw [h.dist_eq] at h1
    rw [g.dist_eq, dist_comm z x] at h2
    change dist x z < ε / 3 at hn
    linarith
  have : ContinuousMul (E ≃ᵢ E) := ⟨by
    apply he.continuous_iff.mpr
    apply continuous_pi
    intro n
    rw [continuous_iff_continuousAt]
    intro p
    let x := denseSeq E n
    apply Metric.tendsto_nhds.mpr
    intro ε hε
    have h1 := ((ev (p.2 x)).comp continuous_fst).continuousAt (x := p)
    have h2 := ((ev x).comp continuous_snd).continuousAt (x := p)
    filter_upwards [Metric.tendsto_nhds.mp h1 (ε / 2) (by positivity),
      Metric.tendsto_nhds.mp h2 (ε / 2) (by positivity)] with q hq hr
    change dist (q.1 (q.2 x)) (p.1 (p.2 x)) < ε
    change dist (q.1 (p.2 x)) (p.1 (p.2 x)) < ε / 2 at hq
    change dist (q.2 x) (p.2 x) < ε / 2 at hr
    have ht := dist_triangle (q.1 (q.2 x)) (q.1 (p.2 x)) (p.1 (p.2 x))
    rw [q.1.dist_eq] at ht
    linarith
    ⟩
  have : ContinuousInv (E ≃ᵢ E) := ⟨by
    apply he.continuous_iff.mpr
    apply continuous_pi
    intro n
    rw [continuous_iff_continuousAt]
    intro g
    let x := denseSeq E n
    apply Metric.tendsto_nhds.mpr
    intro ε hε
    filter_upwards [Metric.tendsto_nhds.mp ((ev (g.symm x)).continuousAt (x := g)) ε hε]
      with h hh
    change dist (h.symm x) (g.symm x) < ε
    rw [← h.dist_eq, h.apply_symm_apply, dist_comm]
    simpa only [g.apply_symm_apply] using hh⟩
  exact ⟨t, {}, he.t2Space, he.toIsInducing.secondCountableTopology⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1142
