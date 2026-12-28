/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.FrontierEnlargement
public import TauCetiPlane.Analysis.Complex.PlaneSeparation.Basic
public import TauCetiPlane.Analysis.Normed.Module.FilledHull
import TauCetiPlane.Topology.Frontier
import Mathlib.Topology.Instances.ENNReal.Lemmas
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Small cuts of planar domains

Let an open connected planar set have compact frontier and locally connected
complement. If a subset has small relative frontier, either it or its relative
complement has small diameter. There is no regularity assumption on the cut or
either side. The domain may be the unbounded complementary domain of a continuum.

To prove this, enlarge the cut a little to join its boundary points through
the complement. Janiszewski's theorem implies that one side lies in the filled
hull of the enlargement. Filling bounded complementary components preserves
diameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Bornology Metric Set TauCeti

namespace TopologyByExample

variable {U A H : Set ℂ}

/-- A compact set covering the relative frontier of a partition, and meeting
the complement of the domain in a preconnected set, encloses one whole side
in its filled hull. -/
theorem subset_filledHull_or_sdiff_subset_filledHull
    (ho : IsOpen U) (hc : IsPreconnected U) (hf : IsCompact (frontier U))
    (hA : A ⊆ U) (hH : IsCompact H) (hcut : U ∩ frontier A ⊆ H)
    (hjoin : IsPreconnected (H ∩ Uᶜ)) :
    A ⊆ filledHull H ∨ U \ A ⊆ filledHull H := by
  -- Adjoin just the part of the complement needed to close the cut.
  let S := frontier U ∪ (H ∩ Uᶜ)
  have hs : IsCompact S := hf.union (hH.inter_right ho.isClosed_compl)
  have hsU : S ⊆ Uᶜ := union_subset (by rw [ho.frontier_eq]; exact fun _ h ↦ h.2)
    inter_subset_right
  have hmeet : IsPreconnected (H ∩ S) := by
    have he : H ∩ S = H ∩ Uᶜ :=
      (inter_subset_inter_right _ hsU).antisymm fun _ h ↦ ⟨h.1, Or.inr h⟩
    rwa [he]
  have hfr : frontier A ⊆ H ∪ S := by
    intro z hz
    by_cases hzU : z ∈ U
    · exact Or.inl (hcut ⟨hzU, hz⟩)
    · exact Or.inr (Or.inl ⟨closure_mono hA hz.1, fun hi ↦ hzU (interior_subset hi)⟩)
  refine or_iff_not_imp_left.mpr fun h ↦ ?_
  obtain ⟨a, ha, haH⟩ := Set.not_subset.mp h
  intro b hb
  -- Points on opposite sides are separated by H, since S alone cannot
  -- separate points of the domain and their union covers the frontier.
  have hsep : b ∉ connectedComponentIn Hᶜ a := by
    intro hmem
    have hU : U ⊆ Sᶜ := fun _ hu hs' ↦ hsU hs' hu
    have hmem' := hc.subset_connectedComponentIn (hA ha) hU hb.1
    have hb' := janiszewski hH.isClosed hs.isClosed hH.isBounded hs.isBounded hmeet hmem hmem'
    have ha' : a ∈ (H ∪ S)ᶜ := fun h' ↦ h'.elim
      (fun ha' ↦ haH (subset_filledHull ha')) (hU (hA ha))
    obtain ⟨z, hz, hzf⟩ := isPreconnected_connectedComponentIn.inter_frontier_nonempty
      ⟨a, mem_connectedComponentIn ha', ha⟩ ⟨b, hb', hb.2⟩
    exact connectedComponentIn_subset _ _ hz (hfr hzf)
  exact (mem_filledHull_or_mem_filledHull_of_notMem_connectedComponentIn
    (by rw [Complex.rank_real_complex]; norm_num) hH.isBounded hsep).resolve_left haH

/-- In a planar domain with compact frontier and locally connected complement,
a cut of sufficiently small diameter has at least one small side. We record
boundedness explicitly since an unbounded set has metric diameter zero in Lean. -/
theorem exists_small_side_of_locallyConnectedSpace_compl
    [LocallyConnectedSpace ↥(Uᶜ)]
    (ho : IsOpen U) (hc : IsPreconnected U) (hf : IsCompact (frontier U))
    {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ A ⊆ U, IsBounded (U ∩ frontier A) → diam (U ∩ frontier A) < δ →
      (IsBounded A ∧ diam A ≤ ε) ∨ (IsBounded (U \ A) ∧ diam (U \ A) ≤ ε) := by
  obtain ⟨δ, hδ, hs⟩ := exists_small_enlargement_preconnected_inter_compl ho hf hε
  refine ⟨δ, hδ, fun A hA hb hd ↦ ?_⟩
  obtain ⟨H, hk, hsub, hj, hdiam⟩ := hs _ (closure_mono inter_subset_left)
    hb.isCompact_closure (by rwa [diam_closure])
  have hsmall (T : Set ℂ) (hT : T ⊆ filledHull H) : IsBounded T ∧ diam T ≤ ε :=
    ⟨(isBounded_filledHull.mpr hk.isBounded).subset hT,
      (diam_le_diam_of_subset_filledHull hk.isBounded hT).trans hdiam⟩
  exact (subset_filledHull_or_sdiff_subset_filledHull ho hc hf hA hk
    (subset_closure.trans hsub) hj).imp (hsmall _) (hsmall _)

end TopologyByExample
