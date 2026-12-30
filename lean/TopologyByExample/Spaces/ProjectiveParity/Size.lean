/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ProjectiveParity.Basic
public import TopologyByExample.Spaces.ProjectiveTree.Weight
public import TopologyByExample.Theorems.ProjectiveTree.Diagonal
public import TopologyByExample.Theorems.ProjectiveTree.Delta
public import TopologyByExample.Theorems.SmallDiagonalTests
import TopologyByExample.Cardinals.StandardCompact

/-!
# Weight and diagonal obstructions in the sum

The weight remains aleph one. Both the small diagonal property
and the Δ property would pass to a single summand.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveParity

open SuslinLine

open ProjectiveFree ProjectiveTree OpenProblems.Resolved.FreeTree

local notation "Ω" => OrdinalCombinatorics.OmegaOne

namespace Family

variable (P : Family)

open Cardinal hiding univ
open Cardinals

/-- The sum has the same weight as any one of its summands. -/
theorem weight_eq : weight P.SumSpace = ℵ₁ := by
  have hi : #(Fin 3) ≤ ℵ₁ :=
    (lt_aleph0_of_finite _).le.trans aleph0_lt_aleph_one.le
  refine le_antisymm (Standard.weight_le_of_open_cover aleph0_lt_aleph_one.le hi
    (fun i ↦ range (P.incl i)) (fun i ↦ (P.open_incl i).isOpen_range) ?_ ?_) ?_
  · rintro ⟨i,x⟩
    exact ⟨i,x,rfl⟩
  · intro i
    rw [← weight_homeomorph (P.open_incl i).isEmbedding.toHomeomorph]
    exact (P.part i).weight_upper
  obtain ⟨x⟩ := (inferInstance : Nonempty (P.X 0))
  exact ((P.part 0).characters x).1.symm.le.trans
    (Standard.weight_le_of_embedding (P.open_incl 0).isEmbedding)

/-- In particular, the weight is at most the continuum. -/
theorem weight_bound : WeightAtMostContinuum P.SumSpace :=
  weight_le_continuum_iff.mp (P.weight_eq.le.trans (aleph_one_le_iff.mpr aleph0_lt_continuum))

/-- The sum does not have small diagonal. -/
theorem not_small : ¬ SmallDiagonal P.SumSpace := by
  intro h
  have hi := P.open_incl 0
  exact (P.part 0).presentation.not_small_diagonal (fun _ _ e ↦ e)
    (SmallDiagonal.of_injective hi.continuous hi.injective h)

/-- The sum does not have the Δ property. -/
theorem not_delta : ¬ DeltaSetSpace P.SumSpace := by
  intro h
  have hi := P.open_incl 0
  exact (P.part 0).not_delta (DeltaSetSpace.of_injective hi.continuous hi.injective h)

end Family

/-- Under diamond the cardinality of the example is the continuum. -/
theorem cardinality_c (h : OrdinalCombinatorics.Diamond) :
    Cardinal.mk (family h).SumSpace = Cardinal.continuum :=
  (family h).cardinality.trans h.continuum_hypothesis.symm

end TopologyByExample.ProjectiveParity
