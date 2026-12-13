/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep30E1Witnesses

/-!
# TBE-OP-5174: Urysohn, not regular, locally connected, σ-compact

We prove the row using `Sweep30E1.KPlane`, the two-dimensional K-topology on `ℝ × ℝ`. Refining the
Euclidean plane makes it Urysohn (`T₂.₅`), declaring `K = {(1 / (n + 1), 0)}` closed breaks
regularity at `(0, 0)`, and punctured balls around `(0, 0)` remain connected while the complement
of `K ∪ {(0, 0)}` is a countable union of compact Euclidean closed balls. A short argument; not
claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5174

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5174 holds: `Sweep30E1.KPlane` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA4x031UrysohnAndNotRegularAndLocallyConnectedAndSigmaCompact :=
  ⟨KPlane, inferInstance,
    KPlane.locallyConnectedSpace,
    KPlane.not_regularSpace,
    KPlane.sigmaCompactSpace,
    KPlane.t25Space⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5174
