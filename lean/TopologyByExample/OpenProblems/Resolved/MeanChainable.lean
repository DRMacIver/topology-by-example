/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.Theorems.MeanChainable.Classification

/-!
# Bacon's question on means on arc-like continua (TBE-OP-0940)

Apply the classification of chainable metric continua admitting a mean
to the catalogue formulation using arbitrarily fine interval maps.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.PearlTopologyProceedings2

/-- Every nondegenerate chainable metric continuum with a mean is an arc. -/
theorem charatonikBaconChainableWithMeanIsArc : CharatonikBaconChainableWithMeanIsArc := by
  rintro X _ ⟨⟨⟨_, hc, hn, _⟩, _⟩, h⟩ ⟨m, hm, hd, hs⟩
  let μ : MeanChainable.Mean X := ⟨m, hm, hs, hd⟩
  apply μ.arc
  intro ε hε
  obtain ⟨f, hf, ho, ht⟩ := h ε hε
  exact ⟨f, hf, ho, fun x y he ↦ ht (f y) x y he rfl⟩

end TopologyByExample.OpenProblems.PearlTopologyProceedings2
