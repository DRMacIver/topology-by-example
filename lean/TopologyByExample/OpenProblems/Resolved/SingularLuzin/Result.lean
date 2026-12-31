/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SingularLuzin.Model
public import TopologyByExample.OpenProblems.SelectionAndReals
import TopologyByExample.Theorems.PolishSpacesOperators
import Mathlib.Topology.Baire.Lemmas

/-!
# A continuum-sized Luzin set with small meagre covering number

Choose one of the new reals at each level of the iteration. A nowhere dense set can
meet the family only in a proper initial segment. Countably many such intersections
still have size less than the continuum by König's theorem. Dense Gδ copies of Baire
space transfer this fact from Cantor space to the real line.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.SingularLuzin

open TransitiveModel

open Set Cardinal CantorTree CardinalCharacteristics OpenProblems

private abbrev C := ℕ → Bool

local instance : PolishSpace (ℕ → Bool) := {}

/-- The chosen binary sequences are distinct and each nowhere dense set of sequences
meets fewer than continuum many of them. -/
private theorem sequence (h : LevelsIn (univ : Set ZFSet.{0})) :
    ℵ₁ < (𝔠 : Cardinal.{0}) ∧ ∃ L : Set C, #L = 𝔠 ∧
      ∀ B : Set C, IsNowhereDense B → #(L ∩ B : Set C) < 𝔠 := by
  obtain ⟨κ, _, hk, h1, hp, R, _, S, _, hr, hs⟩ := h
  let I := κ.rank.ToType
  let e := UniverseCode.ord hk.1.toZFSet_rank_eq.symm
  have he : #I = κ.card := e.card_eq.symm
  rw [hasInjectionIn_univ_iff, powersetIn_univ, card_powerset_omega] at hp
  choose f ho hl ha using fun i : I ↦ (cantor.ex_iff).mp (hr _ (e.mem i))
  have hne (i j : I) (hij : i < j) : f i ≠ f j := by
    intro h
    apply ho j
    rw [← h]
    exact hl i _ (e.mem j) (UniverseCode.ord_mem_ord.mpr hij)
  have hf : Function.Injective f := fun i j hij ↦ le_antisymm
    (le_of_not_gt fun h ↦ hne j i h hij.symm) (le_of_not_gt fun h ↦ hne i j h hij)
  have hC : #C = 𝔠 := by rw [C, mk_arrow, mk_nat, mk_bool, lift_id, lift_id, two_power_aleph0]
  have heq : κ.card = 𝔠 := le_antisymm
    (he.ge.trans ((mk_le_of_injective hf).trans_eq hC)) hp
  have small (α) (hα : α ∈ κ) : ZFSet.card α < 𝔠 :=
    (lt_of_not_ge fun h ↦ hk.2 α hα (hasInjectionIn_univ_iff.mpr h)).trans_eq heq
  refine ⟨card_aleph1In_univ.symm.trans_lt (small _ h1), range f,
    (mk_range_eq f hf).trans (he.trans heq), fun B hb ↦ ?_⟩
  have ht := isNowhereDenseTree_tree hb
  obtain ⟨β, hβ, htail⟩ := hs _ (mem_univ _) ht
  obtain ⟨i, rfl⟩ := (e.mem_iff β).mp hβ
  have hi : #(Iio i) < 𝔠 := by
    have ho : e.subsetCode (Iio i) = e.enc i := by
      ext x
      rw [e.mem_subsetCode, UniverseCode.mem_ord]
      rfl
    rw [← e.card_subsetCode, ho]
    exact small _ (e.mem i)
  have hj : #(Iic i) < 𝔠 := by
    rw [← Iio_union_right]
    exact (mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_le_continuum hi
      (mk_le_aleph0.trans_lt aleph0_lt_continuum))
  refine (mk_le_mk_of_subset (t := f '' Iic i) ?_).trans_lt (mk_image_le.trans_lt hj)
  rintro _ ⟨⟨j, rfl⟩, hB⟩
  refine ⟨j, mem_Iic.mpr (le_of_not_gt fun hij ↦ ?_), rfl⟩
  exact ha j _ (mem_univ _) ht (htail _ (e.mem j) (UniverseCode.ord_mem_ord.mpr hij))
    (subset_body_tree B hB)

