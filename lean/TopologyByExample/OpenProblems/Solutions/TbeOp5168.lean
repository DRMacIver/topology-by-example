/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep29E1Witnesses

/-!
# TBE-OP-5168: a regular separable space, neither completely regular nor sequentially compact

We prove that some space is regular and separable but neither completely regular nor sequentially
compact. The witness is the product of the deleted rational Bernstein–Niemytzki corkscrew
`DeletedRatNiemytzkiCorkscrew`, which the library shows is regular, separable and not completely
regular, with `ℝ`. Regularity and separability pass to the product, complete regularity of the
product would pass back to the corkscrew, and sequential compactness of the product would make its
image `ℝ` sequentially compact, hence compact. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5168

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces TopologyByExample.OpenProblems.Solutions.Sweep29E1

/-- TBE-OP-5168 holds: the product of the deleted rational Bernstein–Niemytzki corkscrew with `ℝ` is
regular and separable but neither completely regular nor sequentially compact. -/
theorem proved :
    OtherPropertiesRowMUA4x023RegularAndNotCompletelyRegularAndSeparableAndNoH6EB51E := by
  have := deletedRatNiemytzkiCorkscrew_nonempty
  exact ⟨DeletedRatNiemytzkiCorkscrew × ℝ, inferInstance, fun h ↦
    deletedRatNiemytzkiCorkscrew_not_completelyRegular (completelyRegularSpace_prod_iff.1 h).1,
    inferInstance, inferInstance, not_seqCompactSpace_prod_real⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5168
