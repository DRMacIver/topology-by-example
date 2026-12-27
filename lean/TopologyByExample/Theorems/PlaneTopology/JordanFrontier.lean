/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.Frontier
import TopologyByExample.Theorems.PlaneTopology.FrontierConnector
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# A criterion for a Jordan frontier

Suppose the frontier of a full locally connected plane continuum
can be approached from one connected part of its interior. After
a frontier point is deleted that part still joins all the remaining
frontier points. This rules out cut points and hence identifies
the frontier with a circle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TauCeti

namespace TopologyByExample

variable {K T : Set ℂ}

/-- A point of a closed plane set is not a cut point if it is on the
frontier and the whole frontier is approached by a single connected
subset of the interior. -/
theorem isPreconnected_sdiff_of_frontier_subset_closure
    (hk : IsClosed K) (ht : IsPreconnected T) (hi : T ⊆ interior K)
    (hf : frontier K ⊆ closure T) {p : ℂ} (hp : p ∈ frontier K) :
    IsPreconnected (K \ {p}) := by
  rw [sdiff_eq]
  apply isPreconnected_inter_of_frontier_subset_closure
    (isConnected_compl_singleton_of_one_lt_rank
      (by rw [Complex.rank_real_complex]; exact Cardinal.one_lt_two) p).isPreconnected hk ht
  · exact fun x hx ↦ ⟨interior_subset (hi hx), fun h ↦ hp.2
      ((show x = p from h) ▸ hi hx)⟩
  · exact inter_subset_left.trans hf

/-- If one interior component approaches the whole boundary of a full
nondegenerate locally connected plane continuum, that boundary is a
Jordan curve. A smaller preconnected set suffices. -/
theorem isJordanCurve_frontier_of_frontier_subset_closure
    (hk : IsCompact K) (hc : IsPreconnected K) (hu : IsPreconnected Kᶜ)
    (hn : K.Nontrivial) [LocallyConnectedSpace K] (ht : IsPreconnected T)
    (hi : T ⊆ interior K) (hf : frontier K ⊆ closure T) :
    IsJordanCurve (frontier K) := by
  apply (isJordanCurve_frontier_iff_no_cut_points hk hc hu hn).mpr
  intro p _
  by_cases hp : p ∈ frontier K
  · exact isPreconnected_sdiff_of_frontier_subset_closure hk.isClosed ht hi hf hp
  rw [← isPreconnected_frontier_sdiff_singleton_iff_of_isPreconnected_compl hk hu,
    sdiff_singleton_eq_self hp]
  exact isPreconnected_frontier_of_isPreconnected_compl hk hc hu

end TopologyByExample
