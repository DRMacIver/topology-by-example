/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RayPowerMoore
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2

/-!
# The α-expandedness question for Moore spaces

Convert the open covers in the question to a development by centred
neighbourhoods, then apply the closed-ray power argument.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.RayPowerSolution

open PearlTopologyProceedings2 Set Topology

/-- TBE-OP-3837. The lexicographic order pulled back from a ray power suffices. -/
theorem op3837 : ArhangelskiiS13MooreSpaceAlphaExpanded := by
  rintro X t ⟨hr, ht, G, ho, hs⟩
  have aux (n) (x : X) : ∃ U ∈ G n, x ∈ U := by
    apply mem_sUnion.mp
    rw [(ho n).2]
    exact mem_univ _
  choose V hv hx using aux
  have : Develop.Moore X := by
    refine ⟨⟨hr, inferInstance⟩, ⟨V, fun n x ↦ ⟨(ho n).1 _ (hv n x), hx n x⟩, ?_⟩⟩
    intro x U hu
    obtain ⟨W, hw, ho', hp⟩ := mem_nhds_iff.mp hu
    obtain ⟨n, hn⟩ := hs x W ho' hp
    exact ⟨n, fun y hy _ h ↦ hw (hn ⟨_, ⟨hv n y, hy⟩, h⟩)⟩
  exact RayPowers.moore

end TopologyByExample.OpenProblems.Resolved.RayPowerSolution
