/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedGHI
public import TopologyByExample.OpenProblems.Solutions.Sweep30BConstructions
public import TopologyByExample.Spaces.HewittCondensedRudinArc

/-!
# TBE-OP-5623: Hewitt condensation of Rudin's arc space is not separable

`HewittCondensedRudinArc` is `HewittBaseCondensation RudinArcSpace`. Any countable subset touches
only countably many corkscrew copies even after closing under anchor indices, leaving a nonempty
open set of untouched corkscrew copies disjoint from it. This is a short argument; not claimed as
new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5623

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BConstructions

/-- TBE-OP-5623: `HewittCondensedRudinArc` is not separable. -/
theorem disproved : ¬ FrontierMined.PartialMatchHewittCondensedRudinArcHasSeparable :=
  hewittBaseCondensation_not_separableSpace _

end TopologyByExample.OpenProblems.Solutions.TbeOp5623
