/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedABC

/-!
# TBE-OP-5552: the circle with a doubled convergent sequence is separable

We prove `FrontierMined.PartialMatchCircleDoubledSequenceHasSeparable`. Take a countable dense set
`D` of the circle and its copy among the points of the circle. A nonempty open set contains a
circle point `z` with all circle points near `z`, or a twin point with all circle points near it
except the point it doubles; since the circle has no isolated points, both kinds of
neighbourhood meet `D`. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5552

open Set Filter Topology
open TopologyByExample TopologyByExample.OpenProblems TopologicalSpace
  CircleDoubledSequence

/-- TBE-OP-5552: the circle with a doubled convergent sequence is separable. -/
theorem proved : FrontierMined.PartialMatchCircleDoubledSequenceHasSeparable := by
  obtain ⟨D, hDc, hD⟩ := exists_countable_dense Circle
  refine ⟨⟨pt '' D, hDc.image _, dense_iff_inter_open.2 fun U hU ⟨x, hx⟩ ↦ ?_⟩⟩
  cases x with
  | pt z =>
    obtain ⟨ε, hε, hU'⟩ := (isOpen_iff.1 hU).1 z hx
    obtain ⟨d, hd, hdD⟩ := Metric.dense_iff.1 hD z ε hε
    exact ⟨pt d, hU' (pt d) hd fun _ _ ↦ nofun, d, hdD, rfl⟩
  | twin n =>
    have : Nontrivial Circle := ⟨⟨1, -1, fun h ↦ by
      have := congrArg (fun z : Circle ↦ (z : ℂ)) h
      norm_num at this⟩⟩
    obtain ⟨ε, hε, hU'⟩ := (isOpen_iff.1 hU).2 n hx
    obtain ⟨y, ⟨hy, -⟩, hyn⟩ := accPt_iff_nhds.1 (PerfectSpace.univ_preperfect (seqPt n) trivial)
      _ (Metric.ball_mem_nhds _ hε)
    obtain ⟨d, ⟨hdb, hdn⟩, hdD⟩ := hD.inter_open_nonempty (Metric.ball (seqPt n) ε ∩ {seqPt n}ᶜ)
      (Metric.isOpen_ball.inter isOpen_compl_singleton) ⟨y, hy, hyn⟩
    exact ⟨pt d, hU' (pt d) hdb fun h ↦ hdn (pt.inj h), d, hdD, rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5552
