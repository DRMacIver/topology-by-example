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
# TBE-OP-5132: a core-compact $d$-space that is neither locally compact nor $T_D$

We prove `proved :`
`NonHausdorffDomainTheoryRowMUA4x014NotTDAndDSpaceAndCoreCompactAndNotLocaHF31EFB`.
The disjoint sum `Copies HofmannLawsonSpace ⊕ NatTopScottSpace` is a witness:
* Both summands are core-compact $T_0$ $d$-spaces, and these properties transfer across sums.
* `Copies HofmannLawsonSpace` fails to be locally compact, so the sum is not locally compact.
* `NatTopScottSpace` fails to be $T_D$, so the sum is not $T_D$.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5132

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined

/-- There is a core-compact $T_0$ $d$-space that is neither locally compact nor $T_D$:
`Copies HofmannLawsonSpace ⊕ NatTopScottSpace`. -/
public theorem proved :
    NonHausdorffDomainTheoryRowMUA4x014NotTDAndDSpaceAndCoreCompactAndNotLocaHF31EFB := by
  refine ⟨TbeOp4888.Copies HofmannLawsonSpace ⊕ NatTopScottSpace, inferInstance, ?_, ?_, ?_, ?_,
    inferInstance⟩
  · exact coreCompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩
  · exact dSpace_sum_iff.2 ⟨dSpace_of_t1Space, inferInstance⟩
  · exact fun h ↦ TbeOp4888.not_locallyCompactSpace_copies_hofmannLawson
      (locallyCompactSpace_sum_iff.1 h).1
  · exact fun h ↦ NatTopScottSpace.not_tdSpace (tdSpace_sum_iff.1 h).2

end TopologyByExample.OpenProblems.Solutions.TbeOp5132
