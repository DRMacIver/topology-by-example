/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.Theorems.UniverseProperties.StrongMeasureZero
import TopologyByExample.Theorems.GroupableHurewicz
import all TopologyByExample.Theorems.HurewiczGroupable
import TopologyByExample.Theorems.TinyBundle006
import TopologyByExample.Axioms.CichonDiagram
import Mathlib.Topology.MetricSpace.PiNat

/-!
# Rudin's question about closed nowhere dense sets

Suppose that every closed nowhere dense set in a separable metric space is σ-compact.
Remove the largest open σ-compact part. The remainder embeds densely with dense
complement in a compact metric space. If cov(ℳ) < 𝔟, a cover of this compactification
by meagre sets gives bounded selections from countable open covers of the remainder.
Thus the remainder is meagre in itself, so it too is σ-compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Cardinal hiding univ
open Filter Set Topology TopologicalSpace
open TopologyByExample.CardinalCharacteristics TopologyByExample.SelectionPrinciples
open TopologyByExample.OpenProblems.PearlTopologyProceedings2

namespace TopologyByExample.OpenProblems.Resolved.RudinCategory

variable {X : Type} [TopologicalSpace X]

private def Property (X : Type) [TopologicalSpace X] : Prop :=
  ∀ F : Set X, IsClosed F → IsNowhereDense F → IsSigmaCompact F

private theorem Property.hull (h : Property X) {S : Set X} (hs : IsMeagre S) :
    ∃ K : Set X, IsSigmaCompact K ∧ S ⊆ K := by
  obtain ⟨F, hn, hc, hF⟩ := isMeagre_iff_countable_union_isNowhereDense.mp hs
  refine ⟨⋃ A ∈ F, closure A, isSigmaCompact_biUnion hc
    (fun A ha ↦ h _ isClosed_closure (hn A ha).closure), hF.trans ?_⟩
  rintro x ⟨A, ha, hx⟩
  exact mem_iUnion₂.mpr ⟨A, ha, subset_closure hx⟩

