/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedPointQuotient
public import TopologyByExample.Theorems.DimensionSpecializations
import TopologyByExample.Theorems.RelativeClosedPoints

/-!
# Closed specialisations on sequential spaces

The closure of a convergent sequence together with its limit is countably
compact under the closed point and separation hypotheses. A sequence of
chosen specialisations therefore has a cluster point in that closure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.ClosedPointRetraction

open CollectionwiseHausdorffSpace

variable {X : Type*} [TopologicalSpace X]

private theorem preimage_seqClosed [CollectionwiseHausdorffSpace X]
    (pts : ∀ x : X, ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X))
    {f : X → X} (hf : ∀ x, x ⤳ f x) (hc : ∀ x, IsClosed ({f x} : Set X))
    {F : Set X} (hF : IsClosed F) : IsSeqClosed (f ⁻¹' F) := by
  intro u x hu hx
  let K := insert x (range u)
  have hw : WayBelowOpen K univ := by
    refine ⟨subset_univ _, fun U ho hU ↦ ?_⟩
    obtain ⟨V, hv, hfin, hcov⟩ := hx.isCompact_insert_range.elim_finite_subcover_image ho
      (by simpa only [sUnion_eq_biUnion] using (subset_univ K).trans hU)
    exact ⟨V, hv, hfin, by simpa only [sUnion_eq_biUnion] using hcov⟩
  have hcc : IsCountablyCompact (closure K ∩ F) :=
    (isCountablyCompact_closure_of_wayBelow pts hw).of_isClosed_subset
      (isClosed_closure.inter hF) inter_subset_left
  obtain ⟨y, ⟨_, hy⟩, hcl⟩ := hcc.seq_clusterPt (f ∘ u) (Eventually.of_forall fun n ↦
    ⟨(hf (u n)).mem_closed isClosed_closure (subset_closure (Or.inr (mem_range_self n))), hu n⟩)
  by_contra hn
  have hdis : Disjoint (closure {f x}) (closure {y}) := by
    rw [(hc x).closure_eq, disjoint_singleton_left]
    exact fun h ↦ hn (closure_minimal (singleton_subset_iff.mpr hy) hF h)
  obtain ⟨U, V, hU, hV, hp, hq, hd⟩ := separate_of_closedPoints pts hdis
  have hev : ∀ᶠ n in atTop, u n ∈ U :=
    hx.eventually (hU.eventually_mem ((hf x).mem_open hU (hp rfl)))
  have hfr := mapClusterPt_iff_frequently.mp hcl V (hV.mem_nhds (hq rfl))
  obtain ⟨n, hnV, hnU⟩ := (hfr.and_eventually hev).exists
  exact disjoint_left.mp hd hnU ((hf _).mem_open hV hnV)

/-- A sequential collectionwise Hausdorff space in which every point specialises
to a closed point retracts continuously onto its Hausdorff subspace of closed points. -/
theorem of_sequential_cwh [SequentialSpace X] [CollectionwiseHausdorffSpace X]
    (pts : ∀ x : X, ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X)) :
    Nonempty (ClosedPointRetraction X) := by
  choose f hf hc using fun x ↦ pts x
  have hs : ∀ x, x ⤳ f x := fun x ↦ specializes_iff_mem_closure.mpr (hf x)
  have hcont : Continuous f := continuous_iff_isClosed.mpr fun _ hF ↦
    (preimage_seqClosed pts hs hc hF).isClosed
  refine ⟨⟨fun x ↦ ⟨f x, hc x⟩, hcont.subtype_mk hc, hs, ⟨fun p q hpq ↦ ?_⟩⟩⟩
  have hd : Disjoint (closure {p.val}) (closure {q.val}) := by
    rw [p.property.closure_eq, q.property.closure_eq, disjoint_singleton]
    exact fun he ↦ hpq (Subtype.ext he)
  obtain ⟨U, V, hu, hv, hp, hq, huv⟩ := separate_of_closedPoints pts hd
  exact ⟨Subtype.val ⁻¹' U, Subtype.val ⁻¹' V, hu.preimage continuous_subtypeVal,
    hv.preimage continuous_subtypeVal, hp rfl, hq rfl, huv.preimage _⟩

/-- A compact set lies in a closed compact set, obtained by pulling
back its image in the Hausdorff subspace of closed points. -/
theorem compactClosure (r : ClosedPointRetraction X) {K : Set X} (hk : IsCompact K) :
    IsCompact (closure K) := by
  have := r.t2
  have h := hk.image r.continuous
  exact (r.isCompact_preimage h).of_isClosed_subset isClosed_closure
    (closure_minimal (subset_preimage_image _ _) (h.isClosed.preimage r.continuous))

/-- Weak local compactness gives compact neighbourhood closures when countable
dimension supplies the closed points and sequentiality gives continuity. -/
theorem local_of_sequential_dimension [T0Space X] [CountableDimensionalSpace X]
    [CountablyMetacompactSpace X] [CollectionwiseHausdorffSpace X] [SequentialSpace X]
    [WeaklyLocallyCompactSpace X] : LocallyRelativelyCompactSpace X := by
  obtain ⟨r⟩ := of_sequential_cwh (X := X) fun x ↦ by
    obtain ⟨p, hp, hx⟩ := closedPoint_of_countablyMetacompact_countableDimensional x
    exact ⟨p, hx, hp⟩
  constructor
  intro x
  obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds x
  exact ⟨interior K, isOpen_interior, mem_interior_iff_mem_nhds.mpr hx,
    (r.compactClosure hk).of_isClosed_subset isClosed_closure (closure_mono interior_subset)⟩

end TopologyByExample.ClosedPointRetraction