/-- Countable unions preserve the strict bound even when the continuum is singular. -/
private theorem small_inter {L : Set C}
    (hl : ∀ B : Set C, IsNowhereDense B → #(L ∩ B : Set C) < 𝔠)
    {A : Set C} (ha : IsMeagre A) : #(L ∩ A : Set C) < 𝔠 := by
  obtain ⟨G, hg, hc, hsub⟩ := isMeagre_iff_countable_union_isNowhereDense.mp ha
  let B (i : G) := L ∩ i.val
  have hcof : #G < (𝔠 : Cardinal.{0}).ord.cof := by
    rw [← two_power_aleph0]
    exact (mk_le_aleph0_iff.mpr (countable_coe_iff.mpr hc)).trans_lt
      (lt_cof_ord_power le_rfl one_lt_two)
  have hB : #(⋃ i, B i) < 𝔠 :=
    (mk_iUnion_le _).trans_lt (mul_lt_of_lt aleph0_le_continuum
      (hcof.trans_le (Ordinal.cof_ord_le _)) (iSup_lt_of_lt_cof_ord hcof
        (fun i : G ↦ hl _ (hg _ i.property))))
  refine (mk_le_mk_of_subset ?_).trans_lt hB
  intro x hx
  obtain ⟨b, hb, hxb⟩ := hsub hx.2
  exact mem_iUnion.mpr ⟨⟨b, hb⟩, hx.1, hxb⟩

/-- The Luzin property and cardinality pass to the real line via Baire space. -/
private theorem transfer {L : Set C} (hc : #L = 𝔠)
    (hl : ∀ B : Set C, IsMeagre B → #(L ∩ B : Set C) < 𝔠) :
    ∃ X : Set ℝ, #X = 𝔠 ∧ ∀ B : Set ℝ, IsMeagre B → #(X ∩ B : Set ℝ) < 𝔠 := by
  obtain ⟨f, hf, hd, hG⟩ := exists_isEmbedding_baire_dense_gdelta noIsolated
  obtain ⟨g, hg, he, -⟩ := exists_isEmbedding_baire_dense_gdelta not_hasIsolatedPoint_real
  let X := f ⁻¹' L
  have hX : #X = 𝔠 := by
    rw [← mk_image_eq hf.injective (s := X)]
    apply le_antisymm
    · exact (mk_le_mk_of_subset (image_preimage_subset _ L)).trans_eq hc
    by_contra! hlt
    have hs : L ⊆ f '' X ∪ (L ∩ (range f)ᶜ) := by
      intro y hy
      by_cases h : y ∈ range f
      · obtain ⟨x, rfl⟩ := h
        exact .inl ⟨x, hy, rfl⟩
      exact .inr ⟨hy, h⟩
    exact hc.not_lt ((mk_le_mk_of_subset hs).trans_lt ((mk_union_le _ _).trans_lt
      (add_lt_of_lt aleph0_le_continuum hlt (hl _ (isMeagre_compl_of_dense_isGδ hd hG)))))
  refine ⟨g '' X, (mk_image_eq hg.injective).trans hX, fun B hb ↦ ?_⟩
  have hs : g '' X ∩ B ⊆ g '' (X ∩ g ⁻¹' B) := by
    rintro _ ⟨⟨x, hx, rfl⟩, hb⟩
    exact ⟨x, ⟨hx, hb⟩, rfl⟩
  refine (mk_le_mk_of_subset hs).trans_lt (mk_image_le.trans_lt ?_)
  rw [← mk_image_eq hf.injective (s := X ∩ g ⁻¹' B)]
  refine (mk_le_mk_of_subset ?_).trans_lt (hl _
    (hf.isInducing.isMeagre_image (isMeagre_preimage_of_isEmbedding_dense hg he hb)))
  rintro _ ⟨x, hx, rfl⟩
  exact ⟨hx.1, x, hx.2, rfl⟩

/-- TBE-OP-2173, the positive consistency direction. -/
theorem op2173 (h : Hypothesis) : SelectionAndReals.CovMeagreAlephOneWithCLuzinSet := by
  obtain ⟨h1, L, hc, hl⟩ := sequence h.2
  have hcov : covMeagre = ℵ₁ := meagreCoveringNumberOf_real.trans h.1
  exact ⟨hcov, hcov.trans_lt h1, transfer hc fun _ ↦ small_inter hl⟩

end TopologyByExample.Forcing.SingularLuzin