/-- Use one bound for each σ-compact image, then dominate all those bounds. -/
private theorem bounded {Y : Type} [TopologicalSpace Y] (e : X → Y) (he : IsEmbedding e)
    (hd : Dense (range e)) (h : Property X)
    {F : Set (Set Y)} (hm : ∀ M ∈ F, IsMeagre M) (hf : ⋃₀ F = univ)
    (hc : #F < CardinalCharacteristics.boundingNumber) : BoundedCovers (range e) := by
  intro U ho hu
  let f : X → range e := rangeFactorization e
  have hcont : Continuous f := he.continuous.rangeFactorization
  choose A hA ha using fun M : F ↦ h.hull
    (isMeagre_preimage_of_isEmbedding_dense he hd (hm _ M.property))
  have hbound (M : F) : ∃ b : ℕ → ℕ, ∀ x ∈ A M,
      ∀ᶠ n in atTop, ∃ i ≤ b n, f x ∈ U n i := by
    have : SigmaCompactSpace (A M) := isSigmaCompact_iff_sigmaCompactSpace.mp (hA M)
    obtain ⟨b, hb⟩ := (hurewicz_of_sigmaCompact (X := A M)).exists_bound
      (fun n i ↦ (f ∘ Subtype.val) ⁻¹' U n i)
      (fun n i ↦ (ho n i).preimage (hcont.comp continuous_subtypeVal))
      (fun n x ↦ hu n (f x))
    exact ⟨b, fun x hx ↦ hb ⟨x, hx⟩⟩
  choose b hb using hbound
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt (F := range b) (mk_range_le.trans_lt hc)
  refine ⟨g, fun y ↦ ?_⟩
  obtain ⟨x, rfl⟩ := rangeFactorization_surjective (f := e) y
  obtain ⟨M, hM, hx⟩ := mem_sUnion.mp (hf.symm ▸ mem_univ (e x))
  let m : F := ⟨M, hM⟩
  filter_upwards [hb m x (ha m hx), hg _ (mem_range_self m)] with n hn hgn
  obtain ⟨i, hi, hx⟩ := hn
  exact ⟨i, hi.trans hgn, hx⟩

private theorem compactification [Nonempty X] (h : Property X)
    (hsmall : meagreCoveringNumber < CardinalCharacteristics.boundingNumber)
    {Y : Type} [TopologicalSpace Y] [CompactSpace Y] [MetrizableSpace Y]
    (e : X → Y) (he : IsEmbedding e) (hd : Dense (range e))
    (hno : ∀ U : Set X, IsOpen U → IsSigmaCompact U → U.Nonempty → False) : False := by
  let := metrizableSpaceMetric Y
  have : Nonempty Y := Nonempty.map e inferInstance
  have hd' : Dense (range e)ᶜ := by
    refine dense_iff_inter_open.mpr fun U hu hU ↦ ?_
    by_contra he'
    have hs : U ⊆ range e := fun y hy ↦ by_contra fun hny ↦ he' ⟨y, hy, hny⟩
    have : LocallyCompactSpace U := hu.locallyCompactSpace
    have hc : IsSigmaCompact U := isSigmaCompact_iff_sigmaCompactSpace.mpr inferInstance
    refine hno _ (hu.preimage he.continuous) (he.isSigmaCompact_iff.mpr ?_) ?_
    · rwa [image_preimage_eq_of_subset hs]
    obtain ⟨y, hy⟩ := hU
    obtain ⟨x, rfl⟩ := hs hy
    exact ⟨x, hy⟩
  have hcrowded : ¬ HasIsolatedPoint Y := by
    rintro ⟨y, hy⟩
    obtain ⟨x, hx, ha⟩ := hd.inter_open_nonempty _ hy (singleton_nonempty y)
    obtain ⟨z, hz, hb⟩ := hd'.inter_open_nonempty _ hy (singleton_nonempty y)
    exact hb ((show x = z from Eq.trans hx (Eq.symm hz)) ▸ ha)
  have hne : {κ | ∃ F : Set (Set Y), (∀ M ∈ F, IsMeagre M) ∧ ⋃₀ F = univ ∧ #F = κ}.Nonempty := by
    refine ⟨_, range fun y : Y ↦ {y}, ?_, by ext; simp, rfl⟩
    rintro _ ⟨y, rfl⟩
    refine IsNowhereDense.isMeagre (isClosed_singleton.isNowhereDense_iff.mpr ?_)
    by_contra h'
    obtain ⟨z, hz⟩ := Set.ne_empty_iff_nonempty.mp h'
    have hzy : z = y := interior_subset hz
    subst z
    exact hcrowded ⟨y, isOpen_iff_mem_nhds.mpr (by simpa using mem_interior_iff_mem_nhds.mp hz)⟩
  obtain ⟨F, hm, hf, hc⟩ := csInf_mem hne
  have hb := bounded e he hd h hm hf
    ((show #F = meagreCoveringNumberOf Y from hc).trans_lt
      ((meagreCoveringNumberOf_eq_baire Y hcrowded).trans_lt hsmall))
  obtain ⟨K, hK, hk⟩ := h.hull (isMeagre_preimage_of_isEmbedding_dense he hd (hb.isMeagre hd'))
  refine hno univ isOpen_univ ?_ univ_nonempty
  rwa [show univ = K from (eq_univ_of_forall fun x ↦ hk (mem_range_self x)).symm]

private theorem union_compact {A B : Set X} (ha : IsSigmaCompact A) (hb : IsSigmaCompact B) :
    IsSigmaCompact (A ∪ B) := by
  rw [← sUnion_pair]
  refine isSigmaCompact_sUnion _ (by simp) ?_
  rintro ⟨U, hU⟩
  rcases Set.mem_insert_iff.mp hU with rfl | hU
  · exact ha
  obtain rfl := mem_singleton_iff.mp hU
  exact hb

/-- The strict inequality cov(ℳ) < 𝔟 suffices. -/
public theorem of_covering_lt_bounding
    (hsmall : meagreCoveringNumber < CardinalCharacteristics.boundingNumber) :
    RudinA14SeparableMetricNowhereDenseClosedSigmaCompact := by
  intro X _ hsep hmet hp
  let := metrizableSpaceMetric X
  have h : Property X := fun F hF hn ↦ isSigmaCompact_iff_sigmaCompactSpace.mpr (hp F hF hn)
  let S := {V : Set X | IsOpen V ∧ IsSigmaCompact V}
  let G := ⋃₀ S
  have ho : IsOpen G := isOpen_sUnion fun V hV ↦ hV.1
  have hg : IsSigmaCompact G := by
    obtain ⟨T, hc, ht, he⟩ := isOpen_sUnion_countable S fun V hV ↦ hV.1
    change IsSigmaCompact (⋃₀ S)
    rw [← he]
    exact isSigmaCompact_sUnion T hc fun V ↦ (ht V.property).2
  by_cases hfull : G = univ
  · exact isSigmaCompact_univ_iff.mp (hfull ▸ hg)
  let Y := Gᶜ
  have : Nonempty Y := by
    by_contra! hempty
    exact hfull (eq_univ_of_forall fun x ↦ by_contra fun hx ↦ isEmptyElim (⟨x, hx⟩ : Y))
  have hy : Property Y := by
    intro F hF hn
    exact Subtype.isSigmaCompact_iff.mpr (h _ (ho.isClosed_compl.isClosedMap_subtypeVal _ hF)
      hn.image_val)
  have hno (U : Set Y) (hu : IsOpen U) (hc : IsSigmaCompact U) (hne : U.Nonempty) : False := by
    obtain ⟨W, hw, he⟩ := isOpen_induced_iff.mp hu
    have heq : G ∪ Subtype.val '' U = G ∪ W := by
      rw [← he, image_preimage_eq_inter_range, Subtype.range_val]
      ext x
      simp only [Y, mem_union, mem_inter_iff, mem_compl_iff]
      tauto
    have hmem : G ∪ W ∈ S := ⟨ho.union hw, heq ▸
      union_compact hg (Subtype.isSigmaCompact_iff.mp hc)⟩
    obtain ⟨x, hx⟩ := hne
    have hxW : x.val ∈ W := show x ∈ Subtype.val ⁻¹' W from he.symm ▸ hx
    exact x.property (show x.val ∈ G from ⟨_, hmem, Or.inr hxW⟩)
  let := metrizableSpaceMetric Y
  obtain ⟨e, he⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := Y)
  have : CompactSpace (closure (range e)) :=
    isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  let f : Y → closure (range e) := inclusion subset_closure ∘ rangeFactorization e
  have hd : DenseRange f :=
    ((denseRange_inclusion_iff subset_closure).mpr subset_rfl).comp
      rangeFactorization_surjective.denseRange (continuous_inclusion subset_closure)
  exact (compactification hy hsmall f (he.codRestrict _ _) hd hno).elim

/-- TBE-OP-4278 follows from Borel's conjecture. -/
public theorem of_borelConjecture (h : BorelConjecture) :
    RudinA14SeparableMetricNowhereDenseClosedSigmaCompact := by
  have hr := metrizableRothbergerCountable_iff_borelConjecture.mpr h
  have hm : meagreCoveringNumber = ℵ₁ := by
    by_contra hlarge
    exact TopologicalAlternatives.restrictions.2.2
      (TopologicalAlternatives.smallLindelofRothberger_of_covering hlarge) hr
  exact of_covering_lt_bounding (hm.trans_lt (aleph_one_le_boundingNumber.lt_of_ne' fun hb ↦
    TopologicalAlternatives.not_metrizableRothbergerCountable_of_bounding hb hr))

end TopologyByExample.OpenProblems.Resolved.RudinCategory
