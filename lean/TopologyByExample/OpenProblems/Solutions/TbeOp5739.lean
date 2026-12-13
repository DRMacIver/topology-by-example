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
# TBE-OP-5739: Complete arc space over Rudin's Dowker space is not separable

`RudinArcSpace` is `CompleteArcSpace RudinDowker.Space`. Since `RudinDowker.Space` has
cardinality at least the continuum (`RudinDowker.continuum_le_cardinal`), it is uncountable, so
`RudinArcSpace` has uncountably many pairwise disjoint open arcs and is not separable. This is a
short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5739

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5739: `RudinArcSpace` is not separable. -/
theorem disproved : ¬ FrontierMined.PartialMatchRudinArcSpaceHasSeparable := by
  have hunc : ¬Countable RudinDowker.Space := fun _ ↦
    (not_le_of_gt Cardinal.aleph0_lt_continuum)
      (RudinDowker.continuum_le_cardinal.trans (Cardinal.mk_le_aleph0 (α := RudinDowker.Space)))
  exact completeArcSpace_not_separableSpace_of_uncountable hunc

end TopologyByExample.OpenProblems.Solutions.TbeOp5739
