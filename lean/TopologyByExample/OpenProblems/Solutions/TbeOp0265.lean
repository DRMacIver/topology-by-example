/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.Spaces.DowVanMillEDDowker

/-!
# TBE-OP-0265

The construction and proof are in `TopologyByExample.Spaces.DowVanMillEDDowker`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0265

open TopologyByExample.OpenProblems.PearlTopologyProceedings2

/-- **Dow–van Mill.** There is an extremally disconnected Dowker space. -/
theorem proved : RudinB2ExtremallyDisconnectedDowkerSpace :=
  exists_extremallyDisconnected_dowker RudinDowker.not_countablyParacompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp0265
