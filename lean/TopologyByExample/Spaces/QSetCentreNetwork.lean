/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.QSetCentres
public import TopologyByExample.Theorems.QSetExtent
import TopologyByExample.Axioms.PseudoIntersectionAlephOne
import TopologyByExample.Theorems.NetworkExtensions

/-!
# A σ-locally finite k-network over a Q-set

The basis of the open copy together with the singletons of the centres
is a k-network. Countable metacompactness follows from the projection
onto the index set whenever all subsets of the latter are Gδ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- A continuous map with countably compact fibres into a space whose subsets
are all Gδ makes its domain countably metacompact. -/
theorem countablyMetacompact_of_countablyCompact_fibres {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : Continuous f)
    (hk : ∀ y, IsCountablyCompact (f ⁻¹' {y})) (hg : ∀ A : Set Y, IsGδ A) :
    CountablyMetacompactSpace X := by
  apply countablyMetacompactSpace_of_open_envelopes
  intro F hc ha he
  choose G ho hG using fun n ↦ (hg (f '' F n)).eq_iInter_nat
  refine ⟨fun k ↦ f ⁻¹' G k.unpair.1 k.unpair.2, fun _ ↦ (ho _ _).preimage hf, ?_, ?_⟩
  · intro k x hx
    have h := mem_image_of_mem f (ha (Nat.unpair_left_le k) hx)
    rw [hG] at h
    exact mem_iInter.mp h _
  · refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    obtain ⟨n, hn⟩ := (hk (f x)).elim_directed_cover (fun i ↦ (F i)ᶜ)
      (fun i ↦ (hc i).isOpen_compl) (by rw [← compl_iInter, he, compl_empty]; exact subset_univ _)
      (directed_of_isDirected_le fun _ _ h ↦ compl_subset_compl.mpr (ha h))
    have hm : f x ∈ f '' F n := by
      rw [hG]
      refine mem_iInter.mpr fun m ↦ ?_
      simpa only [Nat.unpair_pair, mem_preimage] using mem_iInter.mp hx (Nat.pair n m)
    obtain ⟨z, hz, heq⟩ := hm
    exact hn heq hz

namespace QSetCentres

open Space MrowkaQSetConstruction CardinalCharacteristics

/-- The images of a countable basis of the index space together with the singletons of the
centres form a σ-locally finite k-network. -/
theorem sigmaLocallyFiniteKNetwork : SigmaLocallyFiniteKNetwork Space := by
  obtain ⟨B, hB⟩ := exists_seq_basis Q
  let V (n : ℕ) := base '' B n
  refine .of_traces (D := range centre) (countable_range V) ?_
  intro x U hu
  obtain ⟨O, hs, ho, hx⟩ := mem_nhds_iff.mp hu
  have hp : base (proj x) ∈ O := by
    cases x with
    | base => exact hx
    | centre i => exact ho.2 i hx
  obtain ⟨_, ⟨n, rfl⟩, hn, hsub⟩ := hB.exists_subset_of_mem_open hp ho.1
  have hb : base (proj x) ∈ V n := mem_image_of_mem _ hn
  have hv : IsOpen (insert x (V n)) := by
    constructor
    · have he : base ⁻¹' insert x (V n) = B n := by
        ext i
        constructor
        · rintro (he | ⟨j, hj, hij⟩)
          · have : i = proj x := congrArg proj he
            exact this.symm ▸ hn
          · exact Space.base.inj hij ▸ hj
        exact fun h ↦ Or.inr (mem_image_of_mem _ h)
      rw [he]
      exact hB.isOpen (mem_range_self n)
    · rintro i (he | ⟨_, _, he⟩)
      · have : i = proj x := congrArg proj he
        exact Or.inr (this.symm ▸ hb)
      · cases he
  refine ⟨_, mem_range_self n, ?_, hv.mem_nhds (mem_insert _ _),
    (image_subset_iff.mpr hsub).trans hs, ?_⟩
  · rintro _ ⟨i, _, rfl⟩ ⟨j, he⟩
    cases he
  · cases x with
    | base => exact fun _ ↦ hb
    | centre i => exact fun h ↦ (h (mem_range_self i)).elim

/-- Martin's axiom at ℵ₁ suffices for countable metacompactness. -/
theorem countablyMetacompact_of_maAlephOne
    (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) : CountablyMetacompactSpace Space := by
  have hq : IsQSubset (univ : Set Q) := isQSubset_of_lt_pseudoIntersectionNumber
    ((Cardinal.mk_univ.trans cantorQ_card).trans_lt
      (aleph_one_lt_pseudoIntersectionNumber_of_maAlephOne hMA))
  refine countablyMetacompact_of_countablyCompact_fibres (f := proj)
    ⟨fun _ ho ↦ ⟨ho, fun _ h ↦ h⟩⟩ (fun i ↦ ?_) (fun A ↦ ?_)
  · refine Set.Finite.isCompact (s := proj ⁻¹' {i}) ?_ |>.isCountablyCompact
    refine ((finite_singleton (base i)).insert (centre i)).subset ?_
    rintro (j | j) (h : j = i)
    · exact Or.inr (congrArg base h)
    · exact Or.inl (congrArg centre h)
  · obtain ⟨F, hf, he⟩ := hq Aᶜ (subset_univ _)
    refine isGδ_iff_eq_iInter_nat.mpr ⟨fun n ↦ (F n)ᶜ, fun n ↦ (hf n).isOpen_compl, ?_⟩
    simpa only [inter_univ, compl_iUnion, compl_compl] using congrArg compl he

end QSetCentres

end TopologyByExample
