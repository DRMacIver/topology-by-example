/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Asplund.Scattered
public import TopologyByExample.Theorems.BanachCK.VectorDual
import TopologyByExample.Theorems.BanachCK.SeparableFactor
import TopologyByExample.Theorems.ScatteredImages
import TopologyByExample.Theorems.Banach.Sequence.Separable

/-!
# The Asplund criterion for C(K,E)

For a nonempty compact Hausdorff space K and a nonzero real normed space E,
C(K,E) is Asplund exactly when K is scattered and E is Asplund.

A separable subspace factors through continuous functions on a compact
metrizable quotient with values in a separable closed subspace of E.
If K is scattered the quotient is countable, and the dual of the resulting
function space is a countable ℓ₁ sum of separable spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Banach

open BanachCK

variable {K E F : Type*} [TopologicalSpace K] [CompactSpace K]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- Asplund spaces pass the property to closed isometric subspaces. -/
theorem IsAsplund.of_closed_isometry (h : IsAsplund E) (i : F →ₗᵢ[ℝ] E)
    (hi : IsClosedEmbedding i) : IsAsplund F := by
  intro V hv _
  let j := i.comp V.subtypeₗᵢ
  have hj : IsClosedEmbedding j := hi.comp hv.isClosedEmbedding_subtypeVal
  have : SeparableSpace (StrongDual ℝ (LinearMap.range j.toLinearMap)) :=
    h _ hj.isClosed_range (isSeparable_range j.continuous).separableSpace
  exact separableSpace_dual_of_isometry j.equivRange.toLinearIsometry

/-- In the countable scattered case the dual is separable whenever E has separable dual. -/
theorem separableSpace_dual_continuousMap [T2Space K] [ScatteredSpace K] [Countable K]
    [SeparableSpace (StrongDual ℝ E)] : SeparableSpace (StrongDual ℝ C(K, E)) := by
  have : SeparableSpace (lp (fun _ : K ↦ (E →L[ℝ] ℝ)) 1) :=
    separableSpace_lp (by simp)
  exact (vectorDualEquivL1 K E).isometry.isEmbedding.separableSpace

/-- Continuous functions on scattered compacta with Asplund values are Asplund. -/
theorem IsAsplund.continuousMap [ScatteredSpace K] (h : IsAsplund E) :
    IsAsplund C(K, E) := by
  intro W _ _
  obtain ⟨V, hv, hs, j, -⟩ := exists_separable_restriction W.subtypeₗᵢ
  have : SeparableSpace (StrongDual ℝ V) := h V hv hs
  obtain ⟨Y, _, q, hq, hsurj, k, -⟩ := exists_metrizable_factorization j
  have : ScatteredSpace Y := ScatteredSpace.of_continuous_surjective hq hsurj
  have : Countable Y := ScatteredSpace.countable
  have : SeparableSpace (StrongDual ℝ C(Y, V)) := separableSpace_dual_continuousMap
  exact separableSpace_dual_of_isometry k

/-- Constant functions are a closed isometric copy of the value space. -/
theorem IsAsplund.of_continuousMap [Nonempty K] (h : IsAsplund C(K, E)) : IsAsplund E := by
  obtain ⟨x⟩ := ‹Nonempty K›
  let i : E →ₗᵢ[ℝ] C(K, E) :=
    { toLinearMap := (ContinuousLinearMap.const ℝ K).toLinearMap
      norm_map' v := le_antisymm
        ((ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun _ ↦ le_rfl)
        ((ContinuousMap.const K v).norm_coe_le_norm x) }
  have he : Function.LeftInverse (fun f : C(K, E) ↦ f x) i := fun _ ↦ rfl
  exact h.of_closed_isometry i (he.isClosedEmbedding (continuous_eval_const x) i.continuous)

variable [T2Space K]

/-- A unit vector in E gives a closed isometric copy of the real function space. -/
theorem IsAsplund.scatteredSpace_of_continuousMap [Nontrivial E] (h : IsAsplund C(K, E)) :
    ScatteredSpace K := by
  obtain ⟨u, hu⟩ := exists_ne (0 : E)
  let v := ‖u‖⁻¹ • u
  have hv : ‖v‖ = 1 := norm_smul_inv_norm (𝕜 := ℝ) hu
  let T := multiplyBy (ContinuousMap.const K v)
  have ht (f : C(K, ℝ)) (x : K) : ‖T f x‖ = ‖f x‖ := by
    change ‖f x • v‖ = ‖f x‖
    rw [norm_smul, hv, mul_one]
  have he (f : C(K, ℝ)) : ‖T f‖ = ‖f‖ := by
    exact le_antisymm
      ((ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun x ↦
        (ht f x).trans_le (f.norm_coe_le_norm x))
      ((ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun x ↦
        (ht f x).symm.trans_le ((T f).norm_coe_le_norm x))
  let i : C(K, ℝ) →ₗᵢ[ℝ] C(K, E) := ⟨T.toLinearMap, he⟩
  exact (h.of_closed_isometry i i.isometry.isClosedEmbedding).scatteredSpace

/-- The vector-valued Asplund criterion. -/
theorem isAsplund_continuousMap_iff [Nonempty K] [Nontrivial E] :
    IsAsplund C(K, E) ↔ ScatteredSpace K ∧ IsAsplund E :=
  ⟨fun h ↦ ⟨h.scatteredSpace_of_continuousMap, h.of_continuousMap⟩,
    fun ⟨_, h⟩ ↦ h.continuousMap⟩

/-- The scalar Asplund criterion, including the empty compactum. -/
theorem isAsplund_continuousMap_real_iff : IsAsplund C(K, ℝ) ↔ ScatteredSpace K :=
  ⟨IsAsplund.scatteredSpace, fun _ ↦ (isAsplund_of_separableDual ℝ).continuousMap⟩

end TopologyByExample.Banach
