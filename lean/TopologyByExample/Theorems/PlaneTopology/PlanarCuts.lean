/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SubspaceCuts
public import TopologyByExample.Theorems.PlaneTopology.Frontier

/-!
# Cut points of full planar continua

The boundary and the full continuum share their cut points. For locally
connected continua, they are precisely the obstruction to the boundary
being a Jordan curve.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TauCeti

namespace TopologyByExample

variable {K : Set ℂ}

/-- A full planar continuum has a cut point exactly when its boundary
has a cut point. -/
theorem hasCutPoint_frontier_iff (hk : IsCompact K) (hc : IsPreconnected K)
    (hu : IsPreconnected Kᶜ) : HasCutPoint (frontier K) ↔ HasCutPoint K := by
  rw [hasCutPoint_iff_exists_not_isPreconnected
    (isPreconnected_frontier_of_isPreconnected_compl hk hc hu),
    hasCutPoint_iff_exists_not_isPreconnected hc]
  exact exists_congr fun p ↦
    (isPreconnected_frontier_sdiff_singleton_iff_of_isPreconnected_compl hk hu p).not

/-- For a nondegenerate full locally connected continuum, a cut point
is exactly the obstruction to the boundary being a Jordan curve. -/
theorem hasCutPoint_iff_not_isJordanCurve_frontier (hk : IsCompact K)
    (hc : IsPreconnected K) (hu : IsPreconnected Kᶜ) (hn : K.Nontrivial)
    [LocallyConnectedSpace K] : HasCutPoint K ↔ ¬IsJordanCurve (frontier K) := by
  rw [hasCutPoint_iff_sdiff hc, isJordanCurve_frontier_iff_no_cut_points hk hc hu hn]
  simp

end TopologyByExample
