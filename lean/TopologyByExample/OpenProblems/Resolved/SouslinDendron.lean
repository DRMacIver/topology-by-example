/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
public import TopologyByExample.Axioms.Independence.BinarySouslinTree
import TopologyByExample.OpenProblems.Resolved.SouslinArcTree
import TopologyByExample.Theorems.Separation

/-!
# A locally path connected nonseparable compactum from a Souslin tree

If there is a Souslin tree, then the dendron of the corresponding arc tree is a compact hereditarily
Lindelöf Hausdorff space, hence perfectly normal. It is locally path connected and not separable.
So the existence of a perfectly normal, locally path connected, σ-compact space that is not
separable is consistent with ZFC.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SouslinDendron

/-- **TBE-OP-11676**: if there is a Souslin tree, then there is a perfectly normal, locally path
connected, σ-compact space that is not separable. -/
theorem op11676 (h : SuslinLine.ExistsBinarySouslinTree) :
    FrontierMined.GeneralObstructionRowMUA11676 := by
  obtain ⟨T⟩ := h
  let P := TreeDendron.arcTree T
  exact ⟨TreeDendron.Space P, inferInstance,
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace, inferInstance,
    TreeDendron.not_separableSpace P inferInstance, inferInstance⟩

/-- There is a Souslin tree in some countable transitive model of ZFC. -/
@[expose] noncomputable def hypothesisConsistent :
    Forcing.ConsistentWithZFC SuslinLine.ExistsBinarySouslinTree :=
  Forcing.binarySouslinTreeIndependentOfZFC.toConsistentWithZFC

end TopologyByExample.OpenProblems.Resolved.SouslinDendron
