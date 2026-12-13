/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.Spaces.RealLayeredSpace

/-!
# TBE-OP-5712: Real layered space is not metrizable

`Spaces.RealLayeredSpace.X` carries the upper-set topology of a partial order in which
`⟨0, 0⟩ < ⟨0, 1⟩`. Hence `⟨0, 1⟩` specializes to `⟨0, 0⟩`, so the space is not $T_1$ and
therefore not metrizable. This is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5712

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5712: `Spaces.RealLayeredSpace.X` is not metrizable. -/
theorem disproved : ¬ FrontierMined.PartialMatchRealLayeredSpaceHasMetrizable := by
  intro h
  have : TopologicalSpace.MetrizableSpace Spaces.RealLayeredSpace.X := h
  let a : Spaces.RealLayeredSpace.X := ⟨0, 0⟩
  let b : Spaces.RealLayeredSpace.X := ⟨0, 1⟩
  have hle : a ≤ b := Or.inl ⟨rfl, by norm_num⟩
  have hspec : b ⤳ a := Topology.IsUpperSet.specializes_iff_le.2 hle
  have hba : b = a := hspec.eq
  have h10 : (1 : ℝ) = 0 := congrArg Spaces.RealLayeredSpace.X.r hba
  exact one_ne_zero h10

end TopologyByExample.OpenProblems.Solutions.TbeOp5712
