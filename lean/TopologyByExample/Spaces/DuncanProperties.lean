/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DuncanSparse
public import TopologyByExample.Spaces.DuncanCategory
public import TopologyByExample.Spaces.DuncanClopen
public import TopologyByExample.Theorems.GridProperties

/-!
# Properties of Duncan's space

This file was written by Codex (OpenAI's AI model) and extended by Claude (Anthropic's AI model),
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Topology
namespace TopologyByExample.DuncanSpace

instance : Nontrivial DuncanSpace := binaryPoint_injective.nontrivial

/-- Duncan's space has no isolated point. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint DuncanSpace := by
  intro h
  exact hasIsolatedPoint_iff_not_perfectSpace.mp h inferInstance

/-- Duncan's space is not of second category. -/
theorem not_not_isMeagre_univ : ¬¬IsMeagre (Set.univ : Set DuncanSpace) :=
  not_not.mpr isMeagre_univ

/-- Duncan's space is not zero-dimensional: every clopen set containing a point of density zero
contains a point of density one, so no clopen neighbourhood of that point is contained in the
open set of points of density below one. -/
theorem not_zeroDimensionalSpace : ¬ZeroDimensionalSpace DuncanSpace := by
  intro h
  have hU : {y : DuncanSpace | y.val.2 < 1} ∈ 𝓝 (binaryPoint fun _ ↦ false) :=
    (isOpen_lt continuous_density continuous_const).mem_nhds (zero_lt_one' ℝ)
  obtain ⟨V, hV, hxV, hVU⟩ :=
    (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp h).mem_nhds_iff.mp hU
  obtain ⟨y, hyV, hy⟩ := exists_density_eq_one_of_isClopen hV ⟨_, hxV⟩
  exact (hVU hyV).ne hy

end TopologyByExample.DuncanSpace
