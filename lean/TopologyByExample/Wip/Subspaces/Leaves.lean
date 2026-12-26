/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteLeafExtension
public import TopologyByExample.Theorems.SeparationMore

/-!
# Closed subspaces of semiregular spaces

The finite leaf extension puts a private convergent sequence of isolated
points over every original point. This gives the original space as a closed
nowhere dense subspace. For T₁ spaces the extension is semi-Hausdorff.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SubspaceExperiment

open FiniteLeafExtension

variable {X : Type*} [TopologicalSpace X]

/-- The original space is closed and nowhere dense in its semiregular extension. -/
theorem finite_leaf :
    IsClosedEmbedding (base : X → FiniteLeafExtension X) ∧
      IsNowhereDense (range (base : X → FiniteLeafExtension X)) ∧
      SemiregularSpace (FiniteLeafExtension X) := by
  have hd : Dense (range (base : X → FiniteLeafExtension X))ᶜ := by
    rintro (x | p)
    · refine mem_closure_of_tendsto (tendsto_leaf (tendsto_const_nhds (x := x))) ?_
      exact .of_forall fun _ ⟨_, h⟩ ↦ nomatch h
    exact subset_closure fun ⟨_, h⟩ ↦ nomatch h
  refine ⟨embedding, ?_, inferInstance⟩
  simpa only [compl_compl] using (isClosed_compl_and_isNowhereDense_compl.mpr
    ⟨embedding.isClosed_range.isOpen_compl, hd⟩).2

/-- A T₁ subspace can fail semi-Hausdorffness even in a semi-Hausdorff space. -/
theorem semiHausdorff_finite_leaf [T1Space X] : SemiHausdorffSpace (FiniteLeafExtension X) :=
  SemiHausdorffSpace.of_semiregular

end TopologyByExample.SubspaceExperiment
