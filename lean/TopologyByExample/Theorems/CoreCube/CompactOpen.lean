/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Support

/-!
# Compact-open topology on the supported group

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreCube

namespace Support

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] (H : Support X Y)

attribute [local instance] compactOpenHomeoTopology

/-- Restriction to the supporting space is continuous. -/
theorem continuous_restrict : Continuous H.ext.symm := by
  have h : Continuous (Homeomorph.toContinuousMap : (Y ≃ₜ Y) → C(Y, Y)) :=
    continuous_induced_dom
  have act (g : Y ≃ₜ Y) (x : X) : H.inc (H.ext.symm g x) = g (H.inc x) := by
    rw [← H.act, H.ext.apply_symm_apply]
  rw [continuous_induced_rng]
  refine continuous_iff_continuousAt.mpr fun g ↦ ContinuousMap.tendsto_nhds_compactOpen.mpr ?_
  intro K hK U hU hm
  obtain ⟨V, hV, rfl⟩ := H.closed.isInducing.isOpen_iff.mp hU
  have hmaps : MapsTo g.toContinuousMap (H.inc '' K) V := by
    rintro _ ⟨x, hx, rfl⟩
    change g (H.inc x) ∈ V
    rw [← act]
    exact hm hx
  filter_upwards [ContinuousMap.tendsto_nhds_compactOpen.mp (h.tendsto g) _
    (hK.image H.closed.continuous) _ hV hmaps] with f hf
  intro x hx
  change H.inc (H.ext.symm f x) ∈ V
  rw [act]
  exact hf (mem_image_of_mem _ hx)

/-- Extending by the identity only tests the intersection of a compact set with the support. -/
theorem continuous_extend : Continuous H.ext := by
  have h : Continuous (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) :=
    continuous_induced_dom
  rw [continuous_induced_rng]
  refine continuous_iff_continuousAt.mpr fun g ↦ ContinuousMap.tendsto_nhds_compactOpen.mpr ?_
  intro K hK U hU hm
  have hmaps : MapsTo g.toContinuousMap (H.inc ⁻¹' K) (H.inc ⁻¹' U) := by
    intro x hx
    change H.inc (g x) ∈ U
    rw [← H.act]
    exact hm hx
  filter_upwards [ContinuousMap.tendsto_nhds_compactOpen.mp (h.tendsto g) _
    (H.closed.isCompact_preimage hK) _ (hU.preimage H.closed.continuous) hmaps] with f hf
  intro y hy
  change H.ext f y ∈ U
  by_cases hi : y ∈ range H.inc
  · obtain ⟨x, rfl⟩ := hi
    rw [H.act]
    exact hf hy
  · rw [H.fixed _ _ hi, ← H.fixed g _ hi]
    exact hm hy

include H

theorem compactOpen : CompactOpenHomeoGroup Y ↔ CompactOpenHomeoGroup X := by
  constructor
  · intro h
    refine ⟨?_, ?_⟩
    · convert H.continuous_restrict.comp
        (h.continuous_comp.comp (H.continuous_extend.prodMap H.continuous_extend)) using 1
      funext ⟨f, g⟩
      exact (H.ext.symm_apply_eq.mpr (H.trans f g).symm).symm
    · convert H.continuous_restrict.comp
        (h.continuous_symm.comp H.continuous_extend) using 1
      funext f
      exact (H.ext.symm_apply_eq.mpr (H.symm f).symm).symm
  · intro h
    refine ⟨?_, ?_⟩
    · convert H.continuous_extend.comp
        (h.continuous_comp.comp (H.continuous_restrict.prodMap H.continuous_restrict)) using 1
      funext ⟨f, g⟩
      simp only [Function.comp_apply, Prod.map_fst, Prod.map_snd, H.trans,
        Equiv.apply_symm_apply]
    · convert H.continuous_extend.comp
        (h.continuous_symm.comp H.continuous_restrict) using 1
      funext f
      exact (H.symm _).trans (by rw [H.ext.apply_symm_apply]) |>.symm

end Support

end TopologyByExample.CoreCube
