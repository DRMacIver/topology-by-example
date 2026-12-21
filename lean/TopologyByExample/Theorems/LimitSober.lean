/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Sober
public import Mathlib.Order.Filter.Ultrafilter.Defs

/-!
# Quasi-sobriety from ultrafilter limits

Every irreducible closed set is the set of limits of an ultrafilter
containing all of its nonempty relatively open subsets. A limit
specialising to every other limit is therefore a generic point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology

namespace TopologyByExample

/-- A space is quasi-sober if every convergent ultrafilter has a limit
specialising to all its limits. -/
public theorem quasiSober_of_limit {X : Type*} [TopologicalSpace X]
    (h : ∀ (u : Ultrafilter X) (x : X), ↑u ≤ 𝓝 x →
      ∃ y : X, ↑u ≤ 𝓝 y ∧ ∀ z : X, ↑u ≤ 𝓝 z → y ⤳ z) : QuasiSober X := by
  constructor
  intro S hi hc
  obtain ⟨x, hx⟩ := hi.nonempty
  let F : Filter X := {
    sets := {A | ∃ U, IsOpen U ∧ (S ∩ U).Nonempty ∧ S ∩ U ⊆ A}
    univ_sets := ⟨univ, isOpen_univ, ⟨x, hx, trivial⟩, subset_univ _⟩
    sets_of_superset := fun ⟨U, ho, hn, hs⟩ hst ↦ ⟨U, ho, hn, hs.trans hst⟩
    inter_sets := fun ⟨U, hu, hn, ha⟩ ⟨V, hv, hm, hb⟩ ↦
      ⟨U ∩ V, hu.inter hv, hi.2 U V hu hv hn hm, fun _ hz ↦
        ⟨ha ⟨hz.1, hz.2.1⟩, hb ⟨hz.1, hz.2.2⟩⟩⟩ }
  have : F.NeBot := by
    rw [neBot_iff, ne_eq, ← empty_mem_iff_bot]
    rintro ⟨U, _, ⟨z, hz⟩, hs⟩
    exact hs hz
  obtain ⟨u, hu⟩ := Ultrafilter.exists_le F
  have hs : S ∈ (u : Filter X) := hu ⟨univ, isOpen_univ, ⟨x, hx, trivial⟩, inter_subset_left⟩
  have hlim (z : X) (hz : z ∈ S) : ↑u ≤ 𝓝 z := by
    intro A ha
    obtain ⟨U, hsub, ho, hU⟩ := mem_nhds_iff.mp ha
    exact hu ⟨U, ho, ⟨z, hz, hU⟩, inter_subset_right.trans hsub⟩
  obtain ⟨y, hy, hspec⟩ := h u x (hlim x hx)
  have hys : y ∈ S := hc.mem_of_tendsto (tendsto_id'.mpr hy) hs
  exact ⟨y, isGenericPoint_iff_specializes.mpr fun z ↦
    ⟨fun h ↦ h.mem_closed hc hys, fun hz ↦ hspec z (hlim z hz)⟩⟩

end TopologyByExample
