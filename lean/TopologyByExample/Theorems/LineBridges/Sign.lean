/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Direction

/-!
# An injective path cannot reverse direction

Two local expressions agree up to a translation on a common
subinterval. Since the parameter interval is connected, their
direction is the same along the entire path.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Pattern

open scoped unitInterval

variable {J : Type} (P : Pattern J) {p : I → P.Space}

/-- The same parameter cannot have increasing and decreasing coordinates. -/
theorem disjoint_directions (hi : Injective p) :
    Disjoint (P.oriented p StrictMonoOn) (P.oriented p StrictAntiOn) := by
  apply disjoint_left.mpr
  rintro t ⟨V, hv, z, f, hc, he, hf⟩ ⟨W, hw, z', g, hd, hk, hg⟩
  obtain ⟨s, ⟨a, ha⟩, ⟨b, hb⟩⟩ :=
    ((P.local_translation hi hv hc he).and (P.local_translation hi hw hd hk)).exists
  let good (u : I) := u ∈ V ∧ u ∈ W ∧ a + f u = b + g u
  have near : ∀ᶠ u in 𝓝 s, good u := by
    filter_upwards [ha, hb] with u hu hu'
    exact ⟨hu.1, hu'.1, P.rows.base_injective (hu.2.symm.trans hu'.2)⟩
  have contra (u v : I) (hu : good u) (hv : good v) (h : u < v) : False := by
    have hl := add_lt_add_right (hf hu.1 hv.1 h) a
    rw [hu.2.2, hv.2.2] at hl
    exact (add_lt_add_right (hg hu.2.1 hv.2.1 h) b).not_ge hl.le
  have hs := mem_of_mem_nhds near
  obtain ⟨u, hu, hn⟩ := ((near.filter_mono nhdsWithin_le_nhds).and
    (show ∀ᶠ u in 𝓝[≠] s, u ≠ s from self_mem_nhdsWithin)).exists
  exact (lt_or_gt_of_ne hn).elim (contra u s hu hs) (contra s u hs hu)

/-- The connected parameter interval admits only one direction. -/
theorem one_direction (hp : Continuous p) (hi : Injective p) {s t : I}
    (hs : s ∈ P.oriented p StrictMonoOn) (ht : t ∈ P.oriented p StrictAntiOn) : False := by
  obtain ⟨u, _, hu, hu'⟩ := isPreconnected_univ _ _ (P.open_oriented p StrictMonoOn)
    (P.open_oriented p StrictAntiOn) (P.cover_oriented hp hi)
    ⟨s, mem_univ _, hs⟩ ⟨t, mem_univ _, ht⟩
  exact disjoint_left.mp (P.disjoint_directions hi) hu hu'

end Pattern

end TopologyByExample.LineBridges
