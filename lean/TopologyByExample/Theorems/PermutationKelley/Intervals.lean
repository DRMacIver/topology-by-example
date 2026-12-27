/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.ContinuousMap.Basic

/-!
# Lifting an interval through a marked monotonicity interval

A point in the inverse image of an interval lies in a closed connected part of that
preimage which either maps onto the interval or contains a partition point. We also
record the minimal closed interval containing a given set and one more point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.PermutationKelley

/-- The smallest closed interval containing the set and the additional point. -/
def hull (K : Set I) (x : I) : Set I :=
  ⋂₀ {J : Set I | IsClosed J ∧ IsPreconnected J ∧ K ⊆ J ∧ x ∈ J}

variable {K J C : Set I} {x : I}

/-- The interval hull is closed. -/
theorem isClosed_hull (K : Set I) (x : I) : IsClosed (hull K x) :=
  isClosed_sInter fun _ h ↦ h.1

/-- The interval hull is connected. -/
theorem isPreconnected_hull (K : Set I) (x : I) : IsPreconnected (hull K x) :=
  isPreconnected_iff_ordConnected.mpr
    (ordConnected_sInter fun _ h ↦ isPreconnected_iff_ordConnected.mp h.2.1)

/-- The interval hull contains the specified set. -/
theorem subset_hull (K : Set I) (x : I) : K ⊆ hull K x :=
  fun _ ht _ h ↦ h.2.2.1 ht

/-- The interval hull contains the extra point. -/
theorem mem_hull (K : Set I) (x : I) : x ∈ hull K x :=
  fun _ h ↦ h.2.2.2

/-- Minimality of the interval hull. -/
theorem hull_minimal (hc : IsClosed J) (hp : IsPreconnected J) (hk : K ⊆ J) (hx : x ∈ J) :
    hull K x ⊆ J := sInter_subset_of_mem ⟨hc, hp, hk, hx⟩

/-- The bonding map permutes a marked subset. Each point is on a monotonicity interval
whose endpoints are marked. No linearity or equal spacing is assumed. -/
structure MarkedMap (C : Set I) (f : I → I) : Prop where
  /-- The marks map bijectively onto themselves. -/
  bijOn : BijOn f C C
  /-- A closed monotonicity interval with marked endpoints through each point. -/
  branch : ∀ z, ∃ a ∈ C, ∃ b ∈ C, z ∈ Icc a b ∧
    (MonotoneOn f (Icc a b) ∨ AntitoneOn f (Icc a b))

private theorem subset_Icc_of_avoids_endpoints (hj : IsPreconnected J)
    {a b t : I} (ht : t ∈ J) (hab : t ∈ Icc a b) (ha : a ∉ J) (hb : b ∉ J) :
    J ⊆ Icc a b := by
  intro s hs
  exact ⟨le_of_not_gt fun h ↦ ha (hj.Icc_subset hs ht ⟨h.le, hab.1⟩),
    le_of_not_gt fun h ↦ hb (hj.Icc_subset ht hs ⟨hab.2, h.le⟩)⟩

/-- A lift through a prescribed point reaches a mark or maps onto the entire interval. -/
theorem MarkedMap.lift_interval {f : I → I} (h : MarkedMap C f) (hf : Continuous f)
    (hj : IsClosed J) (hp : IsPreconnected J) (hx : f x ∈ J) :
    ∃ L : Set I, IsClosed L ∧ IsPreconnected L ∧ x ∈ L ∧ f '' L ⊆ J ∧
      (Disjoint L C → f '' L = J) := by
  obtain ⟨a, ha, b, hb, hab, hm⟩ := h.branch x
  have he : a ≤ b := hab.1.trans hab.2
  let L := Icc a b ∩ f ⁻¹' J
  have hsub : f '' L ⊆ J := image_subset_iff.mpr inter_subset_right
  refine ⟨L, isClosed_Icc.inter (hj.preimage hf), ?_, ⟨hab, hx⟩, hsub, fun hd ↦ ?_⟩
  · apply isPreconnected_iff_ordConnected.mpr
    constructor
    rintro u ⟨hu, hu'⟩ v ⟨hv, hv'⟩ w hw
    have hw' : w ∈ Icc a b := ⟨hu.1.trans hw.1, hw.2.trans hv.2⟩
    refine ⟨hw', ?_⟩
    rcases hm with h | h
    · exact hp.Icc_subset hu' hv' ⟨h hu hw' hw.1, h hw' hv hw.2⟩
    · exact hp.Icc_subset hv' hu' ⟨h hw' hv hw.2, h hu hw' hw.1⟩
  · have hna : f a ∉ J := fun h ↦ Set.disjoint_left.mp hd ⟨left_mem_Icc.mpr he, h⟩ ha
    have hnb : f b ∉ J := fun h ↦ Set.disjoint_left.mp hd ⟨right_mem_Icc.mpr he, h⟩ hb
    have hcov : J ⊆ f '' Icc a b := by
      rcases hm with h | h
      · rw [hf.continuousOn.image_Icc_of_monotoneOn he h]
        exact subset_Icc_of_avoids_endpoints hp hx
          (h.image_Icc_subset (mem_image_of_mem f hab)) hna hnb
      · rw [hf.continuousOn.image_Icc_of_antitoneOn he h]
        exact subset_Icc_of_avoids_endpoints hp hx
          (h.image_Icc_subset (mem_image_of_mem f hab)) hnb hna
    apply hsub.antisymm
    intro t ht
    obtain ⟨u, hu, rfl⟩ := hcov ht
    exact ⟨u, ⟨hu, ht⟩, rfl⟩

end TopologyByExample.PermutationKelley
