/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.Spaces.SharpLayeredSpace

/-!
# TBE-OP-5750: the sharp layered space has a countable homeomorphism group

The sharp layered space has eight points on each integer level, so it is countable. It is
uniquely homogeneous: a homeomorphism is determined by the image of one fixed point. Hence the
homeomorphism group injects into the space and is countable. A short argument; not claimed as
new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5750

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.Spaces.SharpLayeredSpace

/-- TBE-OP-5750 holds: the sharp layered space has a countable homeomorphism group. -/
theorem proved :
    FrontierMined.PartialMatchSharpLayeredSpaceHasCountableHomeomorphismGroup := by
  have hX : Countable X := by
    refine Function.Injective.countable (f := fun x : X ↦ (x.n, x.i)) ?_
    rintro ⟨n, i⟩ ⟨m, j⟩ h
    simp only [Prod.mk.injEq] at h
    rw [h.1, h.2]
  refine ⟨Function.Injective.countable (f := fun f : X ≃ₜ X ↦ f ⟨0, 0⟩) fun f g h ↦ ?_⟩
  obtain ⟨u, -, hu⟩ := unique.out ⟨0, 0⟩ (f ⟨0, 0⟩)
  exact (hu f rfl).trans (hu g h.symm).symm

end TopologyByExample.OpenProblems.Solutions.TbeOp5750
