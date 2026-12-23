/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UncountableStrata
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase

/-!
# σ-locally finite bases and stratified refinements

If every neighbourhood of a Lindelöf subspace is dense, then a σ-locally finite base of the whole
space is countable. In a refinement of a second countable space by dense strata with a least
stratum, the least stratum is such a subspace.

## Main results

* `TopologyByExample.secondCountableTopology_of_isLindelof_of_dense`
* `TopologyByExample.DenseStrata.secondCountableTopology_of_sigmaLocallyFiniteBase`
* `TopologyByExample.FlatCantor.not_sigmaLocallyFiniteBase`,
  `TopologyByExample.FlatCube.not_sigmaLocallyFiniteBase`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- A space with a σ-locally finite base is second countable if it has a Lindelöf subspace all of
whose open neighbourhoods are dense. -/
theorem secondCountableTopology_of_isLindelof_of_dense {X : Type*} [TopologicalSpace X]
    [SigmaLocallyFiniteBase X] {Z : Set X} (hZ : IsLindelof Z)
    (hd : ∀ W, IsOpen W → Z ⊆ W → Dense W) : SecondCountableTopology X := by
  obtain ⟨B, hB, hf⟩ := SigmaLocallyFiniteBase.exists_basis (X := X)
  have key (n : ℕ) : {b ∈ B n | b.Nonempty}.Countable := by
    choose N hN hNf using hf n
    obtain ⟨t, ht, htZ⟩ := hZ.elim_nhds_subcover' (fun x _ ↦ interior (N x))
      fun x _ ↦ interior_mem_nhds.mpr (hN x)
    have hW := hd (⋃ x ∈ t, interior (N x)) (isOpen_biUnion fun _ _ ↦ isOpen_interior) htZ
    refine (ht.biUnion fun x _ ↦ ((hNf x).countable.image Subtype.val)).mono ?_
    rintro b ⟨hb, hne⟩
    obtain ⟨y, hyb, hy⟩ := hW.inter_open_nonempty b (hB.isOpen (mem_iUnion.mpr ⟨n, hb⟩)) hne
    obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.mp hy
    exact mem_iUnion₂.mpr ⟨x, hx, ⟨b, hb⟩, ⟨y, hyb, interior_subset hyx⟩, rfl⟩
  have hc : (⋃ n, {b ∈ B n | b.Nonempty}).Countable := countable_iUnion key
  refine IsTopologicalBasis.secondCountableTopology (b := ⋃ n, {b ∈ B n | b.Nonempty}) ?_ hc
  refine isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ ?_) fun x U hx hU ↦ ?_
  · obtain ⟨n, hn⟩ := mem_iUnion.mp hs
    exact hB.isOpen (mem_iUnion.mpr ⟨n, hn.1⟩)
  · obtain ⟨b, hb, hxb, hbU⟩ := hB.exists_subset_of_mem_open hx hU
    obtain ⟨n, hn⟩ := mem_iUnion.mp hb
    exact ⟨b, mem_iUnion.mpr ⟨n, hn, x, hxb⟩, hxb, hbU⟩

namespace DenseStrata

variable {X P : Type*} [TopologicalSpace X] [PartialOrder P] (D : DenseStrata X P)

/-- A refinement of a second countable space by dense strata with a least stratum is second
countable if it has a σ-locally finite base. -/
theorem secondCountableTopology_of_sigmaLocallyFiniteBase [SecondCountableTopology X] [OrderBot P]
    [SigmaLocallyFiniteBase D.Space] : SecondCountableTopology D.Space := by
  let Z : Set D.Space := {x | D.rank (D.forget x) = ⊥}
  have hi : IsInducing fun z : Z ↦ D.forget z := isInducing_iff_nhds.mpr fun z ↦ by
    have hz : D.rank (D.forget z) = ⊥ := z.property
    have hu : {y | D.rank (D.forget z) ≤ D.rank (D.forget y)} = univ :=
      eq_univ_of_forall fun y ↦ hz.trans_le bot_le
    rw [nhds_subtype_eq_comap, D.nhds_eq, hu, principal_univ, inf_top_eq, comap_comap]
    rfl
  have : SecondCountableTopology Z := hi.secondCountableTopology
  refine secondCountableTopology_of_isLindelof_of_dense
    (isLindelof_iff_lindelofSpace.mpr inferInstance : IsLindelof Z) fun W hW hZW ↦ ?_
  refine dense_iff_inter_open.mpr fun s hs ⟨y, hy⟩ ↦ ?_
  obtain ⟨U, hU, hyU, hUs⟩ := D.isOpen_iff.mp hs y hy
  obtain ⟨z, hz, hzb⟩ := (D.dense_fibre ⊥).inter_open_nonempty U hU ⟨_, hyU⟩
  have hzb : D.rank z = ⊥ := hzb
  obtain ⟨V, hV, hzV, hVW⟩ := D.isOpen_iff.mp hW (D.forget.symm z) (hZW hzb)
  obtain ⟨w, hw, hwy⟩ := (D.dense_fibre (D.rank (D.forget y))).inter_open_nonempty (U ∩ V)
    (hU.inter hV) ⟨z, hz, hzV⟩
  exact ⟨D.forget.symm w, hUs _ hw.1 (Eq.ge hwy), hVW _ hw.2 (hzb.trans_le bot_le)⟩

end DenseStrata

/-- The Cantor set stratified by an uncountable antichain has no σ-locally finite base. -/
theorem FlatCantor.not_sigmaLocallyFiniteBase : ¬SigmaLocallyFiniteBase FlatCantor.Space :=
  fun _ ↦
    have := FlatCantor.data.secondCountableTopology_of_sigmaLocallyFiniteBase
    FlatCantor.not_lindelofSpace inferInstance

/-- The Hilbert cube stratified by an uncountable antichain has no σ-locally finite base. -/
theorem FlatCube.not_sigmaLocallyFiniteBase : ¬SigmaLocallyFiniteBase FlatCube.Space :=
  fun _ ↦
    have := FlatCube.data.secondCountableTopology_of_sigmaLocallyFiniteBase
    FlatCube.not_lindelofSpace inferInstance

end TopologyByExample
