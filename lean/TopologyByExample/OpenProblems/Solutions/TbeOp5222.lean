/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep30E1Witnesses

/-!
# TBE-OP-5222: Urysohn, not regular, locally connected, second countable

We prove the row using `Sweep30E1.KPlane`, the two-dimensional K-topology on `ℝ × ℝ`. It is
Urysohn (`T₂.₅`), locally connected, second countable (with countable basis consisting of Euclidean
basic open sets and their differences with `K`), and not regular at `(0, 0)`. A short argument; not
claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5222

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5222 holds: `Sweep30E1.KPlane` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA4x093UrysohnAndNotRegularAndLocallyConnectedAndSeconH45C320 :=
  ⟨KPlane, inferInstance,
    KPlane.locallyConnectedSpace,
    KPlane.not_regularSpace,
    KPlane.secondCountableTopology,
    KPlane.t25Space⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5222
