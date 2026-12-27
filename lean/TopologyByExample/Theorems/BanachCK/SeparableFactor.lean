/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.Algebra.Module.Basic
public import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.DenseEmbedding

/-!
# Separable subspaces of C(K,E)

A separable subspace of vector-valued continuous functions takes all its
values in one separable closed linear subspace of E. All its functions
also factor through one compact metrizable quotient of K. Both reductions
preserve the uniform norm.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.BanachCK

variable {K E F : Type*} [TopologicalSpace K] [CompactSpace K]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]
  [SeparableSpace F] (i : F →ₗᵢ[ℝ] C(K, E))

/-- All values of a separable family lie in a common separable closed subspace. -/
theorem exists_separable_values :
    ∃ V : Submodule ℝ E, IsClosed (V : Set E) ∧ SeparableSpace V ∧
      ∀ w : F, ∀ x : K, i w x ∈ V := by
  let S := ⋃ n : ℕ, range (i (denseSeq F n))
  have hs : IsSeparable S := isSeparable_iUnion.mpr fun n ↦
    (isCompact_range (i (denseSeq F n)).continuous).isSeparable
  let V := (Submodule.span ℝ S).topologicalClosure
  have hv : IsClosed (V : Set E) := isClosed_closure
  exact ⟨V, hv, (hs.span (R := ℝ)).closure.separableSpace, fun w x ↦
    (denseRange_denseSeq F).induction_on w
      (hv.preimage ((continuous_eval_const x).comp i.continuous))
      (fun n ↦ subset_closure (Submodule.subset_span (mem_iUnion.mpr ⟨n, x, rfl⟩)))⟩

/-- Restrict the codomain to a separable closed subspace without changing the norm. -/
theorem exists_separable_restriction :
    ∃ V : Submodule ℝ E, IsClosed (V : Set E) ∧ SeparableSpace V ∧
      ∃ j : F →ₗᵢ[ℝ] C(K, V), ∀ w x, (j w x : E) = i w x := by
  obtain ⟨V, hv, hs, h⟩ := exists_separable_values i
  let j : F →ₗ[ℝ] C(K, V) :=
    { toFun w := ⟨fun x ↦ ⟨i w x, h w x⟩, (i w).continuous.subtype_mk _⟩
      map_add' w u := ContinuousMap.ext fun x ↦ Subtype.ext
        (congrArg (fun f : C(K, E) ↦ f x) (map_add i w u))
      map_smul' c w := ContinuousMap.ext fun x ↦ Subtype.ext
        (congrArg (fun f : C(K, E) ↦ f x) (map_smul i c w)) }
  refine ⟨V, hv, hs, ⟨j, fun w ↦ ?_⟩, fun w x ↦ rfl⟩
  rw [← i.norm_map w]
  exact le_antisymm
    ((ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun x ↦ (i w).norm_coe_le_norm x)
    ((ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun x ↦ (j w).norm_coe_le_norm x)

/-- All functions in the family factor isometrically through one compact
subspace of a countable product of copies of E. -/
theorem exists_metrizable_factorization :
    ∃ Y : Set (ℕ → E), ∃ _ : CompactSpace Y, ∃ q : K → Y, Continuous q ∧
      Surjective q ∧ ∃ j : F →ₗᵢ[ℝ] C(Y, E), ∀ w x, j w (q x) = i w x := by
  let eval (x : K) (n : ℕ) := i (denseSeq F n) x
  have hc : Continuous eval := continuous_pi fun n ↦ (i (denseSeq F n)).continuous
  let Y := range eval
  have : CompactSpace Y := isCompact_iff_compactSpace.mp (isCompact_range hc)
  let q : K → Y := rangeFactorization eval
  have hq : Continuous q := continuous_rangeFactorization_iff.mpr hc
  have hs : Surjective q := rangeFactorization_surjective
  have hq' := IsQuotientMap.of_surjective_continuous hs hq
  choose r hr using hs
  have he (w : F) (x : K) : i w (r (q x)) = i w x := by
    refine congrFun ((denseRange_denseSeq F).equalizer
      ((continuous_eval_const (r (q x))).comp i.continuous)
      ((continuous_eval_const x).comp i.continuous) (funext fun n ↦ ?_)) w
    exact congrFun (congrArg Subtype.val (hr (q x))) n
  let j : F →ₗ[ℝ] C(Y, E) :=
    { toFun w := ⟨i w ∘ r, hq'.continuous_iff.mpr ((i w).continuous.congr (fun x ↦ (he w x).symm))⟩
      map_add' w u := ContinuousMap.ext fun x ↦
        congrArg (fun f : C(K, E) ↦ f (r x)) (map_add i w u)
      map_smul' c w := ContinuousMap.ext fun x ↦
        congrArg (fun f : C(K, E) ↦ f (r x)) (map_smul i c w) }
  refine ⟨Y, inferInstance, q, hq, hq'.surjective, ⟨j, fun w ↦ ?_⟩, he⟩
  rw [← i.norm_map w]
  refine le_antisymm
    ((ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun y ↦ (i w).norm_coe_le_norm (r y)) ?_
  refine (ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun x ↦ ?_
  rw [← he w x]
  exact (j w).norm_coe_le_norm (q x)

end TopologyByExample.BanachCK
