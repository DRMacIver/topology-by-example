/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TreeDeformation.FixedPoint
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2

/-!
# Bellamy's question on deformations of tree-like continua

The catalogue uses finite open refinements with tree nerves. This is the tree
condition in the fixed-point theorem, so the deformation in the question gives
the required fixed point at time one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions

/-- TBE-OP-2074. Every deformation of a tree-like continuum has a fixed point. -/
theorem lewis27BellamyTreeLikeDeformationFpp :
    PearlTopologyProceedings2.Lewis27BellamyTreeLikeDeformationFpp := by
  rintro X t H ⟨⟨⟨-, hc, hcon, -⟩, hm⟩, ht⟩ hH h₀
  exact TreeDeformation.deformation ht hH h₀

end TopologyByExample.OpenProblems.Solutions
