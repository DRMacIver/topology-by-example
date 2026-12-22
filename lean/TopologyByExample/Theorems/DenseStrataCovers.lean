/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseStrata
public import TopologyByExample.Theorems.Metacompactness
public import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# Covers and chain conditions of a dense stratification

We refine a topology by a dense stratification `r : X → P`. The refinement is first countable if
`X` is. If every element of `P` has only finitely many predecessors then the refinement of a
pseudometrizable space is metacompact, and it is not separable if `P` is uncountable. If `P` is a
countable union of sets of pairwise compatible elements then the refinement of a second countable
space satisfies the countable chain condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DenseStrata

variable {X P : Type*} [TopologicalSpace X] [PartialOrder P] (D : DenseStrata X P)

theorem nhds_eq (x : D.Space) : 𝓝 x = comap D.forget (𝓝 (D.forget x)) ⊓
    𝓟 {y | D.rank (D.forget x) ≤ D.rank (D.forget y)} := by
  ext s
  rw [D.mem_nhds_iff, mem_inf_principal, mem_comap]
  constructor
  · rintro ⟨U, hU, hx, h⟩
    exact ⟨U, hU.mem_nhds hx, fun y hy hr ↦ h y hy hr⟩
  · rintro ⟨V, hV, h⟩
    obtain ⟨U, hUV, hU, hx⟩ := _root_.mem_nhds_iff.1 hV
    exact ⟨U, hU, hx, fun y hy hr ↦ h (hUV hy) hr⟩

instance [FirstCountableTopology X] : FirstCountableTopology D.Space :=
  ⟨fun x ↦ by rw [D.nhds_eq]; infer_instance⟩

/-- Point-finite refinements are made separately for each stratum. -/
theorem metacompactSpace [PseudoMetrizableSpace X] (hP : ∀ p : P, (Iic p).Finite) :
    MetacompactSpace D.Space := by
  refine ⟨fun U hUo hU ↦ ?_⟩
  let up : P → Set X → Set D.Space := fun p O ↦
    {y | D.forget y ∈ O ∧ p ≤ D.rank (D.forget y)}
  let W : P → Set (Set X) := fun p ↦ {O | IsOpen O ∧ ∃ u ∈ U, up p O ⊆ u}
  have hV : ∀ p, ∃ V : Set (Set X), (∀ v ∈ V, IsOpen v) ∧ ⋃₀ W p ⊆ ⋃₀ V ∧
      (∀ x, {v ∈ V | x ∈ v}.Finite) ∧ ∀ v ∈ V, ∃ u ∈ U, up p v ⊆ u := fun p ↦ by
    let := pseudoMetrizableSpacePseudoMetric X
    have hS : IsOpen (⋃₀ W p) := isOpen_sUnion fun O hO ↦ hO.1
    obtain ⟨V, hVo, hV, hVf, hVW⟩ := MetacompactSpace.pointFinite_refinement (X := ⋃₀ W p)
      {o | IsOpen o ∧ ∃ O ∈ W p, Subtype.val '' o ⊆ O} (fun o ho ↦ ho.1)
      (eq_univ_of_forall fun x ↦ by
        obtain ⟨O, hO, hxO⟩ := x.property
        exact ⟨Subtype.val ⁻¹' O, ⟨hO.1.preimage continuous_subtypeVal, O, hO,
          image_preimage_subset _ _⟩, hxO⟩)
    refine ⟨image Subtype.val '' V, ?_, fun x hx ↦ ?_, fun x ↦ ?_, ?_⟩
    · rintro _ ⟨v, hv, rfl⟩
      exact hS.isOpenMap_subtypeVal _ (hVo v hv)
    · obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 (hV ▸ mem_univ (⟨x, hx⟩ : ⋃₀ W p))
      exact ⟨_, ⟨v, hv, rfl⟩, _, hxv, rfl⟩
    · by_cases hx : x ∈ ⋃₀ W p
      · refine (((hVf ⟨x, hx⟩).image Subtype.val).image (image Subtype.val)).subset ?_
        rintro _ ⟨⟨v, hv, rfl⟩, y, hy, hyx⟩
        obtain rfl : y = ⟨x, hx⟩ := Subtype.ext hyx
        exact ⟨v, ⟨⟨v, hv⟩, hy, rfl⟩, rfl⟩
      · refine finite_empty.subset ?_
        rintro _ ⟨⟨v, hv, rfl⟩, y, hy, hyx⟩
        exact hx (hyx ▸ y.property)
    · rintro _ ⟨v, hv, rfl⟩
      obtain ⟨o, ⟨-, O, ⟨-, u, hu, hOu⟩, hoO⟩, hvo⟩ := hVW v hv
      exact ⟨u, hu, fun y hy ↦ hOu ⟨hoO (image_mono hvo hy.1), hy.2⟩⟩
  choose V hVo hV hVf hVU using hV
  refine ⟨⋃ p, up p '' V p, ?_, eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_, ?_⟩
  · simp only [mem_iUnion]
    rintro _ ⟨p, v, hv, rfl⟩
    exact D.isOpen_basic (hVo p v hv) p
  · obtain ⟨u, hu, hxu⟩ := mem_sUnion.1 (hU ▸ mem_univ x)
    obtain ⟨O, hO, hxO, h⟩ := D.mem_nhds_iff.1 ((hUo u hu).mem_nhds hxu)
    obtain ⟨v, hv, hxv⟩ := hV (D.rank (D.forget x))
      ⟨O, ⟨hO, u, hu, fun y hy ↦ h y hy.1 hy.2⟩, hxO⟩
    exact ⟨_, mem_iUnion.2 ⟨_, v, hv, rfl⟩, hxv, le_rfl⟩
  · refine Finite.of_finite_image (f := Subtype.val)
      (((hP (D.rank (D.forget x))).biUnion fun p _ ↦
        (hVf p (D.forget x)).image (up p)).subset ?_) Subtype.val_injective.injOn
    rintro _ ⟨⟨w, hw⟩, hx, rfl⟩
    obtain ⟨p, v, hv, rfl⟩ := mem_iUnion.1 hw
    exact mem_iUnion₂.2 ⟨p, hx.2, v, ⟨hv, hx.1⟩, rfl⟩
  · simp only [mem_iUnion]
    rintro _ ⟨p, v, hv, rfl⟩
    exact hVU p v hv

