/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.WeakDimension.Hierarchy
public import TopologyByExample.OpenProblems.Solutions.WeakDimension.Thin

/-!
# Weak infinite-dimensionality of fibers, products and domains

The three questions about zero-dimensional, finite-dimensional and weakly
infinite-dimensional fibers are equivalent on compact metrizable spaces.
Indeed a strongly infinite-dimensional domain contains a closed strongly
infinite-dimensional subspace on which all the fibers are totally disconnected.
Now restrict the map to this subspace and take its image as codomain.

The common assertion follows from the property C conjecture and implies the
product conjecture. In particular a counterexample to the product conjecture
would also give a weakly infinite-dimensional compactum of positive dimension
without one-dimensional compact subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.CoverTests

open RecentProgress3Part1

open ContinuaAndDimension RecentProgress2

/-- A positive answer to TBE-OP-0699 implies a positive answer to TBE-OP-0253. -/
theorem tbe_op_0699_implies_0253 (h : ZeroDimFiberMapOntoWeaklyInfiniteDim) :
    PolTorunczykWeaklyInfiniteDimFibersAndImageImpliesDomainWid := by
  intro X Y _ _ f _ _ _ _ hf hy hw
  by_contra hn
  obtain ⟨S, hs, hS, ht⟩ := exists_strong_remainder hn
  exact hS (weak_of_light_restriction h hf hy hs fun y ↦
    ht _ (isClosed_singleton.preimage hf).isCompact (hw y))

/-- The weakly infinite-dimensional fiber question is equivalent to the
zero-dimensional fiber question. -/
theorem tbe_op_0253_iff_0699 :
    PolTorunczykWeaklyInfiniteDimFibersAndImageImpliesDomainWid ↔
      ZeroDimFiberMapOntoWeaklyInfiniteDim :=
  ⟨fun h ↦ tbe_op_3375_implies_0699 (tbe_op_0253_implies_3375 h), tbe_op_0699_implies_0253⟩

/-- Allowing all finite dimensions does not change the light-map question. -/
theorem tbe_op_3375_iff_0699 :
    QagtPartQ1.FedorchukFiniteDimMapOntoWidCompactum ↔ ZeroDimFiberMapOntoWeaklyInfiniteDim :=
  ⟨tbe_op_3375_implies_0699, fun h ↦ tbe_op_0253_implies_3375 (tbe_op_0699_implies_0253 h)⟩

/-- The product question follows from the light-map question. -/
theorem tbe_op_0699_implies_0086 (h : ZeroDimFiberMapOntoWeaklyInfiniteDim) :
    ProductWeaklyInfiniteDimCompacta :=
  tbe_op_0253_implies_0086 (tbe_op_0699_implies_0253 h)

/-- The property C conjecture is equivalent to stability at every finite step
together with passage from all finite steps to property C. -/
theorem tbe_op_0090_iff_hierarchy :
    PolTorunczykWeaklyInfiniteDimCompactHasPropertyC ↔
      Opit2Ch57To70.FedorchukCompactMetricCEqOmegaC ∧
      Opit2Ch57To70.FedorchukCompactMetricMCStability :=
  tbe_op_0090_iff.trans (tbe_op_0091_iff.symm.trans tbe_op_0091_iff_hierarchy)

/-- The property C conjecture implies the product conjecture. -/
theorem tbe_op_0090_implies_0086 (h : PolTorunczykWeaklyInfiniteDimCompactHasPropertyC) :
    ProductWeaklyInfiniteDimCompacta :=
  tbe_op_0253_implies_0086 (tbe_op_0091_implies_0253 (tbe_op_0091_iff.mpr (tbe_op_0090_iff.mp h)))

/-- A counterexample to the product conjecture implies the existence requested in
TBE-OP-0490. -/
theorem tbe_op_0490_of_not_0086 (h : ¬ ProductWeaklyInfiniteDimCompacta) :
    WeaklyInfiniteDimCompactumNoOneDimSubcompactum :=
  tbe_op_0490_of_not_0091 fun hc ↦ h (tbe_op_0253_implies_0086 (tbe_op_0091_implies_0253 hc))

end TopologyByExample.OpenProblems.CoverTests
