/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.OpenProblems.Solutions.Sweep30E1Witnesses

/-!
# TBE-OP-5204: Regular, not normal, locally connected, first countable, weakly locally compact

`TBE-OP-5204` asks for a regular, non-normal, locally connected, first countable, weakly locally
compact space.

We prove the row using `Sweep30E1.PruferHalf`, the Prüfer half-plane manifold obtained by blowing
up each boundary point `(a, 0)` of the upper half-plane into a line of slopes (a classical
example; not claimed as new). It is covered by open embeddings of `ℝ × [0, ∞)` (hence first
countable, locally connected, and weakly locally compact), Hausdorff (hence regular), and
separable, while containing `{bdy a 0 | a : ℝ}` as a closed discrete subset of cardinality `𝔠`, so
it is not normal by Jones's lemma.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5204

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5204 holds: `Sweep30E1.PruferHalf` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA5x070RegularAndNotNormalAndLocallyConnectedAndFirstCHC09C5E :=
  ⟨PruferHalf, inferInstance, PruferHalf.firstCountableTopology, PruferHalf.locallyConnectedSpace,
    PruferHalf.not_normalSpace, PruferHalf.regularSpace, PruferHalf.weaklyLocallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5204
