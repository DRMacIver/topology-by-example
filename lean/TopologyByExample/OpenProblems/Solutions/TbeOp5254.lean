/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsSpaces

/-!
# TBE-OP-5254: Urysohn, totally disconnected, not totally separated, countably compact

TBE-OP-5254 (`OtherPropertiesRowMUA4x126UrysohnAndTotallyDisconnectedAndNotTotallySeparHFBC84A`)
asks for a Urysohn (`T25Space`), totally disconnected, non-totally-separated, countably compact
space.

This file proves the statement in ZFC (`proved`) using `OrdinalSquareCorkscrew.Space`, the
double-Jones corkscrew built on `DeletedOrdinalSquare`. It is scattered (hence totally
disconnected), Urysohn, countably compact, and every continuous real-valued function agrees on
its two ideal points (so it is not totally separated).

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5254

open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsSpaces

/-- **TBE-OP-5254** holds in ZFC: `OrdinalSquareCorkscrew.Space` is Urysohn, totally
disconnected, not totally separated, and countably compact. -/
theorem proved :
    OtherPropertiesRowMUA4x126UrysohnAndTotallyDisconnectedAndNotTotallySeparHFBC84A :=
  ⟨OrdinalSquareCorkscrew.Space, inferInstance,
    OrdinalSquareCorkscrew.countablyCompactSpace,
    OrdinalSquareCorkscrew.totallyDisconnectedSpace,
    OrdinalSquareCorkscrew.not_totallySeparatedSpace,
    OrdinalSquareCorkscrew.t25Space⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5254
