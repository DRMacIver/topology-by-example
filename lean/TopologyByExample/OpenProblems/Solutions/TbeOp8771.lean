/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Theorems.EventuallyConstantFunctionallyHausdorff

/-!
# A sequentially compact functionally Hausdorff space that is not Baire (TBE-OP-8771)

The space `TopologyByExample.EventuallyConstantOmegaOneENat.Pt` of eventually constant functions
`ω₁ → ℕ∞` is sequentially compact (hence countably compact) and not Baire. It is functionally
Hausdorff, since the identity onto the topology of pointwise convergence, a subspace of a product
of copies of the completely regular space `ℕ∞`, is a continuous injection.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open TopologyByExample.EventuallyConstantOmegaOneENat

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8771

/-- `Curated100Frontier8771` holds: the space of eventually constant functions `ω₁ → ℕ∞` is
functionally Hausdorff, sequentially compact, and not Baire. -/
theorem curated100Frontier8771 : OpenProblems.FrontierMined.Curated100Frontier8771 :=
  ⟨Pt, inferInstance, functionallyHausdorffSpace, seqCompactSpace, not_baireSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8771
