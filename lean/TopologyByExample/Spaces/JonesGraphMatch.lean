/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphGenerated
public import TopologyByExample.Spaces.JonesGraphCH

/-!
# A countable dense homogeneous Jones graph under CH

The cycle tests allow the enlargement of the countable group at
every matching request. The remaining requests put the graph
through the prescribed closed sets and exclude order reversal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

open Cardinal

theorem Stage.can_match : Stage.CanMatch := by
  intro p hp D E hD hE
  obtain ⟨hc, hs⟩ := Stage.small_iff.mp hp
  let a : Frame := ⟨p.maps, p.closed, hc, D, E⟩
  let r : Room a := ⟨p.graph, p.stable, hs, hD, hE, Draft.start, ∅, finite_empty,
    fun _ h ↦ h.elim⟩
  obtain ⟨J, S, hS, d, hf, hb⟩ := Frame.match_all r
  obtain ⟨H, hH, hd, hg, hG, h⟩ := hf.generate hb
  exact ⟨⟨H, S, hG, h⟩, ⟨hH, hS⟩, Stage.small_iff.mpr ⟨hg, hf.countable⟩,
    _, hd, hf.matches_sets⟩

/-- Under CH some countable dense homogeneous Jones graph has
only increasing self-homeomorphisms on its horizontal axis. -/
theorem exists_increasing (ch : continuum.{0} = ℵ₁) :
    ∃ A : Example, CountableDenseHomogeneousSpace A.graph ∧ Oriented A :=
  Stage.construct ch Stage.can_match

end TopologyByExample.JonesGraph
