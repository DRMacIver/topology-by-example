/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointwiseTypeCriteria
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.PSpaces
import Mathlib.Tactic.TypeStar

/-!
# Local compactness and countable type

Compact open neighbourhoods, filtered intersections and the saturation
of compact witnesses give applications involving weak separation axioms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace CountableTypeSpace

/-- A cover by compact open sets suffices for countable type. -/
theorem of_compact_open_cover
    (h : ∀ x : X, ∃ U : Set X, IsOpen U ∧ IsCompact U ∧ x ∈ U) : CountableTypeSpace X := by
  choose U ho hc hm using h
  intro K hk
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover U ho fun x _ ↦ mem_iUnion.mpr ⟨x, hm x⟩
  have hopen : IsOpen (⋃ x ∈ s, U x) := isOpen_biUnion fun x _ ↦ ho x
  exact ⟨_, hs, s.isCompact_biUnion fun x _ ↦ hc x, by rw [hopen.nhdsSet_eq]; infer_instance⟩

/-- Every space with a compact open basis is of countable type. -/
theorem of_prespectral [PrespectralSpace X] : CountableTypeSpace X := by
  refine of_compact_open_cover fun x ↦ ?_
  obtain ⟨U, ⟨ho, hc⟩, hx, -⟩ := PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open
    (mem_univ x) isOpen_univ
  exact ⟨U, ho, hc, hx⟩

