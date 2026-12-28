/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseCubeModel
public import TopologyByExample.Spaces.FiniteLevelsSubspaces

/-!
# Finite subset spaces inside sparse cubes

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.SparseCube

namespace Model

open FiniteLevels

variable {X D Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [Zero Y]
    [T2Space Y] [Nontrivial Y] (M : Model X D Y)

include M

/-- Take two values in each coordinate and prescribe the finite support. -/
theorem finite_band (k n : ℕ) :
    ∃ f : Point D k n → X, IsEmbedding f := by
  obtain ⟨a, ha⟩ := exists_ne (0 : Y)
  let b : Bool → Y := fun c ↦ if c then a else 0
  have hb : IsEmbedding b :=
    (continuous_of_discreteTopology : Continuous b).isClosedEmbedding
      (by intro c d; cases c <;> cases d <;> simp [b, ha, Ne.symm ha]) |>.isEmbedding
  let g (x : Point D k n) (i : D) := b (x.code i)
  have hg : IsEmbedding g := (IsEmbedding.piMap fun _ ↦ hb).comp Point.embedding
  have hm (x : Point D k n) : g x ∈ range M.f := by
    apply M.finite
    refine x.val.finite_toSet.subset fun i hi ↦ ?_
    by_contra h
    exact hi (by simp [g, b, show i ∉ x.val from h])
  choose f hf using hm
  refine ⟨f, (IsEmbedding.of_comp_iff M.embedding).mp ?_⟩
  rwa [show M.f ∘ f = g from funext hf]

variable [Uncountable D]

theorem not_complete : ¬CompletelyNormalSpace X := by
  obtain ⟨_, h⟩ := M.finite_band 1 2
  exact Point.excludes_complete h

theorem not_hereditary : ¬HereditarilyRealcompactSpace X := by
  obtain ⟨_, h⟩ := M.finite_band 1 2
  exact Point.excludes_realcompact h

end Model

end TopologyByExample.SparseCube
