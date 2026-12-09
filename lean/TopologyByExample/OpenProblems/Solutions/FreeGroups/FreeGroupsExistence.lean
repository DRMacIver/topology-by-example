/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.FreeGroups.FreeAbelianTopGroup
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

/-!
# Existence of free topological groups over zero-dimensional spaces

For a zero-dimensional `T₀` space `X`, the Markov free topological group `FreeTopGroup X` and the
Markov free abelian topological group `FreeAbelianTopGroup X` satisfy the universal properties
`IsMarkovFreeTopGroup` and `IsFreeAbelianTopGroup` of the open-problem definitions: they are
Hausdorff topological groups, the generator map is a topological embedding, and every continuous
map from `X` to a Hausdorff (commutative) topological group extends uniquely to a continuous
homomorphism.

The Hausdorff hypothesis on the target in those universal properties is not needed for the
existence of the extension; it is simply not used.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample

open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

variable {X : Type} [TopologicalSpace X] [ZeroDimensionalSpace X] [T0Space X]

/-- A zero-dimensional `T₀` space is totally separated. -/
theorem totallySeparatedSpace_of_zeroDimensional : TotallySeparatedSpace X := inferInstance

/-- The Markov free topological group of a zero-dimensional `T₀` space has the universal property
of the Markov free topological group. -/
theorem FreeTopGroup.isMarkovFreeTopGroup :
    IsMarkovFreeTopGroup X (FreeTopGroup X) FreeTopGroup.ι := by
  refine ⟨inferInstance, inferInstance, FreeTopGroup.isEmbedding_ι, ?_⟩
  intro H _ _ hH _ f hf
  let _ := hH
  refine ⟨FreeTopGroup.lift f, ⟨FreeTopGroup.continuous_lift hf, FreeTopGroup.lift_ι f⟩, ?_⟩
  exact fun ψ hψ => FreeTopGroup.hom_ext fun x => (hψ.2 x).trans (FreeTopGroup.lift_ι f x).symm

/-- The Markov free abelian topological group of a zero-dimensional `T₀` space has the universal
property of the Markov free abelian topological group. -/
theorem FreeAbelianTopGroup.isFreeAbelianTopGroup :
    IsFreeAbelianTopGroup X (FreeAbelianTopGroup X) FreeAbelianTopGroup.ι := by
  refine ⟨inferInstance, inferInstance, FreeAbelianTopGroup.isEmbedding_ι, ?_⟩
  intro H _ _ hH _ f hf
  let _ := hH
  refine ⟨FreeAbelianTopGroup.lift f,
    ⟨FreeAbelianTopGroup.continuous_lift hf, FreeAbelianTopGroup.lift_ι f⟩, ?_⟩
  exact fun ψ hψ => FreeAbelianTopGroup.hom_ext fun x =>
    (hψ.2 x).trans (FreeAbelianTopGroup.lift_ι f x).symm

/-- Every zero-dimensional `T₀` space has a Markov free topological group. -/
theorem exists_isMarkovFreeTopGroup :
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (ι : X → G),
      IsMarkovFreeTopGroup X G ι :=
  ⟨FreeTopGroup X, _, _, _, FreeTopGroup.isMarkovFreeTopGroup⟩

/-- Every zero-dimensional `T₀` space has a Markov free abelian topological group. -/
theorem exists_isFreeAbelianTopGroup :
    ∃ (G : Type) (_ : CommGroup G) (_ : TopologicalSpace G) (ι : X → G),
      IsFreeAbelianTopGroup X G ι :=
  ⟨FreeAbelianTopGroup X, _, _, _, FreeAbelianTopGroup.isFreeAbelianTopGroup⟩

end TopologyByExample
