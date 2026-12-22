/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.CichonDiagram
public import TopologyByExample.Forcing.Bridge.CantorTreeCoding
import all TopologyByExample.Axioms.Independence.CardinalCharacteristics
import TopologyByExample.Theorems.PolishSpacesOperators
import Mathlib.Topology.Baire.Lemmas

/-!
# Category and Luzin sets in the full universe

A cover by an infinite number of meagre sets can be replaced by a cover by the
same number of nowhere dense trees. This identifies both category invariants
defined using trees on Cantor space with the invariants on Baire space. Restriction
to a dense Gδ copy of Baire space and transport in the other direction identify
the two Luzin set assertions as well.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

noncomputable section

open Set Cardinal

namespace TopologyByExample.Forcing

open CantorTree CardinalCharacteristics SetTheory TransitiveModel

private abbrev C := ℕ → Bool
private abbrev Z := ZFSet.{0}

local instance : PolishSpace C := {}

private theorem small_trees_iff {A : Set C} {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) :
    (∃ F : Z, F.card ≤ κ ∧ (∀ T ∈ F, IsNowhereDenseTree T) ∧
      ∀ x ∈ A, ∃ T ∈ F, InTreeBody (cantor.enc x) T) ↔
    ∃ G : Set (Set C), #G ≤ κ ∧ (∀ B ∈ G, IsMeagre B) ∧ A ⊆ ⋃₀ G := by
  constructor
  · rintro ⟨F, hf, ht, hcov⟩
    refine ⟨body '' (F : Set Z), (card_image_zfSet_le body F).trans hf, ?_, ?_⟩
    · rintro _ ⟨T, hT, rfl⟩
      exact (isNowhereDense_body (ht T hT)).isMeagre
    intro x hx
    obtain ⟨T, hT, hb⟩ := hcov x hx
    exact ⟨_, ⟨T, hT, rfl⟩, hb⟩
  rintro ⟨G, hg, hm, hcov⟩
  choose D hd hc hsub using fun B : G ↦ isMeagre_iff_countable_union_isNowhereDense.mp
    (hm _ B.property)
  let F := ⋃ B, D B
  have hF : #F ≤ κ := calc
    #F ≤ #G * ⨆ B, #(D B) := mk_iUnion_le D
    _ ≤ κ * ℵ₀ := mul_le_mul' hg (ciSup_le' fun B ↦
      mk_le_aleph0_iff.mpr (countable_coe_iff.mpr (hc B)))
    _ = κ := mul_aleph0_eq hκ
  let code := fun U : F ↦ tree U.val
  have hcode : (ZFSet.range code).card ≤ #F := by
    simpa only [lift_id] using ZFSet.lift_card_range_le (f := code)
  refine ⟨_, hcode.trans hF, ?_, ?_⟩
  · intro T hT
    obtain ⟨U, rfl⟩ := ZFSet.mem_range.mp hT
    obtain ⟨B, hu⟩ := mem_iUnion.mp U.property
    exact isNowhereDenseTree_tree (hd B _ hu)
  intro x hx
  obtain ⟨B, hB, hb⟩ := hcov hx
  obtain ⟨U, hU, hu⟩ := hsub ⟨B, hB⟩ hb
  exact ⟨_, ZFSet.mem_range.mpr ⟨⟨U, mem_iUnion.mpr ⟨⟨B, hB⟩, hU⟩⟩, rfl⟩,
    subset_body_tree U hu⟩

private theorem isMeagre_iff_trees {A : Set C} :
    IsMeagre A ↔ ∃ F : Z, IsCountableIn univ F ∧ (∀ T ∈ F, IsNowhereDenseTree T) ∧
      ∀ x ∈ A, ∃ T ∈ F, InTreeBody (cantor.enc x) T := by
  simp_rw [isCountableIn_univ_iff]
  rw [small_trees_iff le_rfl]
  constructor
  · exact fun h ↦ ⟨{A}, mk_le_aleph0, by simpa, by simp⟩
  rintro ⟨G, hg, hm, hcov⟩
  have hc := countable_coe_iff.mp (mk_le_aleph0_iff.mp hg)
  rw [sUnion_eq_biUnion] at hcov
  exact (isMeagre_biUnion hc hm).mono hcov

