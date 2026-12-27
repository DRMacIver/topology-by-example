/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.ExteriorLimits
public import TopologyByExample.Theorems.PlaneTopology.FrontierPuncture

/-!
# Accesses to cut points from the exterior

A boundary point of a locally connected compactum with an exterior
chart disconnects the compactum, or equivalently its frontier, exactly
when at least two rays land there. With countably many exceptions,
a cut point is reached by exactly two rays.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.IsExteriorChart

variable {K : Set ℂ} {φ : ℂ → ℂ} {p : ℂ}

/-- A point of the frontier with just one access is a non-cut point. -/
theorem isPreconnected_sdiff_singleton_iff (h : IsExteriorChart φ K)
    (hk : IsCompact K) [LocallyConnectedSpace K] (hp : p ∈ frontier K) :
    IsPreconnected (K \ {p}) ↔ (landingDirections φ p).Subsingleton := by
  rw [isPreconnected_sdiff_singleton_iff_existsUnique_external_ray hk h.diff h.bij.injOn
    h.bij.image_eq h.infinity hp]
  obtain ⟨z, hz⟩ := (h.nonempty_iff hk).mpr hp
  exact ⟨fun hu _ ha _ hb ↦ hu.unique ha hb, fun hs ↦ ⟨z, hz, fun _ hy ↦ hs hy hz⟩⟩

/-- An exterior chart measures cut points of the frontier as well. -/
theorem isPreconnected_frontier_sdiff_singleton_iff (h : IsExteriorChart φ K)
    (hk : IsCompact K) (hu : IsPreconnected Kᶜ) [LocallyConnectedSpace K]
    (hp : p ∈ frontier K) :
    IsPreconnected (frontier K \ {p}) ↔ (landingDirections φ p).Subsingleton :=
  (isPreconnected_frontier_sdiff_singleton_iff_of_isPreconnected_compl hk hu p).trans
    (h.isPreconnected_sdiff_singleton_iff hk hp)

/-- Every cut point on the frontier has at least two distinct accesses. -/
theorem two_le_encard (h : IsExteriorChart φ K) (hk : IsCompact K)
    [LocallyConnectedSpace K] (hp : p ∈ frontier K) (hc : ¬IsPreconnected (K \ {p})) :
    2 ≤ (landingDirections φ p).encard := by
  obtain ⟨x, hx, y, hy, hxy⟩ := not_subsingleton_iff.mp
    ((h.isPreconnected_sdiff_singleton_iff hk hp).not.mp hc)
  rw [← encard_pair hxy]
  exact encard_mono (insert_subset hx (singleton_subset_iff.mpr hy))

/-- Only countably many cut points have a number of accesses different from two. -/
theorem countable_exceptional_cuts (h : IsExteriorChart φ K) (hk : IsCompact K)
    [LocallyConnectedSpace K] :
    {p ∈ frontier K | ¬IsPreconnected (K \ {p}) ∧
      (landingDirections φ p).encard ≠ 2}.Countable :=
  (h.countable_triple hk).mono fun _ hp ↦
    lt_of_le_of_ne (h.two_le_encard hk hp.1 hp.2.1) hp.2.2.symm

end TopologyByExample.IsExteriorChart
