/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Domains
import TopologyByExample.Spaces.DomainTheorySpaces
import TopologyByExample.Spaces.T1CoreCompactCopies
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers

/-!
# TBE-OP-5133: a core-compact $T_D$ space that is neither locally compact nor $T_1$

We prove `proved :`
`NonHausdorffDomainTheoryRowMUA4x015TDAndNotT1AndCoreCompactAndNotLocallyCompact`.
The disjoint sum `Copies HofmannLawsonSpace ⊕ NatUpperSpace` is a witness:
* Both summands are core-compact $T_D$ $T_0$ spaces, and these properties transfer across sums.
* `Copies HofmannLawsonSpace` fails to be locally compact, so the sum is not locally compact.
* `NatUpperSpace` fails to be $T_1$ and embeds into the sum, so the sum is not $T_1$.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5133

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined

/-- There is a core-compact $T_D$ $T_0$ space that is neither locally compact nor $T_1$:
`Copies HofmannLawsonSpace ⊕ NatUpperSpace`. -/
public theorem proved :
    NonHausdorffDomainTheoryRowMUA4x015TDAndNotT1AndCoreCompactAndNotLocallyCompact := by
  refine ⟨TbeOp4888.Copies HofmannLawsonSpace ⊕ NatUpperSpace, inferInstance, ?_, ?_, ?_,
    inferInstance, ?_⟩
  · exact coreCompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩
  · exact fun h ↦ TbeOp4888.not_locallyCompactSpace_copies_hofmannLawson
      (locallyCompactSpace_sum_iff.1 h).1
  · exact tdSpace_sum_iff.2 ⟨tdSpace_of_t1Space, inferInstance⟩
  · intro h
    have hinr : Topology.IsEmbedding
        (Sum.inr : NatUpperSpace → TbeOp4888.Copies HofmannLawsonSpace ⊕ NatUpperSpace) :=
      Topology.IsOpenEmbedding.inr.isEmbedding
    exact NatUpperSpace.not_t1Space hinr.t1Space

end TopologyByExample.OpenProblems.Solutions.TbeOp5133
