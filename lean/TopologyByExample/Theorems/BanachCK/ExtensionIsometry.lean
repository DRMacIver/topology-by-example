/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.TensorExtension
public import TopologyByExample.Theorems.BanachCK.HolsztynskiCompact

/-!
# Isometric extension operators and the converse to Holsztyński

Functions on a closed subspace of a compact metrizable space admit a
linear isometric extension. In particular, when the target compactum
is metrizable, the closed-subspace surjection in Holsztyński's theorem
is also sufficient for the existence of a linear isometric embedding.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function Set Topology TopologicalSpace

namespace TopologyByExample.BanachCK

variable {K L : Type*} [TopologicalSpace K] [CompactSpace K]
  [TopologicalSpace L] [CompactSpace L]

/-- Pullback along a continuous surjection preserves the uniform norm. -/
def pullbackIsometry {𝕜 E : Type*} [NontriviallyNormedField 𝕜] [NormedAddCommGroup E]
    [NormedSpace 𝕜 E] (p : C(L, K)) (hp : Surjective p) : C(K, E) →ₗᵢ[𝕜] C(L, E) where
  toFun f := f.comp p
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  norm_map' f := by
    apply le_antisymm
    · exact (ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun y ↦ f.norm_coe_le_norm (p y)
    refine (ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun x ↦ ?_
    obtain ⟨y, rfl⟩ := hp x
    exact (f.comp p).norm_coe_le_norm y

/-- Evaluation formula for the isometric pullback. -/
@[simp]
theorem pullbackIsometry_apply {𝕜 E : Type*} [NontriviallyNormedField 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E] (p : C(L, K)) (hp : Surjective p)
    (f : C(K, E)) (y : L) : pullbackIsometry (𝕜 := 𝕜) p hp f y = f (p y) := rfl

variable (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  [MetrizableSpace L]

/-- The Dugundji extension operator is an isometry, also with Banach coefficients. -/
theorem exists_extensionIsometry {S : Set L} [CompactSpace S] (hc : IsClosed S) :
    ∃ T : C(S, E) →ₗᵢ[ℝ] C(L, E), ∀ f (y : S), T f y = f y := by
  obtain ⟨T, ht, he⟩ := exists_vector_extensionOperator E hc
  refine ⟨⟨T.toLinearMap, fun f ↦ ?_⟩, he⟩
  refine le_antisymm ((T.le_opNorm f).trans (mul_le_of_le_one_left (norm_nonneg _) ht))
    ((ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun y ↦ ?_)
  rw [← he]
  exact (T f).norm_coe_le_norm y

/-- A closed subspace admitting a surjection suffices for an isometric embedding. -/
theorem nonempty_linearIsometry_of_closed_surjection {S : Set L} (hc : IsClosed S)
    {p : S → K} (hp : Continuous p) (hs : Surjective p) :
    Nonempty (C(K, E) →ₗᵢ[ℝ] C(L, E)) := by
  have : CompactSpace S := isCompact_iff_compactSpace.mp hc.isCompact
  obtain ⟨T, -⟩ := exists_extensionIsometry E hc
  exact ⟨T.comp (pullbackIsometry ⟨p, hp⟩ hs)⟩

/-- A topological embedding of compacta induces a linear isometric embedding
of vector-valued function spaces in the same direction. -/
theorem nonempty_linearIsometry_of_isEmbedding {i : K → L} (hi : IsEmbedding i) :
    Nonempty (C(K, E) →ₗᵢ[ℝ] C(L, E)) :=
  nonempty_linearIsometry_of_closed_surjection E
    (isCompact_range hi.continuous).isClosed hi.toHomeomorph.symm.continuous
      hi.toHomeomorph.symm.surjective

/-- For a metrizable target compactum, Holsztyński's condition is necessary and sufficient. -/
theorem nonempty_linearIsometry_iff_closed_surjection [T2Space K] :
    Nonempty (C(K, ℝ) →ₗᵢ[ℝ] C(L, ℝ)) ↔ ∃ (S : Set L) (p : C(S, K)), IsClosed S ∧ Surjective p := by
  constructor
  · rintro ⟨T⟩
    obtain ⟨S, p, hc, hp, -⟩ := holsztynski T
    exact ⟨S, p, hc, hp⟩
  rintro ⟨S, p, hc, hp⟩
  exact nonempty_linearIsometry_of_closed_surjection ℝ hc p.continuous hp

end TopologyByExample.BanachCK