theorem not_separableSpace [Nonempty X] [Uncountable P] (hP : ∀ p : P, (Iic p).Finite) :
    ¬SeparableSpace D.Space := by
  intro _
  obtain ⟨S, hS, hd⟩ := exists_countable_dense D.Space
  refine not_countable_univ ((hS.biUnion fun y _ ↦
    (hP (D.rank (D.forget y))).countable).mono fun p _ ↦ ?_)
  obtain ⟨x, -, hx⟩ := (D.dense_fibre p).inter_open_nonempty univ isOpen_univ univ_nonempty
  obtain ⟨y, hy, hyS⟩ := hd.inter_open_nonempty _ (D.isOpen_basic isOpen_univ p)
    ⟨D.forget.symm x, mem_univ _, (Eq.ge hx : p ≤ D.rank x)⟩
  exact mem_iUnion₂.2 ⟨y, hyS, hy.2⟩

/-- Two basic open sets with the same trace base set and compatible strata meet. -/
theorem countable_of_pairwiseDisjoint [SecondCountableTopology X] {κ : Type*} [Countable κ]
    (c : P → κ) (hc : ∀ p q, c p = c q → ∃ s, p ≤ s ∧ q ≤ s) (S : Set (Set D.Space))
    (hS : ∀ s ∈ S, IsOpen s ∧ s.Nonempty) (hd : S.PairwiseDisjoint id) : S.Countable := by
  obtain ⟨b, hb, -, hbb⟩ := exists_countable_basis X
  have h : ∀ s : S, ∃ (u : b) (p : P), u.val.Nonempty ∧
      ∀ y : D.Space, D.forget y ∈ u.val → p ≤ D.rank (D.forget y) → y ∈ s.val := fun s ↦ by
    obtain ⟨x, hx⟩ := (hS s s.property).2
    obtain ⟨O, hO, hxO, h⟩ := D.mem_nhds_iff.1 ((hS s s.property).1.mem_nhds hx)
    obtain ⟨u, hu, hxu, huO⟩ := hbb.exists_subset_of_mem_open hxO hO
    exact ⟨⟨u, hu⟩, _, ⟨_, hxu⟩, fun y hy hr ↦ h y (huO hy) hr⟩
  choose u p hu hs using h
  have : Countable b := hb.to_subtype
  have hinj : Function.Injective fun s ↦ (u s, c (p s)) := fun s s' hss ↦ by
    by_contra hne
    obtain ⟨hu', hp'⟩ : u s = u s' ∧ c (p s) = c (p s') := Prod.ext_iff.1 hss
    obtain ⟨q, hq, hq'⟩ := hc _ _ hp'
    obtain ⟨y, hy, hyq⟩ := (D.dense_fibre q).inter_open_nonempty _
      (hbb.isOpen (u s).property) (hu s)
    have hyq : D.rank y = q := hyq
    exact disjoint_left.1 (hd s.property s'.property fun h ↦ hne (Subtype.ext h))
      (hs s (D.forget.symm y) hy (hq.trans_eq hyq.symm))
      (hs s' (D.forget.symm y) (show y ∈ (u s').val from hu' ▸ hy) (hq'.trans_eq hyq.symm))
  exact countable_coe_iff.1 hinj.countable

/-- Uncountably many pairwise incompatible elements give a cellular family. -/
theorem exists_pairwiseDisjoint [Nonempty X] {T : Set P} (hT : ¬T.Countable)
    (h : ∀ p ∈ T, ∀ q ∈ T, p ≠ q → ∀ s, p ≤ s → ¬q ≤ s) :
    ¬∀ S : Set (Set D.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro hc
  let up : P → Set D.Space := fun p ↦ {y | D.forget y ∈ univ ∧ p ≤ D.rank (D.forget y)}
  have hup : ∀ p, (up p).Nonempty := fun p ↦ by
    obtain ⟨x, -, hx⟩ := (D.dense_fibre p).inter_open_nonempty univ isOpen_univ univ_nonempty
    exact ⟨D.forget.symm x, mem_univ _, (Eq.ge hx : p ≤ D.rank x)⟩
  have hdis : ∀ p ∈ T, ∀ q ∈ T, p ≠ q → Disjoint (up p) (up q) := fun p hp q hq hne ↦
    disjoint_left.2 fun y hy hy' ↦ h p hp q hq hne _ hy.2 hy'.2
  have hi : InjOn up T := fun p hp q hq hpq ↦ by
    by_contra hne
    obtain ⟨y, hy⟩ := hup p
    exact disjoint_left.1 (hdis p hp q hq hne) hy (hpq ▸ hy)
  refine hT (countable_of_injective_of_countable_image hi (hc (up '' T) ?_ ?_))
  · rintro _ ⟨p, -, rfl⟩
    exact ⟨D.isOpen_basic isOpen_univ p, hup p⟩
  · rintro _ ⟨p, hp, rfl⟩ _ ⟨q, hq, rfl⟩ hne
    exact hdis p hp q hq fun h ↦ hne (h ▸ rfl)

end TopologyByExample.DenseStrata
