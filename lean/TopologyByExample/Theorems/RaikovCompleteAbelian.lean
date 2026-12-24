/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.IsUniformGroup.Defs
public import TopologyByExample.Theorems.SparseTwin005
import Mathlib.Tactic.Group
import Mathlib.Topology.Algebra.IsUniformGroup.Basic

/-!
# Complete abelian topological groups are Raĭkov complete

A Hausdorff abelian topological group that is complete in its group uniformity is closed in every
Hausdorff topological group containing it as a topological subgroup
(`raikovCompleteGroup_multiplicative`). The ambient group need not be abelian.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
as part of the solution of TBE-OP-1575 and TBE-OP-2000. Claude (Anthropic's AI model) moved it to a
module of its own under the same direction.
-/

public section

open Set Filter Topology

universe u

namespace TopologyByExample

/-- A complete Hausdorff uniform abelian group, written multiplicatively, is Raĭkov complete. -/
theorem raikovCompleteGroup_multiplicative (A : Type u) [AddCommGroup A] [UniformSpace A]
    [IsUniformAddGroup A] [CompleteSpace A] [T2Space A] :
    RaikovCompleteGroup (Multiplicative A) := by
  have : T2Space (Multiplicative A) := ‹T2Space A›
  refine ⟨inferInstance, this, ?_⟩
  intro H _ _ φ _ _ hφ
  rw [← closure_subset_iff_isClosed]
  intro z hz
  have hmem : ∀ U ∈ 𝓝 z, (U ∩ range φ).Nonempty := fun U hU =>
    mem_closure_iff_nhds.1 hz U hU
  let F : Filter (Multiplicative A) := comap φ (𝓝 z)
  have hFne : F.NeBot := comap_neBot fun U hU => by
    obtain ⟨w, hwU, x, rfl⟩ := hmem U hU
    exact ⟨x, hwU⟩
  let toA : Multiplicative A → A := Multiplicative.toAdd
  have hFcauchy : Cauchy (Filter.map toA F) := by
    rw [cauchy_iff]
    refine ⟨hFne.map _, ?_⟩
    intro U hU
    rw [uniformity_eq_comap_nhds_zero] at hU
    obtain ⟨V, hV, hVU⟩ := mem_comap.1 hU
    have hV' : (toA ⁻¹' V) ∈ 𝓝 (1 : Multiplicative A) := hV
    rw [hφ.nhds_eq_comap (1 : Multiplicative A)] at hV'
    obtain ⟨W₀, hW₀, hW₀sub⟩ := mem_comap.1 hV'
    have hW₀' : W₀ ∈ 𝓝 (1 : H) := by rwa [map_one] at hW₀
    have hmul : Continuous fun p : H × H => p.1⁻¹ * p.2 :=
      continuous_fst.inv.mul continuous_snd
    have h1 : (fun p : H × H => p.1⁻¹ * p.2) ⁻¹' W₀ ∈ 𝓝 ((1 : H), (1 : H)) :=
      hmul.continuousAt (by simpa using hW₀')
    rw [nhds_prod_eq] at h1
    obtain ⟨W₁, hW₁, W₂, hW₂, hW₁₂⟩ := mem_prod_iff.1 h1
    let W := W₁ ∩ W₂
    have hW : W ∈ 𝓝 (1 : H) := inter_mem hW₁ hW₂
    have hzW : (fun w : H => z⁻¹ * w) ⁻¹' W ∈ 𝓝 z :=
      (continuous_const.mul continuous_id).continuousAt (by simpa using hW)
    refine ⟨toA '' (φ ⁻¹' ((fun w : H => z⁻¹ * w) ⁻¹' W)), ?_, ?_⟩
    · exact Filter.image_mem_map (preimage_mem_comap hzW)
    · rintro ⟨a, b⟩ ⟨⟨x, hx, rfl⟩, ⟨y, hy, rfl⟩⟩
      apply hVU
      have hxy : φ (x⁻¹ * y) ∈ W₀ := by
        rw [map_mul, map_inv]
        have h1' : (z⁻¹ * φ x)⁻¹ * (z⁻¹ * φ y) = (φ x)⁻¹ * φ y := by group
        rw [← h1']
        exact hW₁₂ (mk_mem_prod hx.1 hy.2)
      have hmemV : toA (x⁻¹ * y) ∈ V := hW₀sub hxy
      have hba : toA y - toA x = toA (x⁻¹ * y) := by
        change toA y - toA x = -(toA x) + toA y
        rw [sub_eq_add_neg, add_comm]
      simpa only [mem_preimage, hba] using hmemV
  obtain ⟨a, ha⟩ := CompleteSpace.complete hFcauchy
  have hconv : Tendsto (φ : Multiplicative A → H) F (𝓝 (φ (Multiplicative.ofAdd a))) := by
    have h1 : Tendsto (id : Multiplicative A → Multiplicative A) F
        (𝓝 (Multiplicative.ofAdd a)) := ha
    exact hφ.continuous.continuousAt.tendsto.comp h1
  have hconvz : Tendsto (φ : Multiplicative A → H) F (𝓝 z) := tendsto_comap
  exact ⟨Multiplicative.ofAdd a, tendsto_nhds_unique hconv hconvz⟩

end TopologyByExample
