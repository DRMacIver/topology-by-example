/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorTree.Plan
public import TopologyByExample.Theorems.MillerStageCurves
import TopologyByExample.Theorems.CompleteBiconnectedPart07

/-!
# The incomplete metric profile of an independent carrier

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section
open Set Topology TopologicalSpace

namespace TopologyByExample.MetricZFC.Plan
open MillerPlane Conj5Carrier
variable (p : Plan)

/-- A dense carrier has at least two points. -/
theorem nontrivial : Nontrivial p.points := by
  have := infinite_ambient_carrier
  have := Set.infinite_coe_iff.mpr (p.D.dense.mono p.sub).infinite
  infer_instance

/-- A separation would colour the dense core in two colours with no common limit. -/
theorem preconnected : IsPreconnected p.points := by
  intro U V hU hV hcover hUne hVne
  by_contra hdis
  obtain ⟨x, hxD, hxU⟩ := p.D.dense.exists_mem_open hU (hUne.mono inter_subset_right)
  obtain ⟨y, hyD, hyV⟩ := p.D.dense.exists_mem_open hV (hVne.mono inter_subset_right)
  let R := p.D.points ∩ U
  have hr : R ⊆ p.D.points \ ∅ := fun _ hz ↦ ⟨hz.1, id⟩
  have hb : (p.D.points \ (∅ ∪ R)).Nonempty := by
    refine ⟨y, hyD, ?_⟩
    rintro (hy | hy)
    · exact hy
    · exact hdis ⟨y, p.sub hyD, hy.2, hyV⟩
  let c : Coloring p.D.points := ⟨∅, finite_empty, empty_subset _, R, hr, ⟨x, hxD, hxU⟩, hb⟩
  obtain ⟨C, hCM, -, r, a, b, hrC, ha, hb, har, hbr⟩ := p.witness c
  have haU (n : ℕ) : a n ∈ U := (ha n).1.2
  have hbV (n : ℕ) : b n ∈ V := by
    apply (hcover (hCM (hb n).2)).resolve_left
    exact fun hn ↦ (hb n).1.2 (Or.inr ⟨(hb n).1.1, hn⟩)
  rcases hcover (hCM hrC) with hrU | hrV
  · obtain ⟨n, hn⟩ := (hbr.eventually (hU.mem_nhds hrU)).exists
    exact hdis ⟨b n, hCM (hb n).2, hn, hbV n⟩
  · obtain ⟨n, hn⟩ := (har.eventually (hV.mem_nhds hrV)).exists
    exact hdis ⟨a n, hCM (ha n).2, haU n, hn⟩

/-- Two disjoint connected sets cannot both be nondegenerate. -/
theorem biconnectedSpace : BiconnectedSpace p.points where
  toPreconnectedSpace := isPreconnected_iff_preconnectedSpace.mp p.preconnected
  partition_subsingleton S T hS hT hd _ := by
    by_contra! h
    obtain ⟨x, ⟨hx, hy⟩, -⟩ := p.meet S T hS hT (not_subsingleton_iff.mpr h.1)
      (not_subsingleton_iff.mpr h.2)
    exact disjoint_left.mp hd hx hy

variable (hi : ComposantIndependent p.points)
include hi

/-- Every composant meets the carrier in a countable set. -/
theorem countable_inter (q : carrier) : (p.points ∩ composant q).Countable := by
  apply Set.Subsingleton.countable
  intro x hx y hy
  exact hi x hx.1 y hy.1
    (indecomposable_carrier.mem_composant_trans (mem_composant_symm hx.2) hy.2)

/-- A proper subcontinuum cannot contain two distinct points of the carrier. -/
theorem widelyConnectedSpace : WidelyConnectedSpace p.points :=
  widelyConnectedSpace_of_countable_composant_intersections p.preconnected (p.countable_inter hi)

/-- A widely connected nontrivial metric space has no dispersion point. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint p.points := by
  have := p.nontrivial
  have := p.widelyConnectedSpace hi
  exact WidelyConnectedSpace.not_hasDispersionPoint

/-- The carrier fails complete metrizability by its thin vertical sections. -/
theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace p.points :=
  not_isCompletelyMetrizableSpace_of_dense_countable_composant_intersections
    (p.D.dense.mono p.sub) (p.countable_inter hi)

end TopologyByExample.MetricZFC.Plan
