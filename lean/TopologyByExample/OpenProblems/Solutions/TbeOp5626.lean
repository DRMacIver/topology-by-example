/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedGHI
public import TopologyByExample.OpenProblems.Solutions.Sweep30BConstructions
public import TopologyByExample.Spaces.HewittTPDRudinBernstein

/-!
# TBE-OP-5626: Hewitt TPD condensation over Rudin's Bernstein space is not separable

`HewittTPDRudinBernstein.Space` is `HewittTPDCondensation RudinBernsteinSpace`. Closing any
countable subset under corkscrew anchor indices leaves a nonempty open set of untouched corkscrew
copies disjoint from it, so the space is not separable. This is a short argument; not claimed as
new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5626

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BConstructions

/-- TBE-OP-5626: `HewittTPDRudinBernstein.Space` is not separable. -/
theorem disproved : ¬ FrontierMined.PartialMatchHewittTpdRudinBernsteinHasSeparable :=
  hewittTPDCondensation_not_separableSpace _

end TopologyByExample.OpenProblems.Solutions.TbeOp5626
