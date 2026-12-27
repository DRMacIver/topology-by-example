/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.TensorExtension
import TopologyByExample.Theorems.Banach.Shrinking.Extension

/-!
# Linear extension from compact metrizable subspaces

Let a compact metrizable space L embed in a compact Hausdorff space K.
The distance functions embed L into C(L, ℝ). Extend this embedding to
a map on K by the Banach-valued extension theorem. Its compact metric
image P still contains an embedded copy of L. The linear extension
operator on P followed by pullback to K gives an isometric linear
extension operator on the original pair.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace
open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK

variable (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  {L K : Type*} [TopologicalSpace L] [CompactSpace L] [TopologicalSpace K] [CompactSpace K]

private lemma exists_extension_into_metric [MetrizableSpace K] (e : C(L, K)) (he : Injective e) :
    ∃ S : C(L, E) →L[ℝ] C(K, E), (∀ f, ‖S f‖ ≤ ‖f‖) ∧ ∀ f x, S f (e x) = f x := by
  have hi := e.continuous.isClosedEmbedding he
  have : CompactSpace (range e) := isCompact_iff_compactSpace.mp (isCompact_range e.continuous)
  obtain ⟨T, hT, ht⟩ := exists_vector_extensionOperator E hi.isClosed_range
  let a := hi.isEmbedding.toHomeomorph
  let p := ContinuousMap.compCLM ℝ E a.symm.toContinuousMap
  refine ⟨T.comp p, fun f ↦ ?_, fun f x ↦ ?_⟩
  · have h : ‖p f‖ ≤ ‖f‖ :=
      (ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun z ↦ f.norm_coe_le_norm (a.symm z)
    exact (T.le_opNorm (p f)).trans ((mul_le_of_le_one_left (norm_nonneg _) hT).trans h)
  · exact (ht (p f) (a x)).trans (congrArg f (a.symm_apply_apply x))

variable [MetrizableSpace L] [T2Space K]

/-- An isometric linear extension of Banach-valued continuous functions
from any compact metrizable subspace of a compact Hausdorff space. -/
theorem exists_isometric_extension_of_metrizable_source (i : C(L, K)) (hi : Injective i) :
    ∃ S : C(L, E) →ₗᵢ[ℝ] C(K, E), ∀ f x, S f (i x) = f x := by
  let := metrizableSpaceMetric L
  let d := (⟨fun z ↦ dist z.1 z.2, continuous_fst.dist continuous_snd⟩ : C(L × L, ℝ)).curry
  have hd : Injective d := by
    intro x y h
    have he : dist x y = dist y y := DFunLike.congr_fun h y
    exact dist_eq_zero.mp (he.trans (dist_self _))
  obtain ⟨g, hg, h⟩ := Banach.exists_extension_of_isClosedEmbedding
    (i.continuous.isClosedEmbedding hi) d.continuous
  have : CompactSpace (range g) := isCompact_iff_compactSpace.mp (isCompact_range hg)
  let p : C(K, range g) := ⟨rangeFactorization g, continuous_rangeFactorization_iff.mpr hg⟩
  have he : Injective (p.comp i) := by
    intro x y hxy
    exact hd ((h x).symm.trans ((congrArg Subtype.val hxy).trans (h y)))
  obtain ⟨S, hS, hs⟩ := exists_extension_into_metric E (p.comp i) he
  let T := (ContinuousMap.compCLM ℝ E p).comp S
  have ht (f : C(L, E)) (x : L) : T f (i x) = f x := hs f x
  refine ⟨⟨T.toLinearMap, fun f ↦ le_antisymm ?_ ?_⟩, ht⟩
  · exact ((ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun z ↦
      (S f).norm_coe_le_norm (p z)).trans (hS f)
  · exact (ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun x ↦
      (congrArg norm (ht f x)).symm.trans_le ((T f).norm_coe_le_norm (i x))

/-- The continuous functions on a metrizable compact subspace form a
complemented copy inside the continuous functions on the ambient compactum. -/
theorem hasComplementedEmbedding_of_metrizable_source (i : C(L, K)) (hi : Injective i) :
    HasComplementedEmbedding ℝ C(L, E) C(K, E) := by
  obtain ⟨S, hs⟩ := exists_isometric_extension_of_metrizable_source E i hi
  exact ⟨⟨S.toContinuousLinearMap, ContinuousMap.compCLM ℝ E i,
    ContinuousLinearMap.ext fun f ↦ ContinuousMap.ext (hs f)⟩⟩

/-- The corresponding product decomposition along a compact metrizable subspace. -/
theorem splitRestriction_of_metrizable_source {A : Set K} [CompactSpace A] [MetrizableSpace A]
    (hA : IsClosed A) : Nonempty (C(K, E) ≃L[ℝ] C(A, E) × C₀(↥(Aᶜ), E)) := by
  obtain ⟨S, hs⟩ := exists_isometric_extension_of_metrizable_source E
    (⟨Subtype.val, continuous_subtypeVal⟩ : C(A, K)) Subtype.val_injective
  let e := ContinuousLinearEquiv.equivOfRightInverse (vectorRestrictCLM E A)
    S.toContinuousLinearMap (fun f ↦ ContinuousMap.ext (hs f))
  exact ⟨e.trans ((ContinuousLinearEquiv.refl ℝ _).prodCongr
    (vectorRestrictionKernelEquiv E hA).toContinuousLinearEquiv)⟩

end TopologyByExample.BanachCK
