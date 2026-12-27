/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.NormingCoordinates
public import TopologyByExample.Theorems.BanachCK.C0VectorReindex
public import TopologyByExample.Theorems.BanachCK.LipschitzRank
import TopologyByExample.Theorems.CantorBendixsonRank
import TopologyByExample.Theorems.Disconnectedness

/-!
# Incomparable function spaces with isometric duals and the same Lipschitz type

Suppose K is compact Hausdorff, separable, uncountable and of finite
Cantor–Bendixson rank. For any nonzero separable coefficient space E,
the spaces C(K,E) and c₀(K,E) have linearly isometric duals and are
homogeneously bi-Lipschitz equivalent. Neither space embeds linearly
and topologically in the other. In the direction from c₀(K,E) even
injectivity and density of range are separately impossible.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Topology TopologicalSpace
open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK

open Banach

variable {K I : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
  [FiniteCantorBendixsonRankSpace K] [TopologicalSpace I] [DiscreteTopology I]
  {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [SeparableSpace E] [Nontrivial E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- Separability detects countability of compacta of finite rank. -/
theorem separableSpace_iff_countable_of_finiteRank :
    SeparableSpace C(K, E) ↔ Countable K := by
  obtain ⟨e, -⟩ := homogeneous_c0_of_finiteRank E K
  let r := WithTopology.equiv K ⊥
  constructor
  · intro h
    have : SeparableSpace C₀(WithDiscreteTopology K, E) := e.symm.isEmbedding.separableSpace
    have : Countable (WithDiscreteTopology K) := separableSpace_c0_iff_countable.mp this
    exact r.symm.injective.countable
  intro h
  have : Countable (WithDiscreteTopology K) := r.injective.countable
  have : SeparableSpace C₀(WithDiscreteTopology K, E) := separableSpace_c0_iff_countable.mpr this
  exact e.isEmbedding.separableSpace

variable [SeparableSpace K] [Uncountable K]

/-- No embedding into c₀ with separable coefficients is possible,
regardless of the number of coordinates. -/
theorem not_isEmbedding_c0_of_finiteRank [SeparableSpace F]
    (T : C(K, E) →L[ℝ] C₀(I, F)) : ¬ IsEmbedding T := by
  intro ht
  have h := ((hasCountableNormingFamily_of_separable E).continuousMap K)
    |>.separableSpace_of_c0_embedding ht
  exact not_countable (separableSpace_iff_countable_of_finiteRank.mp h)

/-- Every bounded linear operator from c₀ with separable coefficients
has nondense range, regardless of the number of coordinates. -/
theorem not_denseRange_c0_of_finiteRank [SeparableSpace F]
    (T : C₀(I, F) →L[ℝ] C(K, E)) : ¬ DenseRange T := by
  intro ht
  have h := ((hasCountableNormingFamily_of_separable E).continuousMap K)
    |>.separableSpace_of_c0_denseRange ht
  exact not_countable (separableSpace_iff_countable_of_finiteRank.mp h)

/-- The homogeneous Lipschitz type and the linear isometry type of the
dual can agree when neither space embeds linearly in the other. -/
theorem incomparable_c0_of_finiteRank (e : K ≃ I) (E : Type*) [NormedAddCommGroup E]
    [NormedSpace ℝ E] [SeparableSpace E] [Nontrivial E] :
    HomogeneousBiLipschitzEquivalent C(K, E) C₀(I, E) ∧
      Nonempty ((C(K, E) →L[ℝ] ℝ) ≃ₗᵢ[ℝ] (C₀(I, E) →L[ℝ] ℝ)) ∧
      (∀ T : C(K, E) →L[ℝ] C₀(I, E), ¬ IsEmbedding T) ∧
      ∀ S : C₀(I, E) →L[ℝ] C(K, E), ¬ Injective S ∧ ¬ DenseRange S := by
  have : ScatteredSpace K := scatteredSpace_of_finiteCantorBendixsonRankSpace
  let r := (WithTopology.equiv K ⊥).trans e
  refine ⟨(homogeneous_c0_of_finiteRank E K).trans
    (.of_equiv (C0.reindex (𝕜 := ℝ) r)), ⟨vectorDualReindexZeroAtInfty e E⟩,
    not_isEmbedding_c0_of_finiteRank, fun S ↦ ⟨fun hs ↦ ?_, not_denseRange_c0_of_finiteRank S⟩⟩
  have : Countable I := ((hasCountableNormingFamily_of_separable E).continuousMap K)
    |>.countable_of_c0_injection hs
  exact not_countable e.injective.countable

end TopologyByExample.BanachCK
