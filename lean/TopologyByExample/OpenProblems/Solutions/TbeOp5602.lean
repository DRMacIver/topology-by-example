/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedDEF
public import TopologyByExample.OpenProblems.Solutions.TbeOp5605

/-!
# TBE-OP-5602: the Erdős norm-graph extension is not bihomogeneous

Every bihomogeneous space is homogeneous, and `ErdosNormExtension` is not homogeneous by
TBE-OP-5605 (`TbeOp5605.disproved`). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5602

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5602: `ErdosNormExtension` is not bihomogeneous. -/
theorem disproved : ¬ FrontierMined.PartialMatchErdosNormExtensionHasBihomogeneous := by
  intro hbi
  exact TbeOp5605.disproved ⟨fun x y ↦ let ⟨h, hxy, _⟩ := hbi.out x y; ⟨h, hxy⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5602
