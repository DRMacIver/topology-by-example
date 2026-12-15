/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerTail

/-!
# Separable cubes at intermediate indices

For an infinite θ at most the continuum the cube of weight θ is separable.
We use this both in the final-segment refinement and in adjoining a large
independent family of tests at a point of a separable Lindelöf space of size θ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function Filter
open scoped Topology

namespace TopologyByExample.Cardinals

/-- A ccc example of any successor density above θ and at most its power set,
with Lindelöf degree and character θ. -/
theorem exists_plateauTail {θ κ : Cardinal.{0}} (hc : ℵ₀ ≤ θ) (hθ : θ ≤ 𝔠) (hk : θ ≤ κ)
    (hs : Order.succ κ ≤ 2 ^ θ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, Order.succ κ, Order.succ κ, θ, θ, Order.succ κ] := by
  obtain ⟨φ, hφ⟩ := exists_cofinal_cube_embedding hc hk hs
  have : Infinite (FinalSegTop κ φ) := FinalSegTop.infinite (hc.trans hk)
  have : T2Space (FinalSegTop κ φ) := FinalSegTop.t2Space_of_injective φ.injective
  have hpow := (Cardinal.cantor θ).le
  have : Infinite (KatetovDenseSub θ θ) := KatetovDenseSub.infinite hc le_rfl hpow
  have hsk := hk.trans (Order.le_succ κ)
  have hχ : character (FinalSegTop κ φ) ≤ θ :=
    FinalSegTop.character_le.trans (CantorCube.character_eq hc).le
  have hL : lindelofDegree (FinalSegTop κ φ) ≤ θ :=
    FinalSegTop.lindelofDegree_le_weight.trans (CantorCube.weight_eq hc).le
  have hcc : cellularity (FinalSegTop κ φ) ≤ ℵ₀ :=
    (FinalSegTop.cellularity_le_density_of_cofinal hφ).trans
      (CantorCube.density_le_of_le_two_pow le_rfl (hθ.trans Cardinal.two_power_aleph0.ge))
  refine ⟨FinalSegTop κ φ ⊕ KatetovDenseSub θ θ, inferInstance, inferInstance, inferInstance, ?_⟩
  funext i
  rw [classicSixVec_sum, classicSixVec_katetovDenseSub hc le_rfl hpow]
  fin_cases i <;> simp [classicSixVec, hcc, FinalSegTop.density_eq (hc.trans hk),
    FinalSegTop.weight_eq (hc.trans hk) ((CantorCube.character_eq hc).le.trans hsk), hL, hχ,
    FinalSegTop.card_eq (hc.trans hk), hsk]

/-- The independent apex over the union of a countable dense set, the zero
function and the single-coordinate indicators in the Cantor cube. -/
theorem exists_plateauApex {θ : Cardinal.{0}} (hθ : ℵ₀ ≤ θ) (hc : θ ≤ 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, ℵ₀, 2 ^ θ, ℵ₀, 2 ^ θ, θ] := by
  classical
  let D := countableDenseCubeSet θ hc
  obtain ⟨hd, hm⟩ := CountableDenseCube.dense_spec θ hc
  let e (i : θ.out) : CantorCube θ := fun j ↦ decide (j = i)
  let z : CantorCube θ := fun _ ↦ false
  let Y := D ∪ insert z (range e)
  have he : Injective e := by
    intro i j h
    simpa [e] using congrFun h i
  have hy : #Y = θ := by
    refine le_antisymm ?_ ?_
    · have hr : #(range e) ≤ θ := mk_range_le.trans (mk_out θ).le
      have hi : #(insert z (range e) : Set (CantorCube θ)) ≤ θ := mk_insert_le.trans
        ((add_le_add hr (one_le_aleph0.trans hθ)).trans (add_eq_self hθ).le)
      exact (mk_union_le _ _).trans
        ((add_le_add (hm.trans hθ) hi).trans (add_eq_self hθ).le)
    · have hs : range e ⊆ Y := (subset_insert _ _).trans subset_union_right
      exact (mk_out θ).ge.trans ((mk_range_eq e he).ge.trans (mk_le_mk_of_subset hs))
  have : Infinite Y := aleph0_le_mk_iff.mp (hθ.trans hy.ge)
  have hL : lindelofDegree Y = ℵ₀ := by
    have ht' : Tendsto (fun i j : θ.out ↦ decide (j = i)) cofinite
        (𝓝 (fun _ : θ.out ↦ false)) := by
      rw [tendsto_pi_nhds]
      intro i
      apply tendsto_const_nhds.congr'
      filter_upwards [show {i}ᶜ ∈ (cofinite : Filter θ.out) by simp] with j hj
      have hne : i ≠ j := fun h ↦ hj (mem_singleton_iff.mpr h.symm)
      simp [hne]
    have ht : Tendsto e cofinite (𝓝 z) := ht'
    have hD : D.Countable := le_aleph0_iff_set_countable.mp hm
    exact lindelofDegree_eq_aleph0_iff.mpr (isLindelof_iff_lindelofSpace.mp
      (hD.isLindelof.union ht.isCompact_insert_range_of_cofinite.isLindelof))
  have hdY : density Y = ℵ₀ := by
    let E : Set Y := Subtype.val ⁻¹' D
    have hdE : Dense E := by
      rw [dense_iff_inter_open]
      rintro W hw ⟨x, hx⟩
      obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hw
      obtain ⟨y, hyv, hyd⟩ := hd.inter_open_nonempty V hv ⟨x.val, hx⟩
      exact ⟨⟨y, Or.inl hyd⟩, hyv, hyd⟩
    have hE : #E ≤ ℵ₀ := by
      rw [← mk_image_eq_of_injOn _ E Subtype.val_injective.injOn]
      exact (mk_le_mk_of_subset (image_preimage_subset _ _)).trans hm
    exact le_antisymm ((density_le_of_dense hdE).trans (max_le le_rfl hE)) (aleph0_le_density _)
  let w : DiscreteWitness Y :=
    { idx := θ.out
      pt := fun i ↦ ⟨e i, Or.inr (Or.inr (mem_range_self i))⟩
      openSet := fun i ↦ {x | x.val i = true}
      isOpen_openSet := fun i ↦ isOpen_induced_iff.mpr
        ⟨{f : CantorCube θ | f i = true}, IsOpen.preimage
          (continuous_apply i : Continuous fun f : CantorCube θ ↦ f i)
          (isOpen_discrete ({true} : Set Bool)), rfl⟩
      mem_openSet_iff := by
        intro i j
        change decide (j = i) = true ↔ i = j
        simp [eq_comm]
      mk_idx_eq := (mk_out θ).trans hy.symm
      infinite := inferInstance }
  refine ⟨IndepTailApex Y w, inferInstance, inferInstance, inferInstance, ?_⟩
  have hcell := le_antisymm ((cellularity_le_density Y).trans hdY.le) (aleph0_le_cellularity _)
  rw [classicSixVec_indepTailApex, hcell, hdY, hL, card_eq_mk, hy]

end TopologyByExample.Cardinals
