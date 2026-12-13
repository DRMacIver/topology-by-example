/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.Theorems.CompactHausdorffBatch3Transfers

/-!
# TBE-OP-5758: the bouquet of pseudo-arcs over the split interval is hereditarily separable

We prove `FrontierMined.PartialMatchSplitIntervalPseudoArcHasHereditarilySeparable`. The space is
the one-point compactification of the complement, in the product of the split interval and the
pseudo-arc, of the fibre over the origin of the pseudo-arc. The split interval is a separable
linearly ordered space, hence hereditarily separable; its product with the second countable
pseudo-arc is hereditarily separable, and so are the subspace and its one-point
compactification. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5758

open Set Filter Topology
open TopologyByExample TopologyByExample.OpenProblems TopologicalSpace SplitIntervalPseudoArc
  SuslinCantorCone

/-- A space embedded in a hereditarily separable space is hereditarily separable. -/
theorem hereditarilySeparableSpace_of_isEmbedding {A B : Type*} [TopologicalSpace A]
    [TopologicalSpace B] {f : A → B} (hf : IsEmbedding f) [HereditarilySeparableSpace B] :
    HereditarilySeparableSpace A :=
  ⟨fun T ↦ by
    let e := (hf.comp (IsEmbedding.subtypeVal : IsEmbedding ((↑) : T → A))).toHomeomorph
    have := HereditarilySeparableSpace.out (range (f ∘ ((↑) : T → A)))
    exact e.symm.surjective.denseRange.separableSpace e.symm.continuous⟩

attribute [local instance] origin in
/-- The bouquet of pseudo-arcs over the split interval is hereditarily separable. -/
theorem hereditarilySeparableSpace : HereditarilySeparableSpace Space := by
  have : HereditarilySeparableSpace DoubleArrow :=
    CompactHausdorff.linearlyOrderable_separable_hereditarilySeparable
      ⟨inferInstance, inferInstance⟩
  have : HereditarilySeparableSpace (DoubleArrow × PseudoArcConstruction.Space) :=
    CompactHausdorff.product_hereditarilySeparable_of_secondCountable_right
  have : HereditarilySeparableSpace ↥(bottomFiber DoubleArrow PseudoArcConstruction.Space)ᶜ :=
    hereditarilySeparableSpace_of_isEmbedding IsEmbedding.subtypeVal
  exact CompactHausdorff.onePoint_hereditarilySeparable_iff.2 inferInstance

/-- TBE-OP-5758: the bouquet of pseudo-arcs over the split interval is hereditarily separable. -/
theorem proved : FrontierMined.PartialMatchSplitIntervalPseudoArcHasHereditarilySeparable :=
  hereditarilySeparableSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5758
