/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchHedgehog.Dilation
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import Mathlib.Analysis.Convex.Contractible

/-!
# A basis of contractible open sets

Away from the root use short intervals, possibly with a tip.
At the root keep the points whose entire radial segments lie
in a prescribed open neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open scoped unitInterval

theorem interval_at {x : Space} (hx : x ≠ root) {U : Set Space} (hu : U ∈ 𝓝 x) :
    ∃ V ∈ 𝓝 x, IsOpen V ∧ V ⊆ U ∧ ContractibleSpace V := by
  obtain ⟨w, hw⟩ := away hx
  have ho : 0 < coord w x := lt_of_le_of_ne (coord_mem _ _).1 hw.symm
  obtain ⟨T, ht, hs⟩ := (mem_nhds_subtype _ (height w x) _).mp
    ((continuous_arm w).continuousAt (show U ∈ 𝓝 (arm w (height w x)) by rwa [on_arm hw]))
  obtain ⟨a, b, hm, hh⟩ := mem_nhds_iff_exists_Ioo_subset.mp
    (inter_mem ht (isOpen_Ioi.mem_nhds ho))
  let V := coord w ⁻¹' Ioo a b
  let J := I ∩ Ioo a b
  have hv : IsOpen V := isOpen_Ioo.preimage (continuous_coord w)
  have hn (y : V) : coord w y.val ≠ 0 := (hh y.property).2.ne'
  refine ⟨V, hv.mem_nhds hm, hv, fun y hy ↦ ?_, ?_⟩
  · rw [← show arm w (height w y) = y from on_arm (hn ⟨y, hy⟩)]
    exact hs (show height w y ∈ Subtype.val ⁻¹' T from (hh hy).1)
  let e : V ≃ₜ J :=
    { toFun := fun y ↦ ⟨coord w y.val, coord_mem _ _, y.property⟩
      invFun := fun t ↦ ⟨arm w ⟨t.val, t.property.1⟩,
        show coord w _ ∈ Ioo a b by simpa using t.property.2⟩
      left_inv := fun y ↦ Subtype.ext (on_arm (hn y))
      right_inv := fun t ↦ Subtype.ext (by simp)
      continuous_toFun := ((continuous_coord _).comp continuous_subtypeVal).subtype_mk _
      continuous_invFun :=
        ((continuous_arm _).comp (continuous_subtypeVal.subtype_mk _)).subtype_mk _ }
  apply e.contractibleSpace_iff.mpr
  exact ((convex_Icc (0 : ℝ) 1).inter (convex_Ioo a b)).contractibleSpace
    ⟨coord w x, coord_mem _ _, hm⟩

theorem locally_contractible : LocalHomotopy.LocalContractible Space := by
  intro x U hu
  by_cases h : x = root
  · subst x
    exact invariant_nhds continuous_shrink shrink_zero shrink_one shrink_mul U hu
  exact interval_at h hu

end TopologyByExample.BranchHedgehog
