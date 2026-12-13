/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedDEF
public import TopologyByExample.OpenProblems.Solutions.SmallSpaceHomeomorphisms
public import TopologyByExample.OpenProblems.Solutions.TbeOp5599

/-!
# TBE-OP-5600: the either–or space has infinitely many homeomorphisms

The either–or space, represented here as `OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool`, has
uncountably many autohomeomorphisms (TBE-OP-5599, `TbeOp5599.disproved`), so in particular
infinitely many. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5600

open TopologyByExample TopologyByExample.OpenProblems


/-- TBE-OP-5600 fails: the either–or space has infinitely many autohomeomorphisms. -/
theorem disproved : ¬ FrontierMined.PartialMatchEitherOrHasFiniteHomeomorphismGroup := by
  intro h
  have := h.out
  exact TbeOp5599.disproved ⟨inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5600
