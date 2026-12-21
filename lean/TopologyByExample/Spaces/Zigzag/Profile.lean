/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Zigzag.Homology
public import TopologyByExample.Spaces.Zigzag.Orbits
public import TopologyByExample.Spaces.Zigzag.Local
public import TopologyByExample.Spaces.Zigzag.Semi
public import TopologyByExample.Spaces.Zigzag.Cover
public import TopologyByExample.Spaces.Zigzag.Size
public import TopologyByExample.Spaces.Zigzag.Limits
public import TopologyByExample.Spaces.Zigzag.Strata
public import TopologyByExample.Theorems.StableCompacts
public import TopologyByExample.Theorems.PrivateLimits
import TopologyByExample.Theorems.LimitSober

/-!
# Limits and the compact-open group on the chain of suspended circles

An ultrafilter with a limit concentrates on a single compact piece.
Any limit there specialises to all the other limits.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Zigzag

/-- The vertex at zero already contains a circle. -/
theorem nonempty : Nonempty Space := ⟨vc 0 1⟩

private theorem concentrate (u : Ultrafilter Space) (x : Space) (hx : ↑u ≤ 𝓝 x) :
    ∃ P ∈ u, Piece P := by
  obtain ⟨S, hs, hp, hn⟩ := locallyFinitePieces x
  obtain ⟨P, h, hm⟩ := (Ultrafilter.finite_sUnion_mem_iff hs).mp (hx hn)
  exact ⟨P, hm, hp P h⟩

private theorem common (u : Ultrafilter Space) (x : Space) (hx : ↑u ≤ 𝓝 x) :
    ∃ y : Space, ↑u ≤ 𝓝 y ∧ ∀ z : Space, ↑u ≤ 𝓝 z → y ⤳ z := by
  obtain ⟨P, h, hp⟩ := concentrate u x hx
  obtain ⟨y, hy, hm⟩ := hp.compact.ultrafilter_le_nhds u (le_principal_iff.mpr h)
  exact ⟨y, hm, fun _ hz ↦ hp.refines h hz hm hy⟩

/-- Compact saturated sets have compact pairwise intersections. -/
theorem coherent : CoherentSpace Space := by
  apply coherentSpace_of_directed_limits
  intro u x y hx hy
  obtain ⟨z, hz, h⟩ := common u x hx
  exact ⟨z, hz, h x hx, h y hy⟩

/-- Every irreducible closed set has a generic point. -/
theorem quasiSober : QuasiSober Space := quasiSober_of_limit common

/-- The compact-open topology gives continuous composition and inversion. -/
theorem compactOpen : CompactOpenHomeoGroup Space := by
  have := locallyCompact
  apply compactOpen_of_stable_compacts
  intro u x hx
  obtain ⟨P, h, hp⟩ := concentrate u x hx
  exact ⟨P, h, hp.compact, hp.stable, fun _ hy hm ↦ hp.refines h hx hm hy⟩

end TopologyByExample.Zigzag
