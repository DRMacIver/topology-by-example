/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianLevelModels
public import TopologyByExample.Theorems.ArtinianLineActions
import TopologyByExample.Theorems.GenericPoints
import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# Changing the dimension of a finite rigid space

Put a sufficiently long chain before a finite rigid space of dimension
greater than one. This keeps the space rigid, keeps a closed subspace of
dimension greater than one and supplies a contraction. The length forces
the product with a prescribed finite rigid space to stay rigid.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.ArtinianSpace

open ArtinianEnds

universe u

/-- A finite rigid T₀ space can be multiplied by a finite contractible
factor so that the product stays rigid but has dimension greater than one.
The required factor can be built from any finite rigid T₀ space of
dimension greater than one. -/
theorem rigid_high_factor (S : Type u) {M : Type u} [TopologicalSpace S] [TopologicalSpace M]
    [Nonempty S] [Finite S] [T0Space S] [RigidSpace S]
    [Nonempty M] [Finite M] [T0Space M] [RigidSpace M] (hd : ¬ DimAtMostOneSpace M) :
    ∃ (C : Type u) (_ : TopologicalSpace C),
      Finite C ∧ T0Space C ∧ ContractibleSpace C ∧ RigidSpace (S × C) ∧
      ¬ DimAtMostOneSpace (S × C) := by
  obtain ⟨Z, t, hf, ht, ha, hr, h⟩ := Levels.segment (Nat.card S)
  have : ArtinianSpace M := inferInstanceAs (WellFoundedLT (TopologicalSpace.Opens M))
  have hc := End.initial (T := M) h
  have : HasGenericPoint (End Z M) := End.generic_of_initial hc
  have : ContractibleSpace (End Z M) := HasGenericPoint.contractible
  have : RigidSpace (End Z M) := End.rigid
  have hn : ¬ DimAtMostOneSpace (End Z M) :=
    fun _ ↦ hd (PolishSpaces.dimAtMostOneSpace_of_isClosedEmbedding (End.high_closed (Z := Z)))
  exact ⟨End Z M, inferInstance, Finite.of_injective _ End.equivSum.injective, inferInstance,
    inferInstance, (InitialChain.actions (X := S) hc).2.2.1 inferInstance inferInstance,
    PolishSpaces.prod_not_dimAtMostOne_of_right hn⟩

end TopologyByExample.ArtinianSpace
