/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RefinedOmegaOne
public import TopologyByExample.Theorems.LindelofSigmaCover
public import TopologyByExample.Theorems.Collectionwise
public import Mathlib.Topology.Compactness.CompactlyCoherentSpace
import TopologyByExample.Theorems.LindelofSigmaMaps
import all TopologyByExample.Theorems.CoverGames

/-!
# The limit ordinals obstruct compactness and separation

The closed set of limit ordinals is uncountable with countable subsets
closed. Each relatively compact set meets it in finitely many points.
Countable sets of limit ordinals need not admit a disjoint open expansion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology OnePoint Filter

namespace TopologyByExample.RefinedOmegaOne

theorem not_lindelofSigma : ¬ LindelofSigma Space := by
  intro h
  have : CountableSetsClosed remainder := by
    constructor
    intro B hc
    have hb := closed_of_countable (hc.image Subtype.val)
      (show Subtype.val '' B ⊆ remainder from by
        rintro _ ⟨x, _, rfl⟩
        exact x.property)
    rw [← preimage_image_eq B Subtype.val_injective]
    exact hb.preimage continuous_subtypeVal
  exact large_remainder
    (h.of_closedEmbedding closed_remainder.isClosedEmbedding_subtypeVal).countable

private theorem finite_trace {A : Set Space}
    (h : ∀ U : Set (Set Space), CoverGames.Legal .point U → ∃ V ⊆ U, V.Finite ∧ A ⊆ ⋃₀ V) :
    (A ∩ remainder).Finite := by
  by_contra hinf
  obtain ⟨D, hd, hc, hi⟩ := Set.Infinite.exists_subset_countable_infinite hinf
  let 𝒰 := {U : Set Space | IsOpen U ∧ (U ∩ D).Finite}
  have hcov (x : Space) : ∃ U ∈ 𝒰, x ∈ U := by
    have he := closed_of_countable (hc.mono (sdiff_subset (t := {x})))
      (sdiff_subset.trans (hd.trans inter_subset_right))
    refine ⟨(D \ {x})ᶜ, ⟨he.isOpen_compl, (finite_singleton x).subset ?_⟩, fun hm ↦ hm.2 rfl⟩
    exact fun _ hy ↦ by_contra fun hn ↦ hy.1 ⟨hy.2, hn⟩
  have hl : CoverGames.Legal .point 𝒰 := by
    obtain ⟨W, hw, _⟩ := hcov (ord.symm ∞)
    refine ⟨⟨W, hw⟩, fun _ hu ↦ hu.1, fun he ↦ (he rfl).elim, ?_⟩
    rintro _ ⟨x, rfl⟩
    obtain ⟨U, hu, hx⟩ := hcov x
    exact ⟨U, hu, singleton_subset_iff.mpr hx⟩
  obtain ⟨V, hv, hf, hs⟩ := h _ hl
  refine hi ((hf.biUnion (t := fun U ↦ U ∩ D) (fun _ hu ↦ (hv hu).2)).subset ?_)
  intro x hx
  obtain ⟨U, hu, hxu⟩ := mem_sUnion.mp (hs (hd hx).1)
  exact mem_iUnion₂.mpr ⟨U, hu, hxu, hx⟩

theorem not_sigmaRelative : ¬ CoverGames.SigmaRelative Space := by
  intro h
  obtain ⟨A, hA, hs⟩ := h.out
  refine large_remainder ((countable_iUnion fun n ↦ (finite_trace (hs n)).countable).mono ?_)
  intro x hx
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hA.symm.subset (mem_univ x))
  exact mem_iUnion.mpr ⟨n, hn, hx⟩

theorem compact_trace {K : Set Space} (hk : IsCompact K) : (K ∩ remainder).Finite := by
  apply finite_trace
  intro U hu
  have h : K ⊆ ⋃ u ∈ U, u := by
    intro x _
    obtain ⟨u, hv, hx⟩ := hu.2.2.2 {x} ⟨x, rfl⟩
    exact mem_iUnion₂.mpr ⟨u, hv, hx rfl⟩
  obtain ⟨V, hv, hf, hc⟩ := hk.elim_finite_subcover_image (c := id) hu.2.1 h
  exact ⟨V, hv, hf, by simpa only [id_eq, sUnion_eq_biUnion] using hc⟩

theorem not_k1 : ¬ CompactlyCoherentSpace Space := by
  intro h
  let A := remainder \ {ord.symm ∞}
  have hc : IsClosed A := by
    apply (CompactlyCoherentSpace.isClosed_iff _).mpr
    intro K hk
    have : T2Space Space := hClosed.1
    have hf : (K ∩ A).Finite := (compact_trace hk).subset (inter_subset_inter_right _ sdiff_subset)
    simpa using hf.isClosed.preimage (continuous_subtypeVal (p := (· ∈ K)))
  have he := cocountable Aᶜ hc.isOpen_compl (fun hm ↦ hm.2 rfl)
  rw [compl_compl] at he
  refine large_remainder ((he.insert (ord.symm ∞)).mono fun x hx ↦ ?_)
  exact or_iff_not_imp_left.mpr fun hn ↦ ⟨hx, hn⟩

theorem not_collectionwiseHausdorff : ¬ CollectionwiseHausdorffSpace Space := by
  intro h
  obtain ⟨B, hb, hc, hi⟩ := Set.Infinite.exists_subset_countable_infinite
    (show limits.Infinite from fun hf ↦ large_limits hf.countable)
  obtain ⟨x, hx, ha⟩ := closed_limits.isCompact.isCountablyCompact.exists_accPt_of_infinite hb hi
  let D := ord ⁻¹' insert x B
  have hd : D.Countable := (hc.insert x).preimage ord.injective
  have hs : D ⊆ remainder := preimage_mono (insert_subset hx hb)
  have hdisc : IsDiscrete D := isDiscrete_iff_forall_mem_exists_isClosed.mpr fun S ht ↦
    ⟨S, closed_of_countable (hd.mono ht) (ht.trans hs), inter_eq_left.mpr ht⟩
  obtain ⟨U, ho, hu, hp⟩ := h.expand D (closed_of_countable hd hs) hdisc
  let i : D := ⟨ord.symm x, Or.inl rfl⟩
  obtain ⟨W, hw, hxi, E, he, ht⟩ := IdealRefinement.isOpen_iff.mp (ho i) _ (hu i)
  obtain ⟨y, ⟨hyw, hyb⟩, hyx⟩ := accPt_iff_nhds.mp ha W (hw.mem_nhds hxi)
  let j : D := ⟨ord.symm y, Or.inr hyb⟩
  obtain ⟨V, hv, hyv, F, hf, hu'⟩ := IdealRefinement.isOpen_iff.mp (ho j) _ (hu j)
  obtain ⟨z, ⟨hzw, hzv⟩, hz⟩ :=
    codense _ (IdealRefinement.union_mem he hf) _ (hw.inter hv) ⟨y, hyw, hyv⟩
  have hne : i ≠ j := fun h ↦ hyx (congrArg (fun k : D ↦ ord k.val) h.symm)
  exact disjoint_left.mp (hp hne) (ht (a := z) ⟨hzw, fun he ↦ hz (Or.inl he)⟩)
    (hu' (a := z) ⟨hzv, fun hf ↦ hz (Or.inr hf)⟩)

end TopologyByExample.RefinedOmegaOne
