/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms

/-!
# TBE-OP-5114: a compact homogeneous $T_0$ space is $T_1$

We disprove `FrontierMined.HomeomorphismGroupsRowMUA3x101HomogeneousAndNotT1AndCompact`: there is no
compact homogeneous $T_0$ space that fails to be $T_1$. In a compact $T_0$ space every nonempty
closed set contains a closed point; in particular the space has a closed point, and since
homeomorphisms map closed points to closed points and act transitively, every point is closed.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5114

open Set TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5114 fails: every compact homogeneous $T_0$ space is $T_1$. -/
theorem disproved :
    ¬FrontierMined.HomeomorphismGroupsRowMUA3x101HomogeneousAndNotT1AndCompact := by
  rintro ⟨X, _, _, hh, _, h1⟩
  refine h1 ⟨fun y ↦ ?_⟩
  obtain ⟨x₀, -, hx₀⟩ := isClosed_univ.exists_closed_singleton ⟨y, mem_univ y⟩
  obtain ⟨h, rfl⟩ := hh.out x₀ y
  simpa [image_singleton] using h.isClosedMap _ hx₀

end TopologyByExample.OpenProblems.Solutions.TbeOp5114
