/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.KnasterQuotientExtras
public import TopologyByExample.Theorems.DoubleJonesConnected
public import TopologyByExample.Theorems.LeafBundle009
public import TopologyByExample.Theorems.TinyBundle044
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SparseTwin002
public import TopologyByExample.Theorems.SparseTwin005
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin010
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.TinyBundle001

/-!
# Quotient fans over Lindelöf spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.KnasterQuotient

open KnasterKuratowski
local notation "K" => KnasterKuratowskiFan
variable {X : Type*} [TopologicalSpace X]

/-- The countable base of the fan preserves hereditary Lindelöfness in the product. -/
theorem hereditary [HereditarilyLindelofSpace X] : HereditarilyLindelofSpace (Space X) := by
  have : HereditarilyLindelofSpace (X × K) :=
    SatW1.hereditarilyLindelofSpace_prod_of_secondCountable
  refine ⟨fun s _ ↦ ?_⟩
  let q := Collapse.mk (fibre X)
  have h := (HereditarilyLindelofSpace.isLindelof (q ⁻¹' s)).image
    (show Continuous q from Collapse.continuous_mk)
  rwa [image_preimage_eq s Collapse.surjective_mk] at h

/-- Normality passes to the quotient by the closed tip fibre. -/
theorem normal_hereditary [HereditarilyLindelofSpace X] [RegularSpace X] [T2Space X] :
    NormalSpace (Space X) := by
  have : HereditarilyLindelofSpace (X × K) :=
    SatW1.hereditarilyLindelofSpace_prod_of_secondCountable
  exact Collapse.normalSpace (isClosed_singleton.preimage continuous_snd)

/-- A closed image of a first-countable space is Fréchet–Urysohn. -/
theorem frechet_first [FirstCountableTopology X] : FrechetUrysohnSpace (Space X) := by
  refine ⟨fun s y hy ↦ ?_⟩
  let q := Collapse.mk (fibre X)
  have hc : IsClosed (fibre X) := isClosed_singleton.preimage continuous_snd
  have he : q '' (q ⁻¹' s) = s := image_preimage_eq s Collapse.surjective_mk
  obtain ⟨x,hx,rfl⟩ := (Collapse.isClosedMap_mk hc).closure_image_subset
    (q ⁻¹' s) (show y ∈ closure (q '' (q ⁻¹' s)) by rwa [he])
  obtain ⟨u, hu, ht⟩ := FrechetUrysohnSpace.closure_subset_seqClosure (q ⁻¹' s) hx
  exact ⟨q ∘ u, hu, Collapse.continuous_mk.continuousAt.tendsto.comp ht⟩

/-- A countable neighbourhood base at the common tip precludes a closed discrete sequence
of labels. -/
theorem compact_of_first [LindelofSpace X] [T1Space X] [FirstCountableTopology (Space X)] :
    CompactSpace X := by
  by_contra h
  obtain ⟨D, hi, hc, hd⟩ := exists_infinite_closed_discrete_of_not_compact X h
  obtain ⟨a, ha⟩ := hi.nonempty
  let q := Collapse.mk (fibre X)
  let t := q (a, apexPt)
  obtain ⟨W, hw⟩ := (𝓝 t).exists_antitone_basis
  let j := Function.invFun hi.natEmbedding
  have hj : Function.Surjective j := Function.invFun_surjective hi.natEmbedding.injective
  have hex (d : D) : ∃ z : K, q (d.val,z) ∈ W (j d) ∧ z ≠ apexPt := by
    let f (z : K) := q (d.val,z)
    have hf : Continuous f := Collapse.continuous_mk.comp (continuous_const.prodMk continuous_id)
    have he : f apexPt = t := Collapse.mk_eq_mk_of_mem rfl rfl
    have hm : f ⁻¹' W (j d) ∈ 𝓝 apexPt :=
      hf.continuousAt.preimage_mem_nhds (he.symm ▸ hw.mem (j d))
    by_contra! hn
    have ho : IsOpen ({apexPt} : Set K) := isOpen_iff_mem_nhds.mpr (by
      rintro x rfl
      exact mem_of_superset hm fun z hz ↦ hn z hz)
    have : PreconnectedSpace K := KnasterKuratowskiFan.preconnectedSpace
    have hall :=
      (show IsClopen {apexPt} from ⟨isClosed_singleton, ho⟩).eq_univ (singleton_nonempty _)
    exact KnasterDowkerBouquet.kBase_ne_kApex
      (show KnasterDowkerBouquet.kBase ∈ ({apexPt} : Set K) by rw [hall]; trivial)
  choose z hz hne using hex
  have : DiscreteTopology D := isDiscrete_iff_discreteTopology.mp hd
  have hg : IsClosed {u : D × K | z u.1 = u.2} :=
    isClosed_eq ((show Continuous z from continuous_of_discreteTopology).comp continuous_fst)
      continuous_snd
  have hc' : IsClosed (fibre X) := isClosed_singleton.preimage continuous_snd
  have hcl := Collapse.isClosedMap_mk hc' _
    ((hc.isClosedEmbedding_subtypeVal.prodMap IsClosedEmbedding.id).isClosedMap _ hg)
  have hn : t ∈ (q '' (Prod.map Subtype.val id '' {u : D × K | z u.1 = u.2}))ᶜ := by
    exact fun ⟨_, ⟨u, hu, rfl⟩, he⟩ ↦ hne u.1
      ((show z u.1 = u.2 from hu).trans (Collapse.mem_of_mk_eq_mk_of_mem he rfl))
  obtain ⟨n, _, hn'⟩ := hw.toHasBasis.mem_iff.mp (hcl.isOpen_compl.mem_nhds hn)
  obtain ⟨d, rfl⟩ := hj n
  exact hn' (hz d) ⟨_, ⟨(d,z d), rfl, rfl⟩, rfl⟩

/-- A countable basis at the apex lifts to a countable neighbourhood basis of the
entire collapsed fibre when the label space is compact. -/
theorem first_compact [CompactSpace X] [FirstCountableTopology X] :
    FirstCountableTopology (Space X) := by
  let q := Collapse.mk (fibre X)
  have hc : IsClosedMap q := Collapse.isClosedMap_mk (isClosed_singleton.preimage continuous_snd)
  constructor
  intro y
  obtain ⟨a,rfl⟩ := Collapse.surjective_mk y
  change IsCountablyGenerated (𝓝 (q a))
  rw [← map_comap_of_surjective (show Function.Surjective q from Collapse.surjective_mk)
    (𝓝 (q a)), hc.comap_nhds_eq Collapse.continuous_mk]
  by_cases ha : a ∈ fibre X
  · have he : q ⁻¹' {q a} = (Prod.snd : X × K → K) ⁻¹' {apexPt} := by
      ext z
      exact ⟨fun h ↦ Collapse.mem_of_mk_eq_mk_of_mem h ha,
        fun h ↦ Collapse.mk_eq_mk_of_mem h ha⟩
    rw [he, ← isClosedMap_snd_of_compactSpace.comap_nhds_eq continuous_snd]
    infer_instance
  · have he : q ⁻¹' {q a} = {a} := by
      ext z
      exact ⟨fun h ↦ (Collapse.eq_of_mk_eq_mk_of_notMem (Eq.symm h) ha).symm,
        fun h ↦ congrArg q h⟩
    rw [he, nhdsSet_singleton]
    infer_instance

/-- A second countable quotient fan has second countable labels. -/
theorem second_labels [SecondCountableTopology (Space X)] : SecondCountableTopology X :=
  section_closed.isInducing.secondCountableTopology

end TopologyByExample.KnasterQuotient
