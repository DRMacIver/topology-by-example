/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakMoreSlots
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Compact-open convergence from uniform agreement on one coordinate at a time

For a compact set inside an open one, only finitely many local cylinders
are needed. The coordinate tests on those cylinders can be imposed
eventually all at once.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct.Switch

variable {I G D : Type} [One G] [TopologicalSpace G] {L : Set I}
  {l : Filter D} {f : D → Mixed G L ≃ₜ Mixed G L}

theorem compact_open_of_coords
    (h : ∀ i, ∀ᶠ d in l, ∀ x, (f d x).val i = x.val i) :
    let : TopologicalSpace (Mixed G L ≃ₜ Mixed G L) := compactOpenHomeoTopology _
    Tendsto f l (𝓝 (Homeomorph.refl _)) := by
  intro
  rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen]
  intro K hk U hu hku
  apply hk.induction_on (p := fun S ↦ ∀ᶠ d in l, MapsTo (f d) S U)
  · exact Eventually.of_forall fun _ ↦ mapsTo_empty _ _
  · exact fun _ _ hs h ↦ h.mono fun _ hd ↦ hd.mono_left hs
  · exact fun _ _ hs ht ↦ (hs.and ht).mono fun _ hd ↦ hd.1.union hd.2
  intro x hx
  obtain ⟨S, hs, V, ho, hm, he⟩ := cylinder (x := x) (hu.mem_nhds (hku hx))
  have hv := eventually_box hs x V fun i _ ↦ (ho i).mem_nhds (hm i)
  refine ⟨_, mem_nhdsWithin_of_mem_nhds hv, ?_⟩
  filter_upwards [(eventually_all_finite hs).mpr fun i _ ↦ h i] with d hd
  exact fun y hy ↦ he _ fun i hi ↦ (hd i hi y).symm ▸ hy i hi

theorem compact_open_of_compacts
    (h : ∀ K : Set (Mixed G L), IsCompact K → ∀ᶠ d in l, ∀ x ∈ K, f d x = x) :
    let : TopologicalSpace (Mixed G L ≃ₜ Mixed G L) := compactOpenHomeoTopology _
    Tendsto f l (𝓝 (Homeomorph.refl _)) := by
  intro
  rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen]
  intro K hk U _ hku
  filter_upwards [h K hk] with d hd
  intro x hx
  change f d x ∈ U
  rw [hd _ hx]
  exact hku hx

end TopologyByExample.WeakProduct.Switch
