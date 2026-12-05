/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedCHCarrierRecursion
public import TopologyByExample.Theorems.CompleteBiconnectedCHCarrierEnumeration

/-!
# Connectedness and core intersection of the constructed carrier

The Cantor witnesses force connectedness after finite core deletion. The
prescribed graph traces force every two nondegenerate connected subsets to
meet in the countable core. These are the carrier properties used by the
complete metric amalgam.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.Conj5Carrier

open MillerPlane

/-- Every coloring requirement has its witness in the final carrier. -/
theorem exists_witness_in_carrier (D : Core) (colors : OmegaOne → Coloring D.points)
    (traces : OmegaOne → GoodTrace D.points) (hcolors : Function.Surjective colors)
    (c : Coloring D.points) :
    ∃ C : CantorPiece D.points, C.points ⊆ carrierSet D colors traces ∧
      Disjoint C.points c.deleted ∧ ColorWitness c C.points := by
  obtain ⟨a, ha⟩ := hcolors c
  refine ⟨(stages D colors traces a).cantor, stage_subset_carrierSet D colors traces a, ?_, ?_⟩
  · simpa only [ha] using (stages_spec D colors traces a).avoids_deleted
  · simpa only [ha] using (stages_spec D colors traces a).witness

/-- Finite deletion from the core leaves the final carrier connected. -/
theorem isPreconnected_carrier_sdiff (D : Core) (colors : OmegaOne → Coloring D.points)
    (traces : OmegaOne → GoodTrace D.points) (hcolors : Function.Surjective colors)
    {P : Set carrier} (hP : P.Finite) (hPD : P ⊆ D.points) :
    IsPreconnected (carrierSet D colors traces \ P) := by
  intro U V hU hV hcover hUne hVne
  by_contra hdis
  have hDP : Dense (D.points \ P) := D.dense.sdiff_finite hP
  obtain ⟨x, hxD, hxU⟩ := hDP.exists_mem_open hU (hUne.mono inter_subset_right)
  obtain ⟨y, hyD, hyV⟩ := hDP.exists_mem_open hV (hVne.mono inter_subset_right)
  let R := (D.points \ P) ∩ U
  have hR : R ⊆ D.points \ P := inter_subset_left
  have hblue : (D.points \ (P ∪ R)).Nonempty := by
    refine ⟨y, hyD.1, ?_⟩
    rintro (hyP | hyR)
    · exact hyD.2 hyP
    · exact hdis ⟨y, ⟨Or.inl hyD.1, hyD.2⟩, hyR.2, hyV⟩
  let c : Coloring D.points := ⟨P, hP, hPD, R, hR, ⟨x, hxD, hxU⟩, hblue⟩
  obtain ⟨C, hCM, hCP, r, a, b, hrC, ha, hb, har, hbr⟩ :=
    exists_witness_in_carrier D colors traces hcolors c
  have hCS : C.points ⊆ carrierSet D colors traces \ P :=
    fun z hz ↦ ⟨hCM hz, hCP.notMem_of_mem_left hz⟩
  have haU (n : ℕ) : a n ∈ U := (ha n).1.2
  have hbV (n : ℕ) : b n ∈ V := by
    apply (hcover (hCS (hb n).2)).resolve_left
    intro hnU
    exact (hb n).1.2 (Or.inr ⟨⟨(hb n).1.1,
      fun hnP ↦ (hb n).1.2 (Or.inl hnP)⟩, hnU⟩)
  rcases hcover (hCS hrC) with hrU | hrV
  · obtain ⟨n, hn⟩ := (hbr.eventually (hU.mem_nhds hrU)).exists
    exact hdis ⟨b n, hCS (hb n).2, hn, hbV n⟩
  · obtain ⟨n, hn⟩ := (har.eventually (hV.mem_nhds hrV)).exists
    exact hdis ⟨a n, hCS (ha n).2, haU n, hn⟩

/-- The final carrier is connected when every coloring is handled. -/
theorem isPreconnected_carrierSet (D : Core) (colors : OmegaOne → Coloring D.points)
    (traces : OmegaOne → GoodTrace D.points) (hcolors : Function.Surjective colors) :
    IsPreconnected (carrierSet D colors traces) := by
  simpa only [sdiff_empty] using
    isPreconnected_carrier_sdiff D colors traces hcolors finite_empty (empty_subset _)

/-- Each composant intersection with the carrier is countable. -/
theorem countable_composant_inter (D : Core) (colors : OmegaOne → Coloring D.points)
    (traces : OmegaOne → GoodTrace D.points) (q : carrier) :
    (carrierSet D colors traces ∩ composant q).Countable := by
  apply Set.Subsingleton.countable
  intro x hx y hy
  exact independent_carrierSet D colors traces x hx.1 y hy.1
    (indecomposable_carrier.mem_composant_trans (mem_composant_symm hx.2) hy.2)