private theorem noIsolated : ¬HasIsolatedPoint C :=
  PolishSpaces.piNat_not_hasIsolatedPoint

/-- The internal covering assertion has its usual meaning on Baire space. -/
public theorem meagreCoveringEqAleph1In_univ_iff :
    MeagreCoveringEqAleph1In (univ : Set ZFSet.{0}) ↔ meagreCoveringNumber = ℵ₁ := by
  have h₁ : ℵ₀ < ℵ₁ := aleph0_lt_aleph_one
  have e : meagreCoveringNumberOf C = meagreCoveringNumber :=
    meagreCoveringNumberOf_eq_baire _ noIsolated
  have h : MeagreCoveringEqAleph1In (univ : Set Z) ↔
      ∃ G : Set (Set C), #G ≤ ℵ₁ ∧ (∀ B ∈ G, IsMeagre B) ∧ (Set.univ : Set C) ⊆ ⋃₀ G := by
    rw [← small_trees_iff h₁.le]
    unfold MeagreCoveringEqAleph1In
    simp only [mem_univ, true_and, hasInjectionIn_univ_iff, card_aleph1In_univ,
      cantor.all_iff, forall_const]
  rw [h]
  constructor
  · rintro ⟨G, hg, hm, hcov⟩
    refine le_antisymm ?_ aleph_one_le_meagreCoveringNumber
    rw [← e]
    have hle : meagreCoveringNumberOf C ≤ #G :=
      csInf_le' ⟨G, hm, univ_subset_iff.mp hcov, rfl⟩
    exact hle.trans hg
  intro he
  have hne :
      {κ | ∃ G : Set (Set C), (∀ B ∈ G, IsMeagre B) ∧ ⋃₀ G = Set.univ ∧ #G = κ}.Nonempty := by
    refine ⟨_, Set.range (fun x : C ↦ ({x} : Set C)), ?_, by ext; simp, rfl⟩
    rintro _ ⟨x, rfl⟩
    exact isMeagre_of_mk_lt_meagreUniformityNumber_polish noIsolated
      (mk_le_aleph0.trans_lt (h₁.trans_le aleph_one_le_meagreUniformityNumber))
  obtain ⟨G, hm, hcov, hg⟩ := csInf_mem hne
  exact ⟨G, (hg.trans (e.trans he)).le, hm, hcov.ge⟩

private theorem escape_iff (A : Set C) :
    (∀ F ∈ (univ : Set Z), IsCountableIn univ F → (∀ T ∈ F, IsNowhereDenseTree T) →
      ∃ x ∈ cantor.subsetCode A, ∀ T ∈ F, ¬InTreeBody x T) ↔ ¬IsMeagre A := by
  rw [isMeagre_iff_trees]
  simp only [mem_univ, forall_const, cantor.ex_subset_iff]
  push Not
  rfl

/-- The internal uniformity assertion has its usual meaning on Baire space. -/
public theorem meagreUniformityEqAleph1In_univ_iff :
    MeagreUniformityEqAleph1In (univ : Set ZFSet.{0}) ↔ meagreUniformityNumber = ℵ₁ := by
  have e : meagreUniformityNumberOf C = meagreUniformityNumber :=
    meagreUniformityNumberOf_eq_baire _ noIsolated
  constructor
  · rintro ⟨X, _, hx, hs, h⟩
    obtain ⟨A, rfl⟩ := (cantor.pow.mem_iff _).mp (mem_powersetIn_univ.mpr hs)
    refine le_antisymm ?_ aleph_one_le_meagreUniformityNumber
    rw [← e]
    have hle : meagreUniformityNumberOf C ≤ #A := csInf_le' ⟨A, (escape_iff A).mp h, rfl⟩
    exact hle.trans (cantor.small_iff.mp hx)
  intro he
  have hne : {κ | ∃ A : Set C, ¬IsMeagre A ∧ #A = κ}.Nonempty :=
    ⟨_, univ, not_isMeagre_of_isOpen isOpen_univ univ_nonempty, rfl⟩
  obtain ⟨A, hn, ha⟩ := csInf_mem hne
  exact ⟨_, mem_univ _, cantor.small_iff.mpr (ha.trans (e.trans he)).le,
    mem_powersetIn_univ.mp (cantor.pow.mem A), (escape_iff A).mpr hn⟩

private theorem countable_iff {A : Set C} :
    IsCountableIn Set.univ (cantor.subsetCode A) ↔ A.Countable := by
  rw [isCountableIn_univ_iff, cantor.card_subsetCode, mk_le_aleph0_iff, countable_coe_iff]

private theorem countable_trace_iff {A : Set C} {T : Z} :
    IsCountableIn Set.univ (ZFSet.sep (fun x ↦ InTreeBody x T) (cantor.subsetCode A)) ↔
      (A ∩ body T).Countable := by
  rw [← countable_iff]
  apply Iff.of_eq
  apply congrArg (IsCountableIn Set.univ)
  ext x
  rw [ZFSet.mem_sep, cantor.mem_subsetCode, cantor.mem_subsetCode]
  constructor
  · rintro ⟨⟨y, hy, rfl⟩, hb⟩
    exact ⟨y, ⟨hy, hb⟩, rfl⟩
  rintro ⟨y, ⟨hy, hb⟩, rfl⟩
  exact ⟨⟨y, hy, rfl⟩, hb⟩

private theorem luzin_cantor_iff :
    ExistsLuzinSetIn (Set.univ : Set Z) ↔ ∃ L : Set C, IsLuzinSet L := by
  constructor
  · rintro ⟨X, _, hn, hs, h⟩
    obtain ⟨L, rfl⟩ := (cantor.pow.mem_iff _).mp (mem_powersetIn_univ.mpr hs)
    refine ⟨L, fun hc ↦ hn (countable_iff.mpr hc), fun A ha ↦ ?_⟩
    obtain ⟨G, hg, hc, hsub⟩ := isMeagre_iff_countable_union_isNowhereDense.mp ha
    have hcount : (⋃ B ∈ G, L ∩ B).Countable := hc.biUnion fun B hb ↦
      (countable_trace_iff.mp (h _ (mem_univ _) (isNowhereDenseTree_tree (hg B hb)))).mono
        (inter_subset_inter_right _ (subset_body_tree B))
    refine hcount.mono fun x hx ↦ ?_
    obtain ⟨B, hb, hxB⟩ := hsub hx.2
    exact mem_iUnion₂.mpr ⟨B, hb, hx.1, hxB⟩
  rintro ⟨L, hn, h⟩
  exact ⟨_, mem_univ _, fun hc ↦ hn (countable_iff.mp hc),
    mem_powersetIn_univ.mp (cantor.pow.mem L),
    fun _ _ ht ↦ countable_trace_iff.mpr (h _ (isNowhereDense_body ht).isMeagre)⟩

/-- The existence of an uncountable Luzin set is invariant between Baire and Cantor space.
The image of a meagre subset under a topological embedding is meagre, and here the
complement of the image of the whole space is meagre as well. -/
public theorem existsLuzinSetIn_univ_iff :
    ExistsLuzinSetIn (Set.univ : Set ZFSet.{0}) ↔ ExistsLuzinSet := by
  rw [luzin_cantor_iff]
  obtain ⟨e, he, hd, hG⟩ := exists_isEmbedding_baire_dense_gdelta noIsolated
  constructor
  · rintro ⟨L, hn, h⟩
    refine ⟨e ⁻¹' L, fun hc ↦ hn ?_, fun A ha ↦ ?_⟩
    · refine ((hc.image e).union (h _ (isMeagre_compl_of_dense_isGδ hd hG))).mono fun x hx ↦ ?_
      by_cases hx' : x ∈ range e
      · obtain ⟨y, rfl⟩ := hx'
        exact Or.inl ⟨y, hx, rfl⟩
      exact Or.inr ⟨hx, hx'⟩
    refine ((h _ (he.isInducing.isMeagre_image ha)).preimage he.injective).mono ?_
    intro x hx
    exact ⟨hx.1, x, hx.2, rfl⟩
  rintro ⟨L, hn, h⟩
  refine ⟨e '' L, fun hc ↦ hn ((hc.preimage he.injective).mono (subset_preimage_image e L)),
    fun A ha ↦ ?_⟩
  refine ((h _ (isMeagre_preimage_of_isEmbedding_dense he hd ha)).image e).mono ?_
  rintro _ ⟨⟨x, hx, rfl⟩, hxa⟩
  exact ⟨x, ⟨hx, hxa⟩, rfl⟩

end TopologyByExample.Forcing
