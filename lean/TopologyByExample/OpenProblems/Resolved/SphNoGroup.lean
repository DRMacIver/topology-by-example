/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SphCentre
public import TopologyByExample.OpenProblems.Resolved.SphCube
import TopologyByExample.Theorems.SevenSphere.Roots

/-!
# Compact simply connected groups do not have dimension seven

Let `G` be a compact metrizable group that is simply connected and locally path-connected. If its
covering dimension is `n + 1`, then a quotient by the kernel of a unitary representation has a Lie
algebra of dimension `n + 1`. This quotient has no nontrivial characters, so the Killing form of its
Lie algebra is nondegenerate, and the dimension is not seven.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. Codex (OpenAI's AI model) adapted it under the direction of David R. MacIver.
-/

public section

open Set Function Topology Module
open TopologyByExample.OpenProblems.Resolved.LieGroups
open scoped Matrix.Norms.L2Operator

namespace TopologyByExample.OpenProblems.Resolved.SevenSphere

/-- A compact simply connected group of covering dimension at most seven has covering dimension at
most six. -/
theorem coveringDimLe_six {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G] [T2Space G] [FirstCountableTopology G] [SimplyConnectedSpace G]
    [LocallyPathConnectedSpace G] (hd : TopologyByExample.CoveringDimLe G 7) :
    TopologyByExample.CoveringDimLe G 6 := by
  by_contra hn
  obtain ⟨N, _, hN, _, L, D, h7⟩ := exists_finrank_eq hd hn
  obtain ⟨ι, _, _, σ, hσ, hi, hu⟩ := hN.exists_faithful
  have : ConnectedSpace (G ⧸ N) := QuotientGroup.mk_surjective.connectedSpace
    QuotientGroup.continuous_mk
  refine TopologyByExample.SevenSphere.finrank_ne_seven
    (killingForm_nondegenerate (D := D) hσ hi hu ?_) h7
  refine central_eq_zero hσ hi hu fun χ hχ x ↦ ?_
  obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective x
  exact TopologyByExample.SevenSphere.character_trivial (χ := χ.comp (QuotientGroup.mk' N))
    (hχ.comp QuotientGroup.continuous_mk) g

end TopologyByExample.OpenProblems.Resolved.SevenSphere