/-- Every nondegenerate connected carrier subset is dense in the ambient continuum. -/
theorem dense_connected_subset (D : Core) (colors : OmegaOne → Coloring D.points)
    (traces : OmegaOne → GoodTrace D.points) {S : Set carrier}
    (hSM : S ⊆ carrierSet D colors traces) (hS : IsPreconnected S)
    (hSn : ¬S.Subsingleton) : Dense S :=
  dense_of_countable_composant_intersections (countable_composant_inter D colors traces)
    hSM hS hSn

/-- Two nondegenerate connected carrier subsets intersect in the core. -/
theorem connected_sets_intersect_core (D : Core) (colors : OmegaOne → Coloring D.points)
    (traces : OmegaOne → GoodTrace D.points) (htraces : Function.Surjective traces)
    {S T : Set carrier} (hSM : S ⊆ carrierSet D colors traces)
    (hTM : T ⊆ carrierSet D colors traces) (hS : IsPreconnected S) (hT : IsPreconnected T)
    (hSn : ¬S.Subsingleton) (hTn : ¬T.Subsingleton) : (S ∩ T ∩ D.points).Nonempty := by
  have hSd := dense_connected_subset D colors traces hSM hS hSn
  have hTd := dense_connected_subset D colors traces hTM hT hTn
  let R := S ∩ D.points
  rcases exists_locallyDense_of_dense_partition D.dense R inter_subset_right with hR | hB
  · obtain ⟨a, ha⟩ := htraces ⟨R, inter_subset_right, hR⟩
    obtain ⟨p, hpJ, hpT⟩ :=
      (stages D colors traces a).curve.separating_carrier.inter_nonempty hT hTd
    have hpR := carrier_mem_of_mem_curve D colors traces a (hTM hpT) hpJ
    change p ∈ (traces a).val at hpR
    rw [ha] at hpR
    exact ⟨p, ⟨hpR.1, hpT⟩, hpR.2⟩
  · obtain ⟨a, ha⟩ := htraces ⟨D.points \ R, sdiff_subset, hB⟩
    obtain ⟨p, hpJ, hpS⟩ :=
      (stages D colors traces a).curve.separating_carrier.inter_nonempty hS hSd
    have hpB := carrier_mem_of_mem_curve D colors traces a (hSM hpS) hpJ
    change p ∈ (traces a).val at hpB
    rw [ha] at hpB
    exact False.elim (hpB.2 ⟨hpS, hpB.1⟩)

/-- The core-intersection property expressed for subsets of the carrier subtype. -/
theorem subtype_connected_sets_intersect_core (D : Core)
    (colors : OmegaOne → Coloring D.points) (traces : OmegaOne → GoodTrace D.points)
    (htraces : Function.Surjective traces)
    (S T : Set (carrierSet D colors traces)) (hS : IsPreconnected S) (hT : IsPreconnected T)
    (hSn : ¬S.Subsingleton) (hTn : ¬T.Subsingleton) :
    (S ∩ T ∩ ((Subtype.val : carrierSet D colors traces → carrier) ⁻¹' D.points)).Nonempty := by
  have hSm : (Subtype.val '' S : Set carrier) ⊆ carrierSet D colors traces := by
    rintro _ ⟨x, _, rfl⟩
    exact x.property
  have hTm : (Subtype.val '' T : Set carrier) ⊆ carrierSet D colors traces := by
    rintro _ ⟨x, _, rfl⟩
    exact x.property
  have hSi : ¬(Subtype.val '' S : Set carrier).Subsingleton := by
    intro h
    exact hSn fun x hx y hy ↦ Subtype.ext (h (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))
  have hTi : ¬(Subtype.val '' T : Set carrier).Subsingleton := by
    intro h
    exact hTn fun x hx y hy ↦ Subtype.ext (h (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))
  obtain ⟨p, ⟨⟨x, hx, hxp⟩, ⟨y, hy, hyp⟩⟩, hpD⟩ :=
    connected_sets_intersect_core D colors traces htraces hSm hTm
      (hS.image Subtype.val continuous_subtypeVal.continuousOn)
      (hT.image Subtype.val continuous_subtypeVal.continuousOn) hSi hTi
  have hxy : x = y := Subtype.ext (hxp.trans hyp.symm)
  refine ⟨x, ⟨hx, hxy ▸ hy⟩, ?_⟩
  change x.val ∈ D.points
  rw [hxp]
  exact hpD

end TopologyByExample.Conj5Carrier
