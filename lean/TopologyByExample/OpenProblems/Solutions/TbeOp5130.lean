/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Domains
public import TopologyByExample.OpenProblems.Solutions.Sweep30GUpperRat

/-!
# TBE-OP-5130: a countable first-countable Scott $T_0$ space that is not prespectral

The statement asks for a countable first-countable $T_0$ space carrying the Scott topology of its
specialisation order that does not have a basis of compact open sets. The answer is yes: the
rationals with the upper topology `Topology.WithUpper ℚ` are countable, $T_0$, first countable,
and carry the Scott topology of `≤`, while no nonempty open set is compact because every open set
is covered by its strictly smaller open rays with no finite subcover. A short argument; not
claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5130

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30GUpperRat

/-- TBE-OP-5130: `Topology.WithUpper ℚ` is a countable first-countable Scott $T_0$ space that is
not prespectral. -/
theorem proved :
    NonHausdorffDomainTheoryRowMUA4x012ScottAndNotCompactOpenBasisAndCountablHEE2630 :=
  ⟨UpperRat, inferInstance,
    UpperRat.not_prespectralSpace,
    inferInstance,
    UpperRat.firstCountableTopology,
    UpperRat.scottTopologySpace,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5130