/-- Well-filtered local compactness gives compact saturated neighbourhoods
whose countable decreasing intersections have countable outer bases. -/
theorem of_locallyCompact_wellFiltered [LocallyCompactSpace X] [WellFilteredSpace X] :
    CountableTypeSpace X := by
  intro K hk
  let P := {C : Set X // IsCompact C ∧ IsSaturated C ∧ K ⊆ interior C}
  have shrink (U : Set X) (ho : IsOpen U) (hs : K ⊆ U) : ∃ C : P, C.val ⊆ U := by
    obtain ⟨L, hl, hkl, hlu⟩ := exists_compact_between hk ho hs
    exact ⟨⟨saturation L, IsCompact.saturation hl, isSaturated_saturation L,
      hkl.trans (interior_mono (subset_saturation L))⟩, fun _ h ↦ h U ⟨ho, hlu⟩⟩
  obtain ⟨C₀, -⟩ := shrink univ isOpen_univ (subset_univ _)
  choose f hf using fun C : P ↦ shrink (interior C.val) isOpen_interior C.property.2.2
  let C (n : ℕ) : P := Nat.rec C₀ (fun _ c ↦ f c) n
  let F (n : ℕ) := (C n).val
  have hstep (n) : F (n + 1) ⊆ interior (F n) := hf (C n)
  have ha : Antitone F := antitone_nat_of_succ_le fun i ↦ (hstep i).trans interior_subset
  let L := ⋂₀ range F
  have hsub (i : ℕ) : L ⊆ F i := sInter_subset_of_mem (mem_range_self i)
  have hsmall (U : Set X) (ho : IsOpen U) (hs : L ⊆ U) : ∃ i, F i ⊆ U := by
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := WellFilteredSpace.exists_subset_of_sInter_subset
      (range F) (range_nonempty _) ha.directed_ge.directedOn_range
      (by rintro _ ⟨n, rfl⟩; exact ⟨(C n).property.1, (C n).property.2.1⟩) U ho hs
    exact ⟨i, hi⟩
  have hkl : K ⊆ L := by
    apply subset_sInter
    rintro _ ⟨i, rfl⟩
    exact (C i).property.2.2.trans interior_subset
  have hl : IsCompact L := by
    refine isCompact_of_finite_subcover fun U ho hs ↦ ?_
    obtain ⟨i, hi⟩ := hsmall _ (isOpen_iUnion ho) hs
    obtain ⟨s, ht⟩ := (C i).property.1.elim_finite_subcover U ho hi
    exact ⟨s, (hsub i).trans ht⟩
  have hb : (𝓝ˢ L).HasBasis (fun _ ↦ True) (fun n ↦ interior (F n)) := by
    refine hasBasis_iff.mpr fun W ↦ ⟨fun hw ↦ ?_, ?_⟩
    · obtain ⟨U, ho, hs, ht⟩ := mem_nhdsSet_iff_exists.mp hw
      obtain ⟨n, hn⟩ := hsmall _ ho hs
      exact ⟨n, trivial, interior_subset.trans (hn.trans ht)⟩
    rintro ⟨n, -, hn⟩
    exact mem_of_superset (isOpen_interior.mem_nhdsSet.mpr
      ((hsub (n + 1)).trans (hstep n))) hn
  exact ⟨L, hkl, hl, hb.isCountablyGenerated⟩

end CountableTypeSpace

namespace PointwiseCountableType

/-- In a P-space the saturation of a compact witness of countable character is open. -/
theorem compact_open_of_pSpace [PSpace X] (h : PointwiseCountableType X) (x : X) :
    ∃ U : Set X, IsOpen U ∧ IsCompact U ∧ x ∈ U := by
  obtain ⟨K, hx, hk, hb⟩ := h x
  obtain ⟨B, ho, hh⟩ := (hasBasis_nhdsSet K).exists_antitone_subbasis
  refine ⟨saturation K, ?_, IsCompact.saturation hk, subset_saturation K hx⟩
  have he : saturation K = ⋂ n, B n := by
    refine subset_antisymm (subset_iInter fun n _ hy ↦ hy _ (ho n)) ?_
    intro y hy V hv
    obtain ⟨n, -, hn⟩ := hh.toHasBasis.mem_iff.mp (hv.1.mem_nhdsSet.mpr hv.2)
    exact hn (mem_iInter.mp hy n)
  rw [he]
  exact PSpace.isOpen_iInter B fun n ↦ (ho n).1

/-- In P-spaces pointwise countable type already suffices for countable type. -/
theorem countableType_of_pSpace [PSpace X] (h : PointwiseCountableType X) :
    CountableTypeSpace X :=
  .of_compact_open_cover h.compact_open_of_pSpace

/-- P-spaces of pointwise countable type have compact neighbourhoods. -/
theorem weaklyLocallyCompact_of_pSpace [PSpace X] (h : PointwiseCountableType X) :
    WeaklyLocallyCompactSpace X := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨U, ho, hc, hx⟩ := h.compact_open_of_pSpace x
  exact ⟨U, hc, ho.mem_nhds hx⟩

/-- Anticompact spaces of pointwise countable type are locally finite. -/
theorem locallyFinite [AnticompactSpace X] (h : PointwiseCountableType X) :
    LocallyFiniteSpace X := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨K, hx, hk, hb⟩ := h x
  refine ⟨saturation K, nhds_le_nhdsSet hx ?_,
    AnticompactSpace.finite_of_isCompact _ (IsCompact.saturation hk)⟩
  obtain ⟨B, ho, hh⟩ := (hasBasis_nhdsSet K).exists_antitone_subbasis
  by_contra hn
  have he (n : ℕ) : ∃ y ∈ B n, y ∉ saturation K :=
    not_subset.mp fun hs ↦ hn (mem_of_superset ((ho n).1.mem_nhdsSet.mpr (ho n).2) hs)
  choose g hg hm using he
  have ht : Tendsto g atTop (𝓝ˢ K) := hh.toHasBasis.tendsto_right_iff.mpr
    fun n _ ↦ (eventually_ge_atTop n).mono fun m hm ↦ hh.antitone hm (hg m)
  have hf : (range g).Finite := (AnticompactSpace.finite_of_isCompact _
    (HasCountableTypeAt.compact_union_range hk ht)).subset subset_union_right
  let F := ⋃ y ∈ range g, closure ({y} : Set X)
  have hc : IsClosed F := hf.isClosed_biUnion fun _ _ ↦ isClosed_closure
  have hsub : K ⊆ Fᶜ := by
    intro z hz hbad
    obtain ⟨_, ⟨n, rfl⟩, hcl⟩ := mem_iUnion₂.mp hbad
    exact hm n (mem_saturation_iff.mpr ⟨z, hz, hcl⟩)
  obtain ⟨n, hne⟩ := (ht.eventually (hc.isOpen_compl.mem_nhdsSet.mpr hsub)).exists
  exact hne (mem_iUnion₂.mpr ⟨_, mem_range_self n, subset_closure rfl⟩)

end PointwiseCountableType
end TopologyByExample
