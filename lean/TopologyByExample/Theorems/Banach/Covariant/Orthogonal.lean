/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Covariant.WeightedEmbedding
import TopologyByExample.Theorems.Banach.Covariant.TreeAction
import TopologyByExample.Theorems.Banach.Covariant.AffineObstruction
import TopologyByExample.Theorems.Banach.Covariant.PowerContinuity

/-!
# Uniform Hilbert embeddings need not give orthogonal representations

Take the affine group of the countable power of the tree shear action
on a Hilbert sum. Pair the translation coordinate with a weighted orbit
of the product group to obtain the uniform embedding. The sequence of
unit translations in the shear direction excludes a strong operator
embedding into the orthogonal group of any real Hilbert space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology TopologicalSpace
open scoped TopologyByExample.Banach.Semidirect

namespace TopologyByExample.Banach

open TreeShears UniformlyBoundedAction

/-- Some metrizable group embeds left-uniformly into a real Hilbert space
but admits no orthogonal representation embedding. -/
theorem exists_uniform_hilbert_not_orthogonal :
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
      IsTopologicalGroup G ∧ MetrizableSpace G ∧
      (∃ (H : Type) (_ : NormedAddCommGroup H) (_ : InnerProductSpace ℝ H) (f : G → H),
        CompleteSpace H ∧ InducesLeftUniformity f) ∧
      ∀ (V : Type) [NormedAddCommGroup V] [InnerProductSpace ℝ V] [CompleteSpace V]
        (σ : StrongLinearAction G V), ¬ IsEmbedding (fun g ↦ (σ.act g : V → V)) := by
  classical
  let : TopologicalSpace Γ := ⊥
  let : DiscreteTopology Γ := ⟨rfl⟩
  let π := action.power ℕ 2
  have hc := action.continuous_power (fun _ ↦ continuous_of_discreteTopology)
    ℕ (by simp : (2 : ENNReal) ≠ ⊤)
  refine ⟨π.AffineGroup, inferInstance, inferInstance, π.isTopologicalGroup_affineGroup hc,
    π.metrizableSpace_affineGroup, ?_, ?_⟩
  · refine ⟨WithLp 2 (Vectors ℕ K 2 × Vectors ℕ (Vectors Γ ℝ 2) 2),
      inferInstance, inferInstance, π.affineMap (weightedOrbit weights), inferInstance, ?_⟩
    exact π.inducesLeftUniformity_weightedOrbit
  · intro V _ _ _ σ
    exact shears.not_isEmbedding σ (norm_pos_iff.mp (by rw [norm_x]; exact zero_lt_one))

end TopologyByExample.Banach
