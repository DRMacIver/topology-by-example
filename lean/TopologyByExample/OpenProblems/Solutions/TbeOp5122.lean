/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Domains
import TopologyByExample.Spaces.T1CoreCompactCopies
import TopologyByExample.Theorems.DomainTheoryCore

/-!
# TBE-OP-5122: an uncountable core-compact $d$-space that is not locally compact

We prove `proved :`
`NonHausdorffDomainTheoryRowMUA4x003DSpaceAndCoreCompactAndNotLocallyCompaHA10CBC`.
The $T_1$ core-compact non-locally-compact space `Copies HofmannLawsonSpace` from
`TopologyByExample.Spaces.T1CoreCompactCopies` is a witness: every $T_1$ space is a $d$-space
(`dSpace_of_t1Space`), and `Copies HofmannLawsonSpace` surjects onto the uncountable space
`HofmannLawsonSpace`, hence is uncountable.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5122

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined

/-- There is an uncountable core-compact $T_0$ $d$-space that is not locally compact:
`Copies HofmannLawsonSpace`. -/
public theorem proved :
    NonHausdorffDomainTheoryRowMUA4x003DSpaceAndCoreCompactAndNotLocallyCompaHA10CBC := by
  refine ⟨TbeOp4888.Copies HofmannLawsonSpace, inferInstance, inferInstance, ?_,
    dSpace_of_t1Space, TbeOp4888.not_locallyCompactSpace_copies_hofmannLawson, inferInstance⟩
  intro hcnt
  have hsurj : Function.Surjective
      (TbeOp4888.Copies.base : TbeOp4888.Copies HofmannLawsonSpace → HofmannLawsonSpace) :=
    fun x ↦ ⟨⟨x, 0⟩, rfl⟩
  exact HofmannLawsonSpace.not_countable hsurj.countable

end TopologyByExample.OpenProblems.Solutions.TbeOp5122
