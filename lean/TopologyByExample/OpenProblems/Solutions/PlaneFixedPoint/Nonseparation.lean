/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.PlaneFixedPoint.TreeLog
public import TopologyByExample.OpenProblems.ContinuaAndDimension

/-!
# A tree-like plane continuum does not separate the plane

For two points outside the continuum, apply the logarithm criterion for separation
to the quotient of the two coordinate differences. In particular an affirmative answer
to the plane fixed-point problem implies the planar tree-like case.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.PlaneFixedPoint

open TreeLike MillerPlane OpenProblems OpenProblems.ContinuaAndDimension

/-- Any planar copy of a compact space admitting tree refinements has path-connected
complement. -/
theorem pathConnected_compl {X : Type*} [TopologicalSpace X] [CompactSpace X]
    (ht : HasTreeRefinements X) {F : Set ℂ} (e : X ≃ₜ F) :
    IsPathConnected Fᶜ := by
  have hc : IsCompact F := isCompact_iff_compactSpace.mpr (e.compactSpace)
  obtain ⟨p, hp⟩ := Set.nonempty_compl.mpr hc.ne_univ
  refine ⟨p, hp, fun q hq ↦ ?_⟩
  have hn (z : F) : (z : ℂ) - q ≠ 0 := sub_ne_zero.mpr (ne_of_mem_of_not_mem z.property hq)
  let f : C(F, ℂ) := ⟨fun z ↦ (z.val - p) / (z.val - q),
    (continuous_subtypeVal.sub continuous_const).div
      (continuous_subtypeVal.sub continuous_const) hn⟩
  have hf (z : F) : f z ≠ 0 :=
    div_ne_zero (sub_ne_zero.mpr (ne_of_mem_of_not_mem z.property hp)) (hn z)
  obtain ⟨g, hg⟩ := exists_log ht (f.comp e.toContinuousMap) (fun _ ↦ hf _)
  have h := not_separatesPoints_of_exists_log hc (a := p) (b := q)
    (g.comp e.symm.toContinuousMap) (fun z ↦ by
      change Complex.exp (g (e.symm z)) = f z
      simpa using hg (e.symm z))
  exact exists_path_compl_of_not_separatesPoints hc.isClosed hp hq h

/-- Tree-like metric continua in the plane are nonseparating. -/
theorem nonseparating {K : Set (ℝ × ℝ)} (hc : IsMetricContinuum K)
    (ht : HasTreeRefinements K) : IsNonseparatingPlaneContinuum K := by
  have := hc.1.2.1
  refine ⟨isCompact_iff_compactSpace.mpr this, isConnected_iff_connectedSpace.mpr hc.1.2.2.1, ?_⟩
  let e := Complex.equivRealProdCLM.toHomeomorph.symm
  rw [← e.isConnected_image, e.image_compl]
  exact (pathConnected_compl ht (e.image K)).isConnected

/-- TBE-OP-0004 implies TBE-OP-0055. -/
theorem planarTreeLike_of_plane (h : NonseparatingPlaneContinuumFPP) :
    PlanarTreeLikeContinuumFPP :=
  fun K hc ht ↦ h K (nonseparating hc ht)

end TopologyByExample.PlaneFixedPoint
