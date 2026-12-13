/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Domains
import TopologyByExample.OpenProblems.Solutions.TbeOp5139
import TopologyByExample.Theorems.DomainTheoryCore

/-!
# TBE-OP-5140: every countable locally compact Scott space is second countable

We prove `disproved :`
`¬NonHausdorffDomainTheoryRowMUA4x022ScottAndLocallyCompactAndCountableAndNHCBE7AB`.
Every locally compact space is core-compact (`coreCompactSpace_of_locallyCompactSpace`), and every
countable core-compact Scott space is second countable
(`TbeOp5139.secondCountableTopology_of_countable_of_coreCompact_of_scott`).

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5140

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5140: no countable locally compact Scott space fails to be second countable. -/
public theorem disproved :
    ¬NonHausdorffDomainTheoryRowMUA4x022ScottAndLocallyCompactAndCountableAndNHCBE7AB := by
  rintro ⟨X, t, hcnt, hlc, hscott, hnotsc, _⟩
  have : CoreCompactSpace X := coreCompactSpace_of_locallyCompactSpace
  exact hnotsc TbeOp5139.secondCountableTopology_of_countable_of_coreCompact_of_scott

end TopologyByExample.OpenProblems.Solutions.TbeOp5140
