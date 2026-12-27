/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteLevelsCompact
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# A common finite-support embedding into a real power

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteLevels

namespace Point

variable {D : Type} {k n : ℕ}

/-- The membership functions, regarded as real-valued. -/
def realCode (x : Point D k n) (i : D) : ℝ := if x.code i then 1 else 0

theorem real_embedding : IsEmbedding (realCode (D := D) (k := k) (n := n)) := by
  let f : Bool → ℝ := fun b ↦ if b then 1 else 0
  have hf : IsEmbedding f :=
    (continuous_of_discreteTopology : Continuous f).isClosedEmbedding
      (by intro a b; cases a <;> cases b <;> simp [f]) |>.isEmbedding
  exact (IsEmbedding.piMap fun _ ↦ hf).comp embedding

theorem support_real (x : Point D k n) : support x.realCode = (↑x.val : Set D) := by
  ext i
  simp [realCode, mem_support]

/-- The compact bands embed into the space of functions vanishing at infinity. -/
theorem eberlein : EberleinCompactSpace (Point D 0 n) := by
  refine ⟨inferInstance, inferInstance, D, realCode, real_embedding, fun x ε he ↦ ?_⟩
  apply x.val.finite_toSet.subset
  intro i hi
  rw [← support_real]
  exact fun h ↦ he.not_ge (by simpa [show x.realCode i = 0 from h] using hi)

/-- Every band embeds into the Σ-product of real lines. -/
theorem wgroup : EmbedsInWGroup (Point D k n) := by
  have h (x : Point D k n) : {i | x.realCode i ≠ 0}.Countable := by
    change (support x.realCode).Countable
    rw [support_real]
    exact x.val.countable_toSet
  obtain ⟨_, he⟩ := PointGames.lift_sigma real_embedding h
  have := PointGames.sigma_wgroup (Γ := D)
  exact EmbedsInWGroup.of_embedding he

/-- Binary membership gives a clopen base. -/
theorem zero : ZeroDimensionalSpace (Point D k n) :=
  zeroDimensionalSpace_of_isInducing embedding.isInducing

end Point

end TopologyByExample.FiniteLevels
