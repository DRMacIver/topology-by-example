/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.OpenProblems.Resolved.FreeHomogeneousTransfers
import TopologyByExample.Spaces.BingPart01
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import Mathlib.Topology.Instances.RatLemmas

/-!
# Homogeneous spaces from Bing's Example H and from the rational numbers

The free homogeneous extension of Bing's Example H (R. H. Bing, *Metrization of topological spaces*,
Canad. J. Math. 3 (1951)) is homogeneous and perfectly normal, and it contains Example H as a closed
subspace, so it is not metacompact.

In the one-point compactification of the rational numbers all compact sets are closed, and the
diagonal of its square is compact and not closed. Its free homogeneous extension has the same
properties: compact sets are closed, and those of the square need not be.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.FreeHomogeneous

open FrontierMined

private theorem exists_homogeneous : ∃ (X : Type) (_ : TopologicalSpace X),
    HomogeneousSpace X ∧ PerfectlyNormalSpace X ∧ ¬ MetacompactSpace X := by
  refine ⟨Point BingExampleH.Space, inferInstance, inferInstance, perfectlyNormalSpace, fun _ ↦ ?_⟩
  exact BingExampleH.not_metacompactSpace
    (isClosedEmbedding_pt (rootBlock (BingExampleH.point 0))).metacompactSpace

/-- There is a homogeneous perfectly normal space that is not metacompact. -/
public theorem op10335 : Curated100Frontier10335 := exists_homogeneous

/-- There is a homogeneous perfectly normal space that is not paracompact. -/
public theorem op9302 : Curated100Frontier9302 := by
  obtain ⟨X, _, h1, h2, h3⟩ := exists_homogeneous
  exact ⟨X, inferInstance, h1, h2, fun _ ↦ h3 inferInstance⟩

/-- There is a homogeneous space in which all compact sets are closed and whose square does not have
this property. -/
public theorem op10758 : Curated100Frontier10758 := by
  have hkc : KCSpace (OnePoint ℚ) := OnePoint.kcSpace_of_t2_of_firstCountable
  refine ⟨Point (OnePoint ℚ), inferInstance, inferInstance, kcSpace, fun h ↦ ?_⟩
  let j := pt (rootBlock (OnePoint.infty : OnePoint ℚ))
  have hj : IsClosedEmbedding j := isClosedEmbedding_pt _
  have h1 : IsCompact (diagonal (OnePoint ℚ)) := isCompact_diagonal
  have h2 : IsClosed (Prod.map j j '' diagonal (OnePoint ℚ)) :=
    h.kc.isClosed_of_isCompact _ (h1.image (hj.continuous.prodMap hj.continuous))
  have h3 := h2.preimage (hj.continuous.prodMap hj.continuous)
  rw [preimage_image_eq _ (hj.injective.prodMap hj.injective)] at h3
  have h4 : T2Space (OnePoint ℚ) := t2_iff_isClosed_diagonal.mpr h3
  have h5 := disjoint_comap (m := ((↑) : ℚ → OnePoint ℚ))
    (disjoint_nhds_nhds.mpr (OnePoint.coe_ne_infty (0 : ℚ)))
  rw [OnePoint.comap_coe_nhds_infty, ← OnePoint.isOpenEmbedding_coe.isInducing.nhds_eq_comap,
    coclosedCompact_eq_cocompact] at h5
  exact (Rat.cocompact_inf_nhds_neBot (p := 0)).ne h5.symm.eq_bot

end TopologyByExample.OpenProblems.Resolved.FreeHomogeneous
