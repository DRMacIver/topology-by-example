/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness
public import TopologyByExample.Spaces.RudinPart04

/-!
# TBE-OP-5740: Complete Bernstein space over Rudin's Dowker space is not weakly locally compact

`RudinBernsteinSpace` is `CompleteBernsteinSpace RudinDowker.Space`. Since `RudinDowker.Space` is
an infinite Hausdorff space (having cardinality at least the continuum),
`completeBernsteinSpace_not_weaklyLocallyCompactSpace` rules out weak local compactness. This is a
short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5740

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5740: `RudinBernsteinSpace` is not weakly locally compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchRudinBernsteinSpaceHasWeaklyLocallyCompact := by
  have : Infinite RudinDowker.Space := not_finite_iff_infinite.mp fun _ ↦
    (not_le_of_gt Cardinal.aleph0_lt_continuum)
      (RudinDowker.continuum_le_cardinal.trans (Cardinal.mk_le_aleph0 (α := RudinDowker.Space)))
  exact completeBernsteinSpace_not_weaklyLocallyCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5740
