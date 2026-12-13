/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep30DConstructions

/-!
# TBE-OP-5076: bihomogeneous, non-compact, connected, not countable dense homogeneous

We prove
`HomeomorphismGroupsRowMUA4x063BihomogeneousAndNotCountableDenseHomogeneouH29D96E`.
The witness is `ℝ × CofiniteTopology ℕ` (`RealCofinite.Sp`). It is connected, non-compact, and
bihomogeneous. Pairs sharing the same real coordinate are exactly the pairs inseparable by
disjoint open sets, so homeomorphisms preserve fibers `{r} × ℕ`. Thus an injective countable dense
graph of `ℚ` cannot be carried onto the set obtained by adding a second point on one fiber, so
countable dense homogeneity fails. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5076

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DConstructions

/-- TBE-OP-5076 holds, witnessed by `ℝ × CofiniteTopology ℕ`. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x063BihomogeneousAndNotCountableDenseHomogeneouH29D96E :=
  ⟨RealCofinite.Sp, inferInstance, RealCofinite.bihomogeneous, RealCofinite.not_compact,
    RealCofinite.preconnected, RealCofinite.not_cdh, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5076
