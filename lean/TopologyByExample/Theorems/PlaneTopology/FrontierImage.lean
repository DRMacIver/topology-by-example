/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ContinuousOn
public import Mathlib.Topology.Separation.Hausdorff

/-!
# Frontiers under open injections

An open injection carries relative boundary information from the source.
If a continuous extension to the closure has closed image, then it maps
the frontier onto the frontier of the image, with no need for injectivity
on the frontier.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Set Topology

namespace TopologyByExample

/-- An open injection carries relative frontiers onto sets containing the
corresponding relative frontiers of images. -/
theorem inter_frontier_image_inter_subset
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {U : Set X} {f : X → Y}
    (ho : IsOpen U) (hi : InjOn f U) (hop : ∀ V ⊆ U, IsOpen V → IsOpen (f '' V))
    (A : Set X) :
    f '' U ∩ frontier (f '' (U ∩ A)) ⊆ f '' (U ∩ frontier A) := by
  rintro _ ⟨⟨x, hx, rfl⟩, hf⟩
  refine ⟨x, ⟨hx, ?_, ?_⟩, rfl⟩
  · rw [_root_.mem_closure_iff]
    intro W hw hxw
    obtain ⟨_, ⟨y, hy, rfl⟩, z, hz, he⟩ := _root_.mem_closure_iff.mp hf.1 _
      (hop _ inter_subset_left (ho.inter hw)) (mem_image_of_mem f ⟨hx, hxw⟩)
    exact ⟨y, hy.2, hi hz.1 hy.1 he ▸ hz.2⟩
  · intro hxi
    have h := (hop _ inter_subset_left (ho.inter isOpen_interior)).subset_interior_iff.mpr
      (image_mono (inter_subset_inter_right U (interior_subset (s := A))))
    exact hf.2 (h (mem_image_of_mem _ ⟨hx, hxi⟩))

/-- A continuous extension of an open injection to the closure maps the
boundary onto the boundary provided the image of the closure is closed. -/
theorem image_frontier_eq_of_isClosed_image_closure
    {X Y : Type*} [TopologicalSpace X] [T2Space X] [TopologicalSpace Y]
    {U : Set X} {f F : X → Y}
    (ho : IsOpen U) (hi : InjOn f U) (hop : ∀ V ⊆ U, IsOpen V → IsOpen (f '' V))
    (hc : ContinuousOn F (closure U)) (hf : EqOn F f U)
    (hk : IsClosed (F '' closure U)) :
    F '' frontier U = frontier (f '' U) := by
  have him : F '' closure U = closure (f '' U) := by
    rw [← hf.image_eq]
    exact hc.image_closure.antisymm (closure_minimal (image_mono subset_closure) hk)
  rw [(hop _ Subset.rfl ho).frontier_eq, ← him]
  refine Subset.antisymm ?_ ?_
  · rintro _ ⟨x, hx, rfl⟩
    refine ⟨mem_image_of_mem F hx.1, ?_⟩
    rintro ⟨y, hy, he⟩
    have ht : Tendsto F (𝓝[U] x) (𝓝 (f y)) := by
      rw [he]
      exact (hc x hx.1).mono subset_closure
    -- The open injection has a continuous inverse on its image. Hence
    -- approaching x from U would also approach the interior point y.
    have hy' : Tendsto id (𝓝[U] x) (𝓝 y) := by
      rw [tendsto_nhds]
      intro W hw hyw
      have hn := ht ((hop _ inter_subset_left (ho.inter hw)).mem_nhds
        (mem_image_of_mem f ⟨hy, hyw⟩))
      filter_upwards [self_mem_nhdsWithin, hn] with z hz hfz
      obtain ⟨a, ha, heq⟩ := hfz
      exact hi ha.1 hz (heq.trans (hf hz)) ▸ ha.2
    have : NeBot (𝓝[U] x) := mem_closure_iff_nhdsWithin_neBot.mp hx.1
    have hxy := tendsto_nhds_unique (tendsto_id.mono_left nhdsWithin_le_nhds) hy'
    exact hx.2 (ho.interior_eq.symm ▸ (hxy.symm ▸ hy))
  · rintro _ ⟨⟨x, hx, rfl⟩, hno⟩
    exact ⟨x, ⟨hx, fun hi ↦ hno ⟨x, interior_subset hi, (hf (interior_subset hi)).symm⟩⟩, rfl⟩

end TopologyByExample
