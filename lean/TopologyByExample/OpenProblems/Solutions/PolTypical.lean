/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.Solutions.PolLight
public import TopologyByExample.OpenProblems.Solutions.PolResidual

/-!
# Typical interval functions on the domain of a light map

For a light map of compact Hausdorff spaces, a comeagre set of continuous functions
to the interval take each fiber to a zero-dimensional set. Finite images on each fiber
are sufficient for density. A compact subset of the real line has dimension zero if
it contains no nondegenerate closed interval.

This proves TBE-OP-2091, the category version of Pol's question, without a dimension
hypothesis on the target.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.PolTypical

private theorem dim_zero_of_no_interval {K : Set unitInterval} (hc : IsCompact K)
    (h : ∀ a b : ℝ, a < b → ¬ Icc a b ⊆ Subtype.val '' K) :
    SmallInductiveDimLe 0 K := by
  have ht : IsTotallyDisconnected (Subtype.val '' K : Set ℝ) := by
    intro S hS hpre x hx y hy
    have hord := isPreconnected_iff_ordConnected.mp hpre
    rcases lt_trichotomy x y with hlt | heq | hgt
    · exact (h x y hlt ((hord.out hx hy).trans hS)).elim
    · exact heq
    · exact (h y x hgt ((hord.out hy hx).trans hS)).elim
  have : CompactSpace K := isCompact_iff_compactSpace.mp hc
  have : TotallyDisconnectedSpace K :=
    totallyDisconnectedSpace_subtype_iff.mpr (IsEmbedding.subtypeVal.isTotallyDisconnected ht)
  intro x U hU hx
  obtain ⟨V, hV, hxV, hVU⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open hx hU
  change IsClopen V at hV
  exact ⟨V, hV.isOpen, hxV, hVU, hV.frontier_eq⟩

/-- For light maps between compact Hausdorff spaces, a comeagre set of functions
send all fibers to zero-dimensional sets. -/
theorem comeager_zero_dim {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [T2Space X] [CompactSpace Y] [T2Space Y] {f : X → Y} (hf : IsLightMap f) :
    IsMeagre ({u : C(X, unitInterval) |
      ∀ y : Y, SmallInductiveDimLe 0 (u '' (f ⁻¹' {y}))}ᶜ) := by
  have hd (y : Y) : CoveringDimLe 0 ↥(f ⁻¹' {y}) := by
    have : CompactSpace ↥(f ⁻¹' {y}) :=
      isCompact_iff_compactSpace.mp (isClosed_singleton.preimage hf.1).isCompact
    have := hf.2 y
    exact TbeOp1242.coveringDimLe_of_coveringDimLe_shrink
      PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero
  apply (PolResidual.comeager_no_interval hf.1 (PolLight.dense_interval hf.1 hd)).mono
  apply compl_subset_compl.mpr
  intro u hu y
  refine dim_zero_of_no_interval ((isClosed_singleton.preimage hf.1).isCompact.image
    u.continuous) ?_
  rw [image_image]
  exact hu y

/-- TBE-OP-2091 is the compact metrizable case. -/
theorem proved : RecentProgress2.PolTorunczykLightMapTypicalRealFunctionZeroDimFiberImages := by
  intro X Y _ _ f _ _ _ _ hf
  exact comeager_zero_dim hf

end TopologyByExample.OpenProblems.Solutions.PolTypical
