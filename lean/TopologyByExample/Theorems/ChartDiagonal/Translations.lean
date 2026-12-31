/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.PartitionOfUnity

/-!
# Gluing coordinate translations

A family of real functions with continuous pairwise differences can be
replaced, on a paracompact union, by a single function with continuous
difference from each of them. The original functions need not be
continuous.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDiagonal

/-- A common choice of origin for a family of translation coordinates. -/
theorem glue {X ι : Type*} [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X]
    (U : ι → Set X) (hu : ∀ i, IsOpen (U i)) (hc : ∀ x, ∃ i, x ∈ U i)
    (g : ι → X → ℝ)
    (hg : ∀ i j, ContinuousOn (g i - g j) (U i ∩ U j)) :
    ∃ f : X → ℝ, ∀ i, ContinuousOn (f - g i) (U i) := by
  obtain ⟨ρ, hρ⟩ := PartitionOfUnity.exists_isSubordinate isClosed_univ U hu
    (fun x _ ↦ mem_iUnion.mpr (hc x))
  let f (x : X) := ∑ᶠ i, ρ i x * g i x
  refine ⟨f, fun i x hx ↦ ContinuousAt.continuousWithinAt ?_⟩
  obtain ⟨s, V, hv, hs, he⟩ := ρ.exists_finset_nhds_support_subset hρ hu x
  have h : ContinuousAt (fun y ↦ ∑ j ∈ s, ρ j y * ((g j - g i) y)) x := by
    apply tendsto_finsetSum
    intro j hj
    have hxj := mem_iInter₂.mp (hs (mem_of_mem_nhds hv)) j hj
    exact (ρ j).continuous.continuousAt.mul
      ((hg j i).continuousAt (((hu j).inter (hu i)).mem_nhds ⟨hxj, hx⟩))
  apply h.congr
  filter_upwards [hv] with y hy
  have hsum : ∑ j ∈ s, ρ j y = 1 := by
    rw [← finsum_eq_sum_of_support_subset _ (he y hy)]
    exact ρ.sum_eq_one (mem_univ y)
  have hval : f y = ∑ j ∈ s, ρ j y * g j y := by
    apply finsum_eq_sum_of_support_subset
    exact fun j h ↦ he y hy (left_ne_zero_of_mul (show ρ j y * g j y ≠ 0 from h))
  simp only [Pi.sub_apply, mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, hsum,
    one_mul, hval]

end TopologyByExample.ChartDiagonal
