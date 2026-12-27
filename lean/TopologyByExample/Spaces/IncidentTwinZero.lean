/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinClosed
public import TopologyByExample.Spaces.IncidentTwinJoint

/-!
# A zero-set diagonal and weak continuous separation

The distance between vertex keys already separates all different
points except anchor pairs. A clopen union of products of incident
tails corrects every one of these exceptions at once.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins.Graph

open Set Topology TopologicalSpace UrysohnSeparators

variable (G : Graph)

theorem zero_diagonal :
    ∃ f : C(G.Space × G.Space, ℝ), diagonal G.Space = {z | f z = 0} := by
  classical
  let := metrizableSpaceMetric Key
  let R := G.rectangles (fun _ ↦ 0)
  let d := fun p : G.Space × G.Space ↦ dist (G.key p.1) (G.key p.2)
  have hd : Continuous d :=
    (G.continuous_key.comp continuous_fst).dist (G.continuous_key.comp continuous_snd)
  have hr : IsClopen R := G.rectangles_clopen _
  let f := R.piecewise (fun _ ↦ (1 : ℝ)) d
  have hf : Continuous f := continuous_piecewise
    (by simp [isClopen_iff_frontier_eq_empty.mp hr])
    continuous_const.continuousOn hd.continuousOn
  refine ⟨⟨f, hf⟩, ?_⟩
  ext z
  change z.1 = z.2 ↔ f z = 0
  by_cases hz : z ∈ R
  · refine iff_of_false ?_ (fun he ↦ one_ne_zero ((piecewise_eq_of_mem _ _ _ hz).symm.trans he))
    exact fun e ↦ G.rectangle_miss _ z.1 ((Prod.ext rfl e : (z.1, z.1) = z).symm ▸ hz)
  rw [show f z = d z from piecewise_eq_of_notMem _ _ _ hz]
  exact ⟨fun e ↦ dist_eq_zero.mpr (congrArg _ e),
    fun he ↦ Classical.byContradiction fun hn ↦ hz (G.rectangles_of_eq _ (dist_eq_zero.mp he) hn)⟩

theorem weak : Weak G.Space := weak_of_zero G.zero_diagonal

instance : T2Space G.Space := G.weak.1

theorem diagonal_gdelta : IsGδ (diagonal G.Space) := by
  obtain ⟨f, hf⟩ := G.zero_diagonal
  rw [hf]
  exact (isClosed_singleton (x := (0 : ℝ))).isGδ.preimage f.continuous

end TopologyByExample.IncidentTwins.Graph
