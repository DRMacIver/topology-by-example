/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Rows

/-!
# The bridge topology and its local maps

The old space embeds as an open subspace. At a new point the
two sides together with the point itself give the neighbourhood
filter, and crossing the bridge is a continuous open map.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Rows

variable {Y I : Type} [TopologicalSpace Y] (D : Rows Y I)

/-- The topology with the prescribed neighbourhood filters. -/
instance : TopologicalSpace D.Space := TopologicalSpace.mkOfNhds D.prescription

theorem nhds_eq (x : D.Space) : 𝓝 x = D.prescription x := by
  apply nhds_mkOfNhds
  · rintro (y | b) U hu
    · have hy := mem_of_mem_nhds (show D.base ⁻¹' U ∈ 𝓝 y from hu)
      exact hy
    have hz : 0 ∈ D.cross b ⁻¹' U :=
      mem_of_mem_nhds (show D.cross b ⁻¹' U ∈ 𝓝 0 from hu)
    change D.cross b 0 ∈ U at hz
    rw [D.cross_zero] at hz
    exact hz
  rintro (y | b) U hu
  · exact eventually_eventually_nhds.mpr (show ∀ᶠ z in 𝓝 y, D.base z ∈ U from hu)
  change ∀ᶠ t in 𝓝 (0 : ℝ), U ∈ D.prescription (D.cross b t)
  filter_upwards [eventually_eventually_nhds.mpr
    (show ∀ᶠ s in 𝓝 (0 : ℝ), D.cross b s ∈ U from hu)] with t ht
  rw [← D.prescribe]
  exact ht

theorem open_base : IsOpenEmbedding D.base := by
  have he (y : Y) : map D.base (𝓝 y) = 𝓝 (D.base y) := (D.nhds_eq (D.base y)).symm
  exact .of_continuous_injective_isOpenMap
    (continuous_iff_continuousAt.mpr fun y ↦ (he y).le) D.base_injective
    (isOpenMap_iff_nhds_le.mpr fun y ↦ (he y).ge)

theorem map_cross (b : I × ℕ) (t : ℝ) :
    map (D.cross b) (𝓝 t) = 𝓝 (D.cross b t) :=
  (D.prescribe b t).trans (D.nhds_eq _).symm

theorem cross_continuous (b : I × ℕ) : Continuous (D.cross b) :=
  continuous_iff_continuousAt.mpr fun t ↦ (D.map_cross b t).le

theorem cross_open (b : I × ℕ) : IsOpenMap (D.cross b) :=
  isOpenMap_iff_nhds_le.mpr fun t ↦ (D.map_cross b t).ge

theorem joint_filter (b : I × ℕ) :
    𝓝 (D.joint b) = pure (D.joint b) ⊔ map D.base
      (map (D.chart b) (𝓝[<] 0) ⊔ map (D.chart (step b)) (𝓝[>] 0)) := by
  have hl : D.cross b =ᶠ[𝓝[<] 0] D.base ∘ D.chart b :=
    (eventually_mem_nhdsWithin).mono fun _ ↦ D.left b
  have hr : D.cross b =ᶠ[𝓝[>] 0] D.base ∘ D.chart (step b) :=
    (eventually_mem_nhdsWithin).mono fun _ ↦ D.right b
  calc
    _ = map (D.cross b) (𝓝 0) := D.nhds_eq _
    _ = _ := by
      rw [← pure_sup_nhdsNE (0 : ℝ), ← nhdsLT_sup_nhdsGT, map_sup, map_pure, D.cross_zero,
        map_sup, map_congr hl, map_congr hr, map_sup, map_map, map_map]

end Rows

end TopologyByExample.LineBridges
