/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.Theorems.Accessible.Limit

/-!
# The Nadler–Quinn accessibility problem (TBE-OP-2072)

The catalogue's interval maps provide the pointed frame construction
used in the accessibility theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.PearlTopologyProceedings2

/-- Every point of a chainable metric continuum can be made accessible
in a suitable plane embedding. -/
theorem lewis140NadlerQuinnChainablePointAccessibleEmbedding :
    Lewis140NadlerQuinnChainablePointAccessibleEmbedding := by
  rintro X _ p ⟨⟨⟨_, hc, hn, _⟩, _⟩, h⟩
  refine Accessible.accessible ?_ p
  intro ε hε
  obtain ⟨f, hf, ho, ht⟩ := h ε hε
  exact ⟨f, hf, ho, fun x y he ↦ ht (f y) x y he rfl⟩

end TopologyByExample.OpenProblems.PearlTopologyProceedings2
