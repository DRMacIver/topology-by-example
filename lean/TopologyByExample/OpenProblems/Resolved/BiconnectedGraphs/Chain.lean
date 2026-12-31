/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs.Lines
public import TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs.Metric
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
import TopologyByExample.Theorems.OrderIntervals

/-!
# Biconnected groups without the countable chain condition

The real span of continuum many unit vectors has size continuum.
Testing along its lines gives a dense connected graph meeting each
of the disjoint balls about these vectors.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs

open TopologicalSpace
open Cardinal hiding univ

open FrontierMined MetricTarget

/-- A biconnected group with an uncountable disjoint family of nonempty open sets. -/
theorem op7471 : Curated100Frontier7471 := by
  obtain ⟨f,hf,hg⟩ := build_lines MetricTarget.size
  let U (i : ℝ) : Set f.graph := {x | dist x.val.2 (v i) < 1 / 2}
  refine ⟨f.graph,inferInstance,PolishSpaces.admitsTopologicalGroupStructure_of_addGroup,
    hg,not_countableChainCondition_of_pairwise_disjoint (U := U) ?_ ?_ ?_⟩
  · intro i
    exact isOpen_lt ((continuous_snd.comp continuous_subtypeVal).dist continuous_const)
      continuous_const
  · intro i
    have ho : IsOpen {p : G × Z | dist p.2 (v i) < 1 / 2} :=
      isOpen_lt (continuous_snd.dist continuous_const) continuous_const
    obtain ⟨p,hp,hi⟩ := hf.exists_mem_open ho ⟨(0,v i),by simp⟩
    exact ⟨⟨p,hp⟩,hi⟩
  intro i j hij
  refine disjoint_left.mpr fun x hx hy ↦ ?_
  change dist x.val.2 (v i) < 1 / 2 at hx
  change dist x.val.2 (v j) < 1 / 2 at hy
  linarith [separated hij,dist_triangle_left (v i) (v j) x.val.2]

end TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs
