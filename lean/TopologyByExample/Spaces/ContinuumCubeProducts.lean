/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.OmegaOneTimesSuccessor
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Theorems.OrdinalCardinalities
public import Mathlib.Topology.Order.SuccPred

/-!
# Products of ordinal and long rays with the continuum cube

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology Cardinal Prod.Lex
namespace TopologyByExample.ContinuumCubeProducts

/-- The closed first uncountable ordinal embeds as a closed subspace of the continuum cube. -/
theorem exists_isClosedEmbedding_ordinal :
    ∃ f : WithTop OmegaOne → ContinuumCube, IsClosedEmbedding f := by
  classical
  have hcard : #(WithTop OmegaOne) ≤ #unitInterval := by
    change #(Option OmegaOne) ≤ #unitInterval
    rw [mk_option, OrdinalCardinalities.omegaOne, mk_unitInterval]
    rw [add_eq_left (aleph0_le_aleph _) (one_le_aleph0.trans (aleph0_le_aleph _))]
    exact aleph_one_le_continuum
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hcard
  let r : unitInterval → WithTop OmegaOne := Function.invFun e
  have hr : Function.Surjective r := Function.invFun_surjective e.injective
  let f : WithTop OmegaOne → ContinuumCube := fun x i ↦ if x ≤ r i then 1 else 0
  have hf : Continuous f := by
    apply continuous_pi
    intro i
    have hc : Continuous ((Iic (r i)).indicator
        (fun _ : WithTop OmegaOne ↦ (1 : unitInterval))) :=
      (show IsClopen (Iic (r i)) from ⟨isClosed_Iic, SuccOrder.isOpen_Iic⟩).continuous_indicator
        continuous_const
    convert hc using 1
    funext x
    simp only [f, Set.indicator_apply, mem_Iic]
  have hi : Function.Injective f := by
    intro x y h
    obtain ⟨i, hi⟩ := hr x
    obtain ⟨j, hj⟩ := hr y
    have hx := congrFun h i
    have hy := congrFun h j
    simp only [f, hi, le_refl, ite_true] at hx
    simp only [f, hj, le_refl, ite_true] at hy
    have hyx : y ≤ x := by by_contra hn; simp [hn] at hx
    have hxy : x ≤ y := by by_contra hn; simp [hn] at hy
    exact le_antisymm hxy hyx
  let : CompactSpace (WithTop OmegaOne) := OmegaOnePlusOne.homeomorphWithTop.compactSpace
  exact ⟨f, hf.isClosedEmbedding hi⟩

/-- The product of omega one with the continuum cube is not normal. -/
theorem not_normalSpace_omegaOne : ¬NormalSpace (OmegaOne × ContinuumCube) := by
  intro h
  obtain ⟨f, hf⟩ := exists_isClosedEmbedding_ordinal
  exact OmegaOne.not_normalSpace_prod_withTop (IsClosedEmbedding.id.prodMap hf).normalSpace

/-- The zero-height ordinal copy is closed in the long ray. -/
theorem isClosed_range_ofOmegaOne : IsClosed (range LongRay.ofOmegaOne) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  obtain ⟨⟨α, t⟩, rfl⟩ := toLex.surjective x
  have ht : icoZero < t := by
    apply lt_of_le_of_ne (icoZero_le t)
    intro he
    exact hx ⟨α, by simp only [LongRay.ofOmegaOne, he]⟩
  let U : Set LongRay := Ioo (LongRay.ofOmegaOne α) (LongRay.ofOmegaOne (Order.succ α))
  have hxU : toLex (α, t) ∈ U := by
    constructor
    · exact toLex_lt_toLex.2 (Or.inr ⟨rfl, ht⟩)
    · exact toLex_lt_toLex.2 (Or.inl (Order.lt_succ α))
  apply mem_of_superset (isOpen_Ioo.mem_nhds hxU)
  rintro y hy ⟨β, rfl⟩
  have hαβ := LongRay.strictMono_ofOmegaOne.lt_iff_lt.mp hy.1
  have hβα := LongRay.strictMono_ofOmegaOne.lt_iff_lt.mp hy.2
  exact (Order.succ_le_of_lt hαβ).not_gt hβα

/-- The ordinal copy embeds as a closed subspace of the long ray. -/
theorem isClosedEmbedding_ofOmegaOne : IsClosedEmbedding LongRay.ofOmegaOne :=
  ⟨⟨LongRay.isInducing_ofOmegaOne, LongRay.strictMono_ofOmegaOne.injective⟩,
    isClosed_range_ofOmegaOne⟩

/-- The product of the long ray with the continuum cube is not normal. -/
theorem not_normalSpace_longRay : ¬NormalSpace (LongRay × ContinuumCube) := by
  intro h
  obtain ⟨f, hf⟩ := exists_isClosedEmbedding_ordinal
  exact OmegaOne.not_normalSpace_prod_withTop
    (isClosedEmbedding_ofOmegaOne.prodMap hf).normalSpace

/-- A product is countably compact if each countable subset of its first factor
lies in a compact set and its second factor is compact. -/
theorem countablyCompactSpace_prod_of_compact_containers {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace Y]
    (hX : ∀ s : Set X, s.Countable → ∃ K : Set X, IsCompact K ∧ s ⊆ K) :
    CountablyCompactSpace (X × Y) := by
  refine ⟨IsCountablyCompact.of_seq_clusterPt ?_⟩
  intro u _
  obtain ⟨K, hK, hsub⟩ := hX (range fun n ↦ (u n).1) (countable_range _)
  obtain ⟨x, _, hx⟩ := (hK.prod isCompact_univ).isCountablyCompact.seq_clusterPt u
    (Filter.Eventually.of_forall fun n ↦ ⟨hsub (mem_range_self n), mem_univ _⟩)
  exact ⟨x, mem_univ _, hx⟩

/-- The ordinal product with the continuum cube is countably compact. -/
theorem countablyCompactSpace_omegaOne : CountablyCompactSpace (OmegaOne × ContinuumCube) := by
  apply countablyCompactSpace_prod_of_compact_containers
  intro s hs
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hs
  exact ⟨Iic b, OmegaOne.isCompact_Iic b, hb⟩

/-- The long-ray product with the continuum cube is countably compact. -/
theorem countablyCompactSpace_longRay : CountablyCompactSpace (LongRay × ContinuumCube) := by
  apply countablyCompactSpace_prod_of_compact_containers
  intro s hs
  obtain ⟨b, hb⟩ := LongRay.bddAbove_of_countable hs
  exact ⟨Icc ⊥ b, isCompact_Icc, fun x hx ↦ ⟨bot_le, hb hx⟩⟩

/-- Any nonempty product with the continuum cube has cardinality greater than continuum. -/
theorem continuum_lt_cardinal_prod (X : Type) [Nonempty X] : 𝔠 < #(X × ContinuumCube) := by
  have h := mk_le_of_injective (f := fun y : ContinuumCube ↦ ((Classical.choice ‹Nonempty X›), y))
    (fun a b h ↦ congrArg Prod.snd h)
  rw [ContinuumCube.cardinality] at h
  exact (cantor 𝔠).trans_le h

/-- Any nonempty product with the continuum cube fails continuum cardinality. -/
theorem not_cardinalityContinuum_prod (X : Type) [Nonempty X] :
    ¬CardinalityContinuum (X × ContinuumCube) := (continuum_lt_cardinal_prod X).ne'

/-- Any nonempty product with the continuum cube is not smaller than continuum. -/
theorem not_cardinalityLessThanContinuum_prod (X : Type) [Nonempty X] :
    ¬CardinalityLessThanContinuum (X × ContinuumCube) :=
  not_lt.mpr (continuum_lt_cardinal_prod X).le

/-- Any nonempty product with the continuum cube is not sequentially compact. -/
theorem not_seqCompactSpace_prod (X : Type*) [TopologicalSpace X] [Nonempty X] :
    ¬SeqCompactSpace (X × ContinuumCube) := by
  intro h
  apply ContinuumCube.not_seqCompactSpace
  rw [← isSeqCompact_univ_iff]
  have hc := (isSeqCompact_univ : IsSeqCompact (univ : Set (X × ContinuumCube))).image
    continuous_snd.seqContinuous
  simpa only [image_univ, Prod.snd_surjective.range_eq] using hc

end TopologyByExample.ContinuumCubeProducts
