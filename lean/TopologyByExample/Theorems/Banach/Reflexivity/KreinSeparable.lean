/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.Barycenter
import TopologyByExample.Theorems.Banach.Reflexivity.Dentability

/-!
# Weak compactness of convex hulls in the separable case

Let K be the weak closure of a norm-separable set in a Banach space.
If K is compact, the inclusion of K has a barycenter map on the dual
of C(K). The image of the dual unit ball under this map is a weakly
compact convex set containing K.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric Topology TopologicalSpace

namespace TopologyByExample.Banach

variable {E K : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

/-- A point mass integrates a function to its value at that point. -/
theorem barycenter_eval [TopologicalSpace K] [CompactSpace K] [T2Space K]
    {f : K → E} (h : Continuous (toWeakSpace ℝ E ∘ f)) (hs : IsSeparable (range f)) (x : K) :
    barycenter h hs (StrongDual.toWeakDual (ContinuousMap.evalCLM ℝ x)) =
      toWeakSpace ℝ E (f x) := by
  apply (toWeakSpace ℝ E).symm.injective
  apply (SeparatingDual.eq_iff_forall_dual_eq (R := ℝ)).mpr
  exact fun φ ↦ pairing_barycenter h hs _ φ

/-- A relatively weakly compact norm-separable set has relatively
weakly compact convex hull. -/
theorem isCompact_weak_closure_convexHull_of_separable {s : Set E}
    (hc : IsCompact (closure (toWeakSpace ℝ E '' s))) (hs : IsSeparable s) :
    IsCompact (closure (toWeakSpace ℝ E '' convexHull ℝ s)) := by
  let K := closure (toWeakSpace ℝ E '' s)
  have : CompactSpace K := isCompact_iff_compactSpace.mp hc
  let f (k : K) := (toWeakSpace ℝ E).symm k.val
  have hf : Continuous (toWeakSpace ℝ E ∘ f) := continuous_subtypeVal
  have hfs : IsSeparable (range f) :=
    (isSeparable_weak_closure hs).mono (range_subset_iff.mpr fun k ↦ k.property)
  let B : Set (WeakDual ℝ C(K, ℝ)) := WeakDual.toStrongDual ⁻¹' closedBall 0 1
  let T := barycenter hf hfs
  have hb : IsCompact (T '' B) := (WeakDual.isCompact_closedBall 0 1).image T.continuous
  have hv : Convex ℝ (T '' B) := by
    let L : WeakDual ℝ C(K, ℝ) →ₗ[ℝ] StrongDual ℝ C(K, ℝ) := WeakDual.toStrongDual.toLinearMap
    have hB : Convex ℝ B := (convex_closedBall (0 : StrongDual ℝ C(K, ℝ)) 1).linear_preimage L
    exact hB.linear_image T.toLinearMap
  refine hb.of_isClosed_subset isClosed_closure (closure_minimal ?_ hb.isClosed)
  refine image_subset_iff.mpr (convexHull_min ?_ (hv.linear_preimage
    (toWeakSpace ℝ E).toLinearMap))
  intro x hx
  let k : K := ⟨toWeakSpace ℝ E x, subset_closure (mem_image_of_mem _ hx)⟩
  refine ⟨StrongDual.toWeakDual (ContinuousMap.evalCLM ℝ k), ?_, barycenter_eval hf hfs k⟩
  change ContinuousMap.evalCLM ℝ k ∈ closedBall (0 : StrongDual ℝ C(K, ℝ)) 1
  rw [mem_closedBall_zero_iff]
  exact ContinuousLinearMap.opNorm_le_bound _ zero_le_one fun g ↦ by
    rw [one_mul]
    exact g.norm_coe_le_norm k

end TopologyByExample.Banach
