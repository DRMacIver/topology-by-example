/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceZoom
public import TopologyByExample.Theorems.SurfaceRegularExterior
public import Mathlib.Topology.OpenPartialHomeomorph.Composition
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A plane extension regular at a prescribed second point

Zoom around the first point before extending the map of a disc. The
second point then belongs to the regular exterior of the extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Surface

/-- A homeomorphism between plane neighbourhoods extends as a germ to a
homeomorphism of the plane regular at any specified different point. -/
theorem extend_germ {p q : ℂ} {e : OpenPartialHomeomorph ℂ ℂ}
    (hp : p ∈ e.source) (hne : p ≠ q) :
    ∃ H : ℂ ≃ₜ ℂ, H =ᶠ[𝓝 p] e ∧ Regular H q := by
  obtain ⟨M, hm, hM, hq, hr⟩ := zoom hne (e.open_source.mem_nhds hp)
  have hs : closedBall 0 1 ⊆ (M.transOpenPartialHomeomorph e).source := hM
  obtain ⟨H, hh, hs'⟩ := regular_exterior hs
  refine ⟨M.symm.trans H, ?_, (hs' _ hq).comp hr⟩
  have h₀ : M.symm p = 0 := M.symm_apply_eq.mpr hm.symm
  have ht : Tendsto M.symm (𝓝 p) (𝓝 0) := h₀ ▸ M.symm.continuous.tendsto p
  filter_upwards [ht (closedBall_mem_nhds _ zero_lt_one)] with z hz
  change H (M.symm z) = e z
  exact (hh hz).trans (congrArg e (M.apply_symm_apply z))

assert_standard_axioms extend_germ

end TopologyByExample.FixedPointIndex.Surface
