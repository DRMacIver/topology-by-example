/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PathAmenability.FixedScale
import Mathlib.Tactic.Linarith

/-!
# Amenability of the group of continuous paths

Take a common ultralimit, first using sufficiently many time steps for each fixed
spatial tolerance, then taking the spatial tolerance to zero. Each left translation and
each right uniformly continuous bounded function becomes invariant in this limit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology unitInterval
open scoped NNReal

namespace TopologyByExample.PathAmenability

variable {K : Type} [Group K] [MetricSpace K] [IsTopologicalGroup K]
  [IsIsometricSMul K K] [IsIsometricSMul Kᵐᵒᵖ K]

private def refinement : Filter (ℝ × ℕ) :=
  (𝓝[>] (0 : ℝ)).bind fun d ↦ Filter.map (Prod.mk d) atTop

private theorem refinement_neBot : refinement.NeBot := by
  refine ⟨fun h ↦ ?_⟩
  have he : ∀ᶠ _ in refinement, False := by rw [h]; simp
  rw [refinement, eventually_bind] at he
  obtain ⟨_, hd⟩ := he.exists
  exact hd.exists.choose_spec

/-- If a compact metric group has a bi-invariant metric and sufficiently small Lipschitz
arcs, its continuous path group admits a left-invariant mean on the bounded right
uniformly continuous functions. -/
theorem SmallArcs.amenable [CompactSpace K] (ha : SmallArcs K) :
    ∃ M : Average C(I, K), M.Invariant := by
  have := refinement_neBot
  have : Nonempty (Average C(I, K)) := ⟨Average.evalOne⟩
  choose! A hA using fun d : ℝ ↦ fun hd : 0 < d ↦ ha.fixed_scale hd
  refine exists_invariant refinement (fun i ↦ A i.1 i.2) ?_
  intro g f h hgf ε hε
  obtain ⟨δ, hδ, hu⟩ := tolerance f (show 0 < ε / 2 by positivity)
  rw [refinement, eventually_bind]
  filter_upwards [self_mem_nhdsWithin, eventually_nhdsWithin_of_eventually_nhds
    (gt_mem_nhds (show 0 < δ / 6 by positivity))] with d hd hd'
  change 0 < d at hd
  change d < δ / 6 at hd'
  rw [eventually_map]
  have hm := hA d hd g f h hgf (ε / 2) (by positivity)
    (fun p q hpq ↦ (hu p q (hpq.trans_lt (by linarith))).le)
  rw [mul_div_cancel₀ ε (by norm_num : (2 : ℝ) ≠ 0)] at hm
  exact hm

end TopologyByExample.PathAmenability
