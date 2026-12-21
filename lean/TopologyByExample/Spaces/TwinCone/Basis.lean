/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinCone.Disk

/-!
# Countability properties of the split disk

At each point, the position and at most one direction determine the
neighbourhood filter. Every section of the projection takes dense subsets
of the ordinary disk to dense subsets of the split disk.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.TwinCone

open FilippovDiskConstructions

/-- The split disk has a countable neighbourhood basis at every point. -/
theorem diskFirst : FirstCountableTopology Disk := by
  constructor
  intro z
  let f : Disk → ℂ := fun w ↦ (proj w).val
  have hf : Continuous f := continuous_subtypeVal.comp continuous_proj
  by_cases hz : z.val.1.val ∈ centres
  · let p : centres := ⟨z.val.1.val, hz⟩
    let g : Disk → ℂ × S1 := fun w ↦ (f w, w.val.2 p)
    have hg : Continuous g :=
      hf.prodMk ((continuous_apply p).comp (continuous_snd.comp continuous_subtypeVal))
    have he : 𝓝 z = comap g (𝓝 (g z)) := by
      refine le_antisymm hg.continuousAt.tendsto.le_comap ?_
      intro U hu
      obtain ⟨W, hw, ho, hzw⟩ := mem_nhds_iff.mp hu
      obtain ⟨A, r, ha, hza, hr, hsub⟩ := (exists_basic_nbhd_subset ho hzw).2 p rfl
      exact mem_comap.mpr ⟨Metric.ball p.val r ×ˢ A,
        prod_mem_nhds (Metric.ball_mem_nhds _ hr) (ha.mem_nhds hza), hsub.trans hw⟩
    rw [he]
    infer_instance
  · have he : 𝓝 z = comap f (𝓝 (f z)) := by
      refine le_antisymm hf.continuousAt.tendsto.le_comap ?_
      intro U hu
      obtain ⟨W, hw, ho, hzw⟩ := mem_nhds_iff.mp hu
      obtain ⟨r, hr, hsub⟩ := (exists_basic_nbhd_subset ho hzw).1 hz
      exact mem_comap.mpr ⟨Metric.ball (f z) r, Metric.ball_mem_nhds _ hr, hsub.trans hw⟩
    rw [he]
    infer_instance

private theorem exists_open_preimage {W : Set Disk} (ho : IsOpen W) (hne : W.Nonempty) :
    ∃ V : Set ClosedDisk, IsOpen V ∧ V.Nonempty ∧ proj ⁻¹' V ⊆ W := by
  obtain ⟨z, hz⟩ := hne
  have h := exists_basic_nbhd_subset ho hz
  by_cases hp : z.val.1.val ∈ centres
  · let p : centres := ⟨z.val.1.val, hp⟩
    obtain ⟨A, r, ha, hza, hr, hsub⟩ := h.2 p rfl
    obtain ⟨q, hq, hball⟩ :=
      planeSector_inter_ball_nonempty ⟨_, hza⟩ hr (centres_sub p.property)
    exact ⟨Subtype.val ⁻¹' planeSector p.val A r,
      (isOpen_planeSector _ ha _).preimage continuous_subtypeVal,
      ⟨⟨q, Metric.ball_subset_closedBall hball⟩, hq⟩,
      fun _ hy ↦ hsub (mem_sectorNbhd_of_mem_planeSector hy)⟩
  · obtain ⟨r, hr, hsub⟩ := h.1 hp
    exact ⟨Subtype.val ⁻¹' Metric.ball z.val.1.val r,
      Metric.isOpen_ball.preimage continuous_subtypeVal,
      ⟨proj z, Metric.mem_ball_self hr⟩, hsub⟩

/-- A countable dense subset of the closed disk lifts to one in the split disk. -/
theorem diskSeparable : SeparableSpace Disk := by
  have onto (q : ClosedDisk) : ∃ z : Disk, proj z = q := by
    by_cases hq : q.val ∈ centres
    · exact ⟨liftOn centres_sub ⟨q.val, hq⟩ oneS1, rfl⟩
    · exact ⟨liftOff q hq, rfl⟩
  choose s hs using onto
  obtain ⟨D, hc, hd⟩ := exists_countable_dense ClosedDisk
  refine ⟨s '' D, hc.image _, dense_iff_inter_open.mpr ?_⟩
  intro W ho hne
  obtain ⟨V, hv, hvne, hsub⟩ := exists_open_preimage ho hne
  obtain ⟨q, hq, hqv⟩ := hd.exists_mem_open hv hvne
  exact ⟨s q, hsub (show proj (s q) ∈ V by rwa [hs]), mem_image_of_mem s hq⟩

end TopologyByExample.TwinCone
