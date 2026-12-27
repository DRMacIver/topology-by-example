/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Universal.UniversalGroup
public import TopologyByExample.OpenProblems.Resolved.RosenthalRep

/-!
# The two Rosenthal representability questions

TBE-OP-0637 and TBE-OP-0836 are equivalent. The homeomorphism group of
the Hilbert cube is Polish in the compact-open topology. Conversely
every Polish group embeds into it, and restricting a Rosenthal
representation to a topological subgroup preserves representability.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology TopologicalSpace
open TopologyByExample.Banach TopologyByExample.OpenProblems.RecentProgress3Part2

namespace TopologyByExample.OpenProblems.Resolved.RosenthalRepresentations

attribute [local instance] homeomorphTopology

/-- Composition and the identity in TBE-OP-0836 give exactly the group
formulation of Rosenthal representability. -/
theorem op0836_iff_rosenthalRepresentable :
    GlasnerMegrelishviliHomeoHilbertCubeRosenthalRepresentable ↔
      IsRosenthalRepresentable (HilbertCube ≃ₜ HilbertCube) := by
  constructor
  · rintro ⟨V, i, j, π, hV, hs, h1, hm, hc, hi, he⟩
    exact ⟨V, i, j, π, hV, ⟨hs, h1, fun a b ↦ hm b a, hc⟩, hi, he⟩
  · rintro ⟨V, i, j, π, hV, ⟨hs, h1, hm, hc⟩, hi, he⟩
    exact ⟨V, i, j, π, hV, hs, h1, (fun a b ↦ hm b a), hc, hi, he⟩

/-- TBE-OP-0836 already suffices for every second countable Hausdorff group. -/
theorem op0836_implies_rosenthalRepresentable
    (h : GlasnerMegrelishviliHomeoHilbertCubeRosenthalRepresentable)
    (G : Type) [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
    [SecondCountableTopology G] : IsRosenthalRepresentable G := by
  obtain ⟨e, he⟩ := exists_isEmbedding_homeomorph_hilbertCube G
  exact rosenthalRepresentable_of_embedding e he (op0836_iff_rosenthalRepresentable.mp h)

/-- Rosenthal representability of the homeomorphism group of the Hilbert
cube is equivalent to Rosenthal representability of every Polish group. -/
theorem op0836_iff_op0637 :
    GlasnerMegrelishviliHomeoHilbertCubeRosenthalRepresentable ↔
      GlasnerMegrelishviliPolishGroupRosenthalRepresentable :=
  ⟨fun h G _ _ _ _ ↦ op0836_implies_rosenthalRepresentable h G,
    fun h ↦ op0836_iff_rosenthalRepresentable.mpr (h _
      (isTopologicalGroup_homeomorph HilbertCube) polishSpace_homeomorph_hilbertCube)⟩

end TopologyByExample.OpenProblems.Resolved.RosenthalRepresentations
