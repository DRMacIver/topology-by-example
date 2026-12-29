/-
Copyright (c) 2026 Evgenii Pavlov and David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

import Mathlib.Basic.Countable.Basic
import Mathlib.Data.Finset.Lattice.Fold
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring
import Mathlib.Data.Finsupp.Encodable
import Mathlib.Data.Finsupp.Fintype
import TopologyByExample.OpenProblems.Resolved.Helpers.Cayley.Binary
public import TopologyByExample.OpenProblems.Resolved.Helpers.Cayley.Data
import TopologyByExample.OpenProblems.Resolved.Helpers.Cayley.Permutations

/-!
# The symmetric group times a Boolean group

The graph is designed to distinguish edges along the Boolean factor from
transposition edges. The finite-set translation argument lifts from the
Boolean group because the reserved points project to its identity.

These proofs were written by Antigravity (Google's Gemini 4 Neon) under the direction of
Evgenii Pavlov. This file was factored out by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.Cayley

open TopologyByExample.OpenProblems.Solutions.AgyHomeoContactGroups

private abbrev S3Z2G : Type := S3 × Z2G

private theorem z2_not_gen_add_12 {a b : ℕ} (ha : a = 1 ∨ a = 2) (hb : b = 1 ∨ b = 2) :
    ¬z2IsGenA (z2e a + z2e b) := by
  intro hg
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl
  · rw [z2_add_self] at hg
    rcases hg with ⟨n, hn⟩ | ⟨i, j, hij, hij'⟩
    · exact z2e_ne_zero n hn.symm
    · exact z2_pair_ne_zero (treeAdj_ne hij) hij'.symm
  · rcases hg with ⟨n, hn⟩ | ⟨i, j, hij, hij'⟩
    · exact z2_pair_ne_single (by decide : (1 : ℕ) ≠ 2) hn
    · rcases z2_pair_eq_pair (by decide : (1 : ℕ) ≠ 2) (treeAdj_ne hij) hij' with
        ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · exact not_treeAdj_1_2 hij
      · exact not_treeAdj_1_2 (treeAdj_symm hij)
  · rcases hg with ⟨n, hn⟩ | ⟨i, j, hij, hij'⟩
    · exact z2_pair_ne_single (by decide : (2 : ℕ) ≠ 1) hn
    · rcases z2_pair_eq_pair (by decide : (2 : ℕ) ≠ 1) (treeAdj_ne hij) hij' with
        ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · exact not_treeAdj_1_2 (treeAdj_symm hij)
      · exact not_treeAdj_1_2 hij
  · rw [z2_add_self] at hg
    rcases hg with ⟨n, hn⟩ | ⟨i, j, hij, hij'⟩
    · exact z2e_ne_zero n hn.symm
    · exact z2_pair_ne_zero (treeAdj_ne hij) hij'.symm

private def s3z2IsGen (p : S3Z2G) : Prop :=
  (p.1 = 1 ∧ z2IsGenA (Multiplicative.toAdd p.2)) ∨
  (IsTransp p.1 ∧ (Multiplicative.toAdd p.2 = 0 ∨
    Multiplicative.toAdd p.2 = z2e 1 ∨ Multiplicative.toAdd p.2 = z2e 2))

private theorem s3z2IsGen_inv {p : S3Z2G} (hp : s3z2IsGen p) : s3z2IsGen p⁻¹ := by
  have hneg2 : Multiplicative.toAdd p.2⁻¹ = Multiplicative.toAdd p.2 := by
    rw [toAdd_inv]; exact z2_neg_eq_self _
  rcases hp with ⟨h1, h2⟩ | ⟨ht, h2⟩
  · left; exact ⟨by simp [h1], by simpa [hneg2] using h2⟩
  · right
    have hinv : p.1⁻¹ = p.1 := inv_eq_of_mul_eq_one_right ht.2
    exact ⟨by simpa [hinv] using ht, by simpa [hneg2] using h2⟩

private theorem s3z2IsGen_conj (p q : S3Z2G) : s3z2IsGen (q⁻¹ * p * q) ↔ s3z2IsGen p := by
  have h2 : Multiplicative.toAdd (q⁻¹ * p * q).2 = Multiplicative.toAdd p.2 := by
    simp only [Prod.snd_mul, Prod.snd_inv, inv_mul_cancel_comm]
  have h1 : (q⁻¹ * p * q).1 = q.1⁻¹ * p.1 * q.1 := rfl
  simp only [s3z2IsGen, h1, h2, isTransp_conj]
  constructor <;> rintro (⟨he, hv⟩ | ⟨ht, hv⟩)
  · left; exact ⟨by
      have := congrArg (fun x ↦ q.1 * x * q.1⁻¹) he
      simpa only [mul_assoc, mul_inv_cancel_left, mul_inv_cancel, mul_one] using this, hv⟩
  · right; exact ⟨ht, hv⟩
  · left; exact ⟨by simp only [he, mul_one, inv_mul_cancel], hv⟩
  · right; exact ⟨ht, hv⟩

private theorem s3z2IsGen_support_le_two {p : S3Z2G} (hp : s3z2IsGen p) :
    (Multiplicative.toAdd p.2).support.card ≤ 2 := by
  rcases hp with ⟨_, h2⟩ | ⟨_, h2 | h2 | h2⟩
  · exact z2IsGenA_support_le_two h2
  · rw [h2]; simp only [Finsupp.support_zero, Finset.card_empty, zero_le]
  · rw [h2]; exact (card_support_single_le 1 1).trans (by omega)
  · rw [h2]; exact (card_support_single_le 2 1).trans (by omega)

private theorem s3z2_cn_single_card (n : ℕ) :
    20 + 10 * n ≤
      ({q : S3Z2G | s3z2IsGen q ∧ s3z2IsGen (q⁻¹ * (1, Multiplicative.ofAdd (z2e n)))}).ncard ∧
    ({q : S3Z2G | s3z2IsGen q ∧ s3z2IsGen (q⁻¹ * (1, Multiplicative.ofAdd (z2e n)))}).ncard ≤
      26 + 10 * n := by
  let A : Finset S3Z2G :=
    ((treeNbrs n).image z2e ∪ (treeNbrs n).image (fun m ↦ z2e n + z2e m)).image
      (fun v ↦ ((1 : S3), Multiplicative.ofAdd v))
  let B : Finset S3Z2G :=
    s3TranspSet.biUnion fun σ ↦ {(σ, (1 : Z2G)), (σ, Multiplicative.ofAdd (z2e 1)),
      (σ, Multiplicative.ofAdd (z2e 2))}
  have hA_sub : (A : Set S3Z2G) ⊆
      {q : S3Z2G | s3z2IsGen q ∧ s3z2IsGen (q⁻¹ * (1, Multiplicative.ofAdd (z2e n)))} := by
    intro q hq
    obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp hq
    have hv' : z2IsGenA v ∧ z2IsGenA (v + z2e n) := by
      have hmem : v ∈ ({u : Z2A | z2IsGenA u ∧ z2IsGenA (u + z2e n)} : Set Z2A) := by
        rw [z2_cn_single n]; exact hv
      exact hmem
    have hneg2 : -(v : Z2A) = v := z2_neg_eq_self v
    exact ⟨Or.inl ⟨rfl, by simpa using hv'.1⟩, Or.inl ⟨by simp, by
      simp only [Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv, toAdd_ofAdd, hneg2]
      exact hv'.2⟩⟩
  have h_sub_AB : {q : S3Z2G | s3z2IsGen q ∧
      s3z2IsGen (q⁻¹ * (1, Multiplicative.ofAdd (z2e n)))} ⊆
      ((A ∪ B : Finset S3Z2G) : Set S3Z2G) := by
    intro q ⟨hq1, hq2⟩
    simp only [Finset.coe_union, Set.mem_union, Finset.mem_coe]
    rcases hq1 with ⟨hq1_1, hq1_2⟩ | ⟨ht, hq1_2⟩
    · left
      have hneg2 : -(Multiplicative.toAdd q.2) = Multiplicative.toAdd q.2 := z2_neg_eq_self _
      have hq2' : z2IsGenA (Multiplicative.toAdd q.2 + z2e n) := by
        rcases hq2 with ⟨_, h⟩ | ⟨ht, _⟩
        · simpa only [Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv, hneg2, toAdd_ofAdd] using h
        · simp only [IsTransp, Prod.fst_mul, Prod.fst_inv, hq1_1, inv_one, mul_one, ne_eq,
            not_true_eq_false, and_true] at ht
      have hmem : Multiplicative.toAdd q.2 ∈
          ((treeNbrs n).image z2e ∪ (treeNbrs n).image (fun m ↦ z2e n + z2e m) : Finset Z2A) := by
        rw [← Finset.mem_coe, ← z2_cn_single n]
        exact ⟨hq1_2, hq2'⟩
      exact Finset.mem_image.mpr
        ⟨Multiplicative.toAdd q.2, hmem, Prod.ext hq1_1.symm (ofAdd_toAdd q.2)⟩
    · right
      refine Finset.mem_biUnion.mpr ⟨q.1, Finset.mem_filter.mpr ⟨Finset.mem_univ _, ht⟩, ?_⟩
      rcases hq1_2 with h0 | h1 | h2
      · have hqeq : q = (q.1, (1 : Z2G)) :=
          Prod.ext rfl (Multiplicative.toAdd.injective (by simpa using h0))
        rw [hqeq]; exact Finset.mem_insert_self _ _
      · have hqeq : q = (q.1, Multiplicative.ofAdd (z2e 1)) :=
          Prod.ext rfl (Multiplicative.toAdd.injective (by simpa only [toAdd_ofAdd] using h1))
        rw [hqeq]; exact Finset.mem_insert_of_mem (Finset.mem_insert_self _ _)
      · have hqeq : q = (q.1, Multiplicative.ofAdd (z2e 2)) :=
          Prod.ext rfl (Multiplicative.toAdd.injective (by simpa only [toAdd_ofAdd] using h2))
        rw [hqeq]
        exact Finset.mem_insert_of_mem (Finset.mem_insert_of_mem (Finset.mem_singleton_self _))
  have hA_card : A.card = 10 * n + 20 := by
    have hinj : Injective (fun v : Z2A ↦ ((1 : S3), Multiplicative.ofAdd v)) :=
      fun _ _ h ↦ Multiplicative.ofAdd.injective (congrArg Prod.snd h)
    rw [Finset.card_image_of_injective _ hinj, z2_cn_single_card n]
  have hB_card : B.card ≤ 9 := by
    calc
      B.card ≤ ∑ _σ ∈ s3TranspSet, 3 := Finset.card_biUnion_le.trans (Finset.sum_le_sum fun _ _ ↦ by
        refine (Finset.card_insert_le _ _).trans ?_
        have := Finset.card_insert_le (α := S3Z2G)
        exact Nat.add_le_add_right ((Finset.card_insert_le _ _).trans (by simp)) 1)
      _ = 9 := by
        simp only [Finset.sum_const, s3TranspSet, isTransp_card, Nat.nsmul_eq_mul, Nat.reduceMul]
  have hB_tight : ({q : S3Z2G | s3z2IsGen q ∧
      s3z2IsGen (q⁻¹ * (1, Multiplicative.ofAdd (z2e n)))} ∩ (B : Set S3Z2G)).ncard ≤ 6 := by
    let B' : Finset S3Z2G :=
      if n = 1 then s3TranspSet.biUnion fun σ ↦ {(σ, (1 : Z2G)), (σ, Multiplicative.ofAdd (z2e 1))}
      else if n = 2 then
        s3TranspSet.biUnion fun σ ↦ {(σ, (1 : Z2G)), (σ, Multiplicative.ofAdd (z2e 2))}
      else ∅
    have hsub : {q : S3Z2G | s3z2IsGen q ∧
        s3z2IsGen (q⁻¹ * (1, Multiplicative.ofAdd (z2e n)))} ∩ (B : Set S3Z2G) ⊆ B' := by
      intro q ⟨⟨hq1, hq2⟩, hqB⟩
      obtain ⟨σ, hσ, hqσ⟩ := Finset.mem_biUnion.mp hqB
      have ht : IsTransp σ := (Finset.mem_filter.mp hσ).2
      have hneg2 : -(Multiplicative.toAdd q.2) = Multiplicative.toAdd q.2 := by
        exact z2_neg_eq_self _
      have hq1_eq : q.1 = σ := by
        simp only [Finset.mem_insert, Finset.mem_singleton] at hqσ
        rcases hqσ with rfl | rfl | rfl <;> rfl
      have hq2_cases : Multiplicative.toAdd q.2 + z2e n = 0 ∨
          Multiplicative.toAdd q.2 + z2e n = z2e 1 ∨
          Multiplicative.toAdd q.2 + z2e n = z2e 2 := by
        rcases hq2 with ⟨h1, _⟩ | ⟨_, h2⟩
        · exfalso; have hinv : σ⁻¹ = σ := inv_eq_of_mul_eq_one_right ht.2
          exact ht.1 (by simpa only [Prod.fst_mul, Prod.fst_inv, hq1_eq, hinv, mul_one] using h1)
        · simpa only [Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv, hneg2, toAdd_ofAdd] using h2
      simp only [Finset.mem_insert, Finset.mem_singleton] at hqσ
      rcases hqσ with rfl | rfl | rfl
      · rcases hq2_cases with h | h | h
        · exact (z2e_ne_zero n (by simpa only [toAdd_one, zero_add] using h)).elim
        · have hn1 : n = 1 := z2e_inj (by simpa only [toAdd_one, zero_add] using h)
          subst hn1; simp only [B', ↓reduceIte, Finset.mem_coe]
          exact Finset.mem_biUnion.mpr ⟨σ, hσ, Finset.mem_insert_self _ _⟩
        · have hn2 : n = 2 := z2e_inj (by simpa only [toAdd_one, zero_add] using h)
          subst hn2; simp only [B', OfNat.ofNat_ne_one, ↓reduceIte, Finset.mem_coe]
          exact Finset.mem_biUnion.mpr ⟨σ, hσ, Finset.mem_insert_self _ _⟩
      · rcases hq2_cases with h | h | h
        · have hn1 : n = 1 := by
            by_contra hne; exact z2_pair_ne_zero (Ne.symm hne) (by simpa only [toAdd_ofAdd] using h)
          subst hn1; simp only [B', ↓reduceIte, Finset.mem_coe]
          exact Finset.mem_biUnion.mpr
            ⟨σ, hσ, Finset.mem_insert_of_mem (Finset.mem_singleton_self _)⟩
        · have h0 : z2e n = 0 := by simpa using add_left_cancel (a := z2e 1) (by simpa using h)
          exact (z2e_ne_zero n h0).elim
        · exfalso
          by_cases hn1 : n = 1
          · subst hn1; simp only [toAdd_ofAdd, z2_add_self] at h; exact z2e_ne_zero 2 h.symm
          · exact z2_pair_ne_single (Ne.symm hn1) (by simpa only [toAdd_ofAdd] using h)
      · rcases hq2_cases with h | h | h
        · have hn2 : n = 2 := by
            by_contra hne; exact z2_pair_ne_zero (Ne.symm hne) (by simpa only [toAdd_ofAdd] using h)
          subst hn2; simp only [B', OfNat.ofNat_ne_one, ↓reduceIte, Finset.mem_coe]
          exact Finset.mem_biUnion.mpr
            ⟨σ, hσ, Finset.mem_insert_of_mem (Finset.mem_singleton_self _)⟩
        · exfalso
          by_cases hn2 : n = 2
          · subst hn2; simp only [toAdd_ofAdd, z2_add_self] at h; exact z2e_ne_zero 1 h.symm
          · exact z2_pair_ne_single (Ne.symm hn2) (by simpa only [toAdd_ofAdd] using h)
        · have h0 : z2e n = 0 := by simpa using add_left_cancel (a := z2e 2) (by simpa using h)
          exact (z2e_ne_zero n h0).elim
    have hB'_card : B'.card ≤ 6 := by
      unfold B'; split_ifs
      · calc
          _ ≤ ∑ _σ ∈ s3TranspSet, 2 := Finset.card_biUnion_le.trans (Finset.sum_le_sum fun _ _ ↦
            (Finset.card_insert_le _ _).trans (by simp))
          _ = 6 := by simp only [Finset.sum_const, s3TranspSet, isTransp_card, Nat.nsmul_eq_mul,
              Nat.reduceMul]
      · calc
          _ ≤ ∑ _σ ∈ s3TranspSet, 2 := Finset.card_biUnion_le.trans (Finset.sum_le_sum fun _ _ ↦
            (Finset.card_insert_le _ _).trans (by simp))
          _ = 6 := by simp only [Finset.sum_const, s3TranspSet, isTransp_card, Nat.nsmul_eq_mul,
              Nat.reduceMul]
      · simp only [Finset.card_empty, zero_le]
    calc
      _ ≤ (B' : Set S3Z2G).ncard := Set.ncard_le_ncard hsub (Finset.finite_toSet _)
      _ = B'.card := Set.ncard_coe_finset B'
      _ ≤ 6 := hB'_card
  constructor
  · calc
      20 + 10 * n = A.card := by omega
      _ = (A : Set S3Z2G).ncard := (Set.ncard_coe_finset A).symm
      _ ≤ _ := Set.ncard_le_ncard hA_sub ((Finset.finite_toSet (A ∪ B)).subset h_sub_AB)
  · have hsplit : {q : S3Z2G | s3z2IsGen q ∧
        s3z2IsGen (q⁻¹ * (1, Multiplicative.ofAdd (z2e n)))} ⊆
        (A : Set S3Z2G) ∪ ({q : S3Z2G | s3z2IsGen q ∧
          s3z2IsGen (q⁻¹ * (1, Multiplicative.ofAdd (z2e n)))} ∩ (B : Set S3Z2G)) := by
      intro q hq
      rcases Finset.mem_union.mp (Finset.mem_coe.mp (h_sub_AB hq)) with hqA | hqB
      · exact Or.inl hqA
      · exact Or.inr ⟨hq, hqB⟩
    have hfin1 : (A : Set S3Z2G).Finite := Finset.finite_toSet A
    have hfin2 : ({q : S3Z2G | s3z2IsGen q ∧
        s3z2IsGen (q⁻¹ * (1, Multiplicative.ofAdd (z2e n)))} ∩ (B : Set S3Z2G)).Finite :=
      (Finset.finite_toSet B).subset Set.inter_subset_right
    calc
      _ ≤ ((A : Set S3Z2G) ∪ ({q : S3Z2G | s3z2IsGen q ∧
            s3z2IsGen (q⁻¹ * (1, Multiplicative.ofAdd (z2e n)))} ∩ (B : Set S3Z2G))).ncard :=
        Set.ncard_le_ncard hsplit (hfin1.union hfin2)
      _ ≤ (A : Set S3Z2G).ncard + ({q : S3Z2G | s3z2IsGen q ∧
            s3z2IsGen (q⁻¹ * (1, Multiplicative.ofAdd (z2e n)))} ∩ (B : Set S3Z2G)).ncard :=
        Set.ncard_union_le _ _
      _ = A.card + _ := by rw [Set.ncard_coe_finset]
      _ ≤ (10 * n + 20) + 6 := by omega
      _ = 26 + 10 * n := by omega

private theorem s3z2_cn_transp {σ : S3} (hσ : IsTransp σ) :
    {q : S3Z2G | s3z2IsGen q ∧ s3z2IsGen (q⁻¹ * (σ, 1))} =
      ({(1, Multiplicative.ofAdd (z2e 1)), (1, Multiplicative.ofAdd (z2e 2)),
        (σ, Multiplicative.ofAdd (z2e 1)), (σ, Multiplicative.ofAdd (z2e 2))} : Finset S3Z2G) := by
  have hσinv : σ⁻¹ = σ := inv_eq_of_mul_eq_one_right hσ.2
  ext q
  simp only [Set.mem_ofPred_eq, Finset.mem_coe, Finset.mem_insert, Finset.mem_singleton]
  constructor
  · rintro ⟨hq1, hq2⟩
    have hneg2 : -(Multiplicative.toAdd q.2) = Multiplicative.toAdd q.2 := by
      exact z2_neg_eq_self _
    rcases hq1 with ⟨hq1_1, hq1_2⟩ | ⟨ht, hq1_2⟩
    · rcases hq2 with ⟨h1, _⟩ | ⟨_, h2⟩
      · exact (hσ.1 (by simpa [hq1_1] using h1)).elim
      · simp only [Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv, toAdd_one, add_zero,
          hneg2] at h2
        rcases h2 with h0 | h1 | h2
        · rcases hq1_2 with ⟨n, hn⟩ | ⟨i, j, hij, hij'⟩
          · exact (z2e_ne_zero n (h0.symm.trans hn).symm).elim
          · exact (z2_pair_ne_zero (treeAdj_ne hij)
              (h0.symm.trans hij').symm).elim
        · exact Or.inl (Prod.ext hq1_1 (Multiplicative.toAdd.injective (by simpa using h1)))
        · exact Or.inr (Or.inl
            (Prod.ext hq1_1 (Multiplicative.toAdd.injective (by simpa using h2))))
    · have hqinv : q.1⁻¹ = q.1 := inv_eq_of_mul_eq_one_right ht.2
      rcases hq2 with ⟨h1, h2⟩ | ⟨ht2, _⟩
      · have hqeq : q.1 = σ := by
          simp only [Prod.fst_mul, Prod.fst_inv, hqinv] at h1
          calc
            q.1 = q.1 * (σ * σ) := by rw [hσ.2, mul_one]
            _ = (q.1 * σ) * σ := (mul_assoc _ _ _).symm
            _ = σ := by rw [h1, one_mul]
        simp only [Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv, toAdd_one, add_zero,
          hneg2] at h2
        rcases hq1_2 with h0 | h1 | h2'
        · rw [h0] at h2
          rcases h2 with ⟨n, hn⟩ | ⟨i, j, hij, hij'⟩
          · exact (z2e_ne_zero n hn.symm).elim
          · exact (z2_pair_ne_zero (treeAdj_ne hij) hij'.symm).elim
        · exact Or.inr (Or.inr (Or.inl
            (Prod.ext hqeq (Multiplicative.toAdd.injective (by simpa using h1)))))
        · exact Or.inr (Or.inr (Or.inr
            (Prod.ext hqeq (Multiplicative.toAdd.injective (by simpa using h2')))))
      · exfalso
        simp only [Prod.fst_mul, Prod.fst_inv, hqinv] at ht2
        exact isTransp_mul_not_transp ht hσ ht2
  · rintro (rfl | rfl | rfl | rfl)
    · exact ⟨Or.inl ⟨rfl, Or.inl ⟨1, rfl⟩⟩, Or.inr ⟨by simpa using hσ, Or.inr (Or.inl (by
        simp [toAdd_inv, z2_neg_eq_self]))⟩⟩
    · exact ⟨Or.inl ⟨rfl, Or.inl ⟨2, rfl⟩⟩, Or.inr ⟨by simpa using hσ, Or.inr (Or.inr (by
        simp [toAdd_inv, z2_neg_eq_self]))⟩⟩
    · exact ⟨Or.inr ⟨hσ, Or.inr (Or.inl (by simp))⟩, Or.inl ⟨by simp [hσinv, hσ.2], Or.inl ⟨1, by
        simp [toAdd_inv, z2_neg_eq_self]⟩⟩⟩
    · exact ⟨Or.inr ⟨hσ, Or.inr (Or.inr (by simp))⟩, Or.inl ⟨by simp [hσinv, hσ.2], Or.inl ⟨2, by
        simp [toAdd_inv, z2_neg_eq_self]⟩⟩⟩

private theorem s3z2_cn_other_le_two {p : S3Z2G} (hp : s3z2IsGen p)
    (hnotSingle : ∀ n : ℕ, p ≠ (1, Multiplicative.ofAdd (z2e n)))
    (hnotTransp : ∀ σ : S3, IsTransp σ → p ≠ (σ, 1)) :
    ({q : S3Z2G | s3z2IsGen q ∧ s3z2IsGen (q⁻¹ * p)}).ncard ≤ 2 := by
  have hneg2 : ∀ v : Z2A, -v = v := fun v ↦ by
    exact z2_neg_eq_self _
  rcases hp with ⟨hp1, hp2⟩ | ⟨ht, hp2⟩
  · rcases hp2 with ⟨n, hn⟩ | ⟨i, j, hij, hij'⟩
    · exact (hnotSingle n (Prod.ext hp1 (Multiplicative.toAdd.injective (by simpa using hn)))).elim
    · have hsub : {q : S3Z2G | s3z2IsGen q ∧ s3z2IsGen (q⁻¹ * p)} ⊆
          ({(1, Multiplicative.ofAdd (z2e i)),
            (1, Multiplicative.ofAdd (z2e j))} : Finset S3Z2G) := by
        intro q ⟨hq1, hq2⟩
        simp only [Finset.mem_coe, Finset.mem_insert, Finset.mem_singleton]
        rcases hq1 with ⟨hq1_1, hq1_2⟩ | ⟨htq, hq1_2⟩
        · have hq2' : z2IsGenA (Multiplicative.toAdd q.2 + (z2e i + z2e j)) := by
            rcases hq2 with ⟨_, h⟩ | ⟨ht2, _⟩
            · simpa only [Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv, hneg2, hij'] using h
            · simp only [IsTransp, Prod.fst_mul, Prod.fst_inv, hq1_1, inv_one, hp1, mul_one, ne_eq,
                not_true_eq_false, and_true] at ht2
          have hmem : Multiplicative.toAdd q.2 ∈ ({z2e i, z2e j} : Finset Z2A) := by
            rw [← Finset.mem_coe, ← z2_cn_pair hij]
            exact ⟨hq1_2, hq2'⟩
          rcases Finset.mem_insert.mp hmem with h | h
          · exact Or.inl (Prod.ext hq1_1 (Multiplicative.toAdd.injective (by simpa using h)))
          · exact Or.inr (Prod.ext hq1_1 (Multiplicative.toAdd.injective
              (by simpa only [toAdd_ofAdd] using Finset.mem_singleton.mp h)))
        · exfalso
          have hqinv : q.1⁻¹ = q.1 := inv_eq_of_mul_eq_one_right htq.2
          rcases hq2 with ⟨h1, _⟩ | ⟨_, h2⟩
          · exact htq.1 (by simpa only [Prod.fst_mul, Prod.fst_inv, hqinv, hp1, mul_one] using h1)
          · simp only [Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv, hneg2, hij'] at h2
            have hij_ne : i ≠ j := treeAdj_ne hij
            rcases hq1_2 with h0 | h1 | h2'
            · rw [h0, zero_add] at h2
              rcases h2 with hz | hz | hz
              · exact z2_pair_ne_zero hij_ne hz
              · exact z2_pair_ne_single hij_ne hz
              · exact z2_pair_ne_single hij_ne hz
            · rw [h1] at h2
              rcases h2 with hz | hz | hz
              · have hsum : z2e i + z2e j = z2e 1 := by
                  calc
                    z2e i + z2e j = z2e 1 + (z2e 1 + (z2e i + z2e j)) := by
                      rw [← add_assoc, z2_add_self, zero_add]
                    _ = z2e 1 + 0 := by rw [hz]
                    _ = z2e 1 := add_zero _
                exact z2_pair_ne_single hij_ne hsum
              · exact z2_pair_ne_zero hij_ne
                  (by simpa using add_left_cancel (a := z2e 1) (by simpa using hz))
              · have hsum : z2e i + z2e j = z2e 1 + z2e 2 := by
                  calc
                    z2e i + z2e j = z2e 1 + (z2e 1 + (z2e i + z2e j)) := by
                      rw [← add_assoc, z2_add_self, zero_add]
                    _ = z2e 1 + z2e 2 := by rw [hz]
                rcases z2_pair_eq_pair hij_ne (by decide) hsum with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
                · exact not_treeAdj_1_2 hij
                · exact not_treeAdj_1_2 (treeAdj_symm hij)
            · rw [h2'] at h2
              rcases h2 with hz | hz | hz
              · have hsum : z2e i + z2e j = z2e 2 := by
                  calc
                    z2e i + z2e j = z2e 2 + (z2e 2 + (z2e i + z2e j)) := by
                      rw [← add_assoc, z2_add_self, zero_add]
                    _ = z2e 2 + 0 := by rw [hz]
                    _ = z2e 2 := add_zero _
                exact z2_pair_ne_single hij_ne hsum
              · have hsum : z2e i + z2e j = z2e 1 + z2e 2 := by
                  calc
                    z2e i + z2e j = z2e 2 + (z2e 2 + (z2e i + z2e j)) := by
                      rw [← add_assoc, z2_add_self, zero_add]
                    _ = z2e 2 + z2e 1 := by rw [hz]
                    _ = z2e 1 + z2e 2 := add_comm _ _
                rcases z2_pair_eq_pair hij_ne (by decide) hsum with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
                · exact not_treeAdj_1_2 hij
                · exact not_treeAdj_1_2 (treeAdj_symm hij)
              · exact z2_pair_ne_zero hij_ne
                  (by simpa using add_left_cancel (a := z2e 2) (by simpa using hz))
      calc
        _ ≤ ({(1, Multiplicative.ofAdd (z2e i)),
              (1, Multiplicative.ofAdd (z2e j))} : Finset S3Z2G).card := by
          rw [← Set.ncard_coe_finset]
          exact Set.ncard_le_ncard hsub (Finset.finite_toSet _)
        _ ≤ 2 := (Finset.card_insert_le _ _).trans (by simp)
  · have hke : ∀ k : ℕ, (k = 1 ∨ k = 2) → Multiplicative.toAdd p.2 = z2e k →
        ({q : S3Z2G | s3z2IsGen q ∧ s3z2IsGen (q⁻¹ * p)}).ncard ≤ 2 := by
      intro k hk12 hk'
      have hsub : {q : S3Z2G | s3z2IsGen q ∧ s3z2IsGen (q⁻¹ * p)} ⊆
          ({(1, p.2), (p.1, 1)} : Finset S3Z2G) := by
        intro q ⟨hq1, hq2⟩
        simp only [Finset.mem_coe, Finset.mem_insert, Finset.mem_singleton]
        rcases hq1 with ⟨hq1_1, hq1_2⟩ | ⟨htq, hq1_2⟩
        · rcases hq2 with ⟨h1, _⟩ | ⟨_, h2⟩
          · exact (ht.1 (by simpa [hq1_1] using h1)).elim
          · simp only [Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv, hneg2] at h2
            rcases h2 with h0 | h1 | h2'
            · have heq : Multiplicative.toAdd q.2 = Multiplicative.toAdd p.2 := by
                calc
                  Multiplicative.toAdd q.2 = Multiplicative.toAdd q.2 + Multiplicative.toAdd p.2 +
                      Multiplicative.toAdd p.2 := by rw [add_assoc, z2_add_self, add_zero]
                  _ = 0 + Multiplicative.toAdd p.2 := by rw [h0]
                  _ = Multiplicative.toAdd p.2 := zero_add _
              exact Or.inl (Prod.ext hq1_1 (Multiplicative.toAdd.injective heq))
            · exfalso
              have hsum : Multiplicative.toAdd q.2 = z2e 1 + z2e k := by
                calc
                  Multiplicative.toAdd q.2 = Multiplicative.toAdd q.2 + Multiplicative.toAdd p.2 +
                      Multiplicative.toAdd p.2 := by rw [add_assoc, z2_add_self, add_zero]
                  _ = z2e 1 + z2e k := by rw [h1, hk']
              exact z2_not_gen_add_12 (Or.inl rfl) hk12 (hsum ▸ hq1_2)
            · exfalso
              have hsum : Multiplicative.toAdd q.2 = z2e 2 + z2e k := by
                calc
                  Multiplicative.toAdd q.2 = Multiplicative.toAdd q.2 + Multiplicative.toAdd p.2 +
                      Multiplicative.toAdd p.2 := by rw [add_assoc, z2_add_self, add_zero]
                  _ = z2e 2 + z2e k := by rw [h2', hk']
              exact z2_not_gen_add_12 (Or.inr rfl) hk12 (hsum ▸ hq1_2)
        · have hqinv : q.1⁻¹ = q.1 := inv_eq_of_mul_eq_one_right htq.2
          rcases hq2 with ⟨h1, h2⟩ | ⟨ht2, _⟩
          · have hqeq : q.1 = p.1 := by
              simp only [Prod.fst_mul, Prod.fst_inv, hqinv] at h1
              calc
                q.1 = q.1 * (p.1 * p.1) := by rw [ht.2, mul_one]
                _ = (q.1 * p.1) * p.1 := (mul_assoc _ _ _).symm
                _ = p.1 := by rw [h1, one_mul]
            simp only [Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv, hneg2] at h2
            rcases hq1_2 with h0 | h1 | h2'
            · exact Or.inr (Prod.ext hqeq (Multiplicative.toAdd.injective (by simpa using h0)))
            · rw [h1, hk'] at h2; exact (z2_not_gen_add_12 (Or.inl rfl) hk12 h2).elim
            · rw [h2', hk'] at h2; exact (z2_not_gen_add_12 (Or.inr rfl) hk12 h2).elim
          · exfalso
            simp only [Prod.fst_mul, Prod.fst_inv, hqinv] at ht2
            exact isTransp_mul_not_transp htq ht ht2
      calc
        _ ≤ ({(1, p.2), (p.1, 1)} : Finset S3Z2G).card := by
          rw [← Set.ncard_coe_finset]
          exact Set.ncard_le_ncard hsub (Finset.finite_toSet _)
        _ ≤ 2 := (Finset.card_insert_le _ _).trans (by simp)
    rcases hp2 with h0 | h1 | h2
    · exact (hnotTransp p.1 ht
        (Prod.ext rfl (Multiplicative.toAdd.injective (by simpa using h0)))).elim
    · exact hke 1 (Or.inl rfl) h1
    · exact hke 2 (Or.inr rfl) h2

private theorem s3z2_aut_classify (f : S3Z2G ≃ S3Z2G)
    (hE : ∀ x y : S3Z2G, s3z2IsGen ((f x)⁻¹ * f y) ↔ s3z2IsGen (x⁻¹ * y))
    (h1 : f 1 = 1) :
    ∃ α : S3 ≃ S3, α 1 = 1 ∧ ∀ (σ : S3) (v : Z2G), f (σ, v) = (α σ, v) := by
  have hfix_e_at : ∀ (g : S3Z2G ≃ S3Z2G),
      (∀ x y : S3Z2G, s3z2IsGen ((g x)⁻¹ * g y) ↔ s3z2IsGen (x⁻¹ * y)) →
      g 1 = 1 → ∀ n : ℕ,
        g (1, Multiplicative.ofAdd (z2e n)) = (1, Multiplicative.ofAdd (z2e n)) := by
    intro g hgE hg1 n
    have hgen : s3z2IsGen (g (1, Multiplicative.ofAdd (z2e n))) := by
      have := (hgE 1 (1, Multiplicative.ofAdd (z2e n))).mpr (by
        simp only [inv_one, one_mul]; exact Or.inl ⟨rfl, Or.inl ⟨n, rfl⟩⟩)
      simpa only [hg1, inv_one, one_mul] using this
    have hbij : Set.BijOn g
        {q : S3Z2G | s3z2IsGen q ∧ s3z2IsGen (q⁻¹ * (1, Multiplicative.ofAdd (z2e n)))}
        {r : S3Z2G | s3z2IsGen r ∧ s3z2IsGen (r⁻¹ * g (1, Multiplicative.ofAdd (z2e n)))} := by
      refine ⟨fun q ⟨hq1, hq2⟩ ↦ ⟨by
        have := (hgE 1 q).mpr (by simpa using hq1); simpa [hg1] using this,
        (hgE q _).mpr hq2⟩, g.injective.injOn, fun r ⟨hr1, hr2⟩ ↦ ?_⟩
      refine ⟨g.symm r, ⟨?_, ?_⟩, g.apply_symm_apply r⟩
      · have := (hgE 1 (g.symm r)).mp (by simpa [hg1] using hr1); simpa using this
      · exact (hgE (g.symm r) _).mp (by simpa only [Equiv.apply_symm_apply] using hr2)
    have hcard_eq := Set.BijOn.ncard_eq hbij
    have ⟨hlo, hhi⟩ := s3z2_cn_single_card n
    by_cases hS : ∃ m : ℕ, g (1, Multiplicative.ofAdd (z2e n)) = (1, Multiplicative.ofAdd (z2e m))
    · obtain ⟨m, hm⟩ := hS
      rw [hm] at hcard_eq ⊢
      have ⟨hlo', hhi'⟩ := s3z2_cn_single_card m
      have : n = m := by omega
      rw [this]
    · push Not at hS
      by_cases hT : ∃ σ : S3, IsTransp σ ∧ g (1, Multiplicative.ofAdd (z2e n)) = (σ, 1)
      · obtain ⟨σ, hσ, hm⟩ := hT
        rw [hm, s3z2_cn_transp hσ, Set.ncard_coe_finset] at hcard_eq
        have hle4 : ({(1, Multiplicative.ofAdd (z2e 1)), (1, Multiplicative.ofAdd (z2e 2)),
            (σ, Multiplicative.ofAdd (z2e 1)), (σ, Multiplicative.ofAdd (z2e 2))} :
              Finset S3Z2G).card ≤ 4 := by
          refine (Finset.card_insert_le _ _).trans ?_
          refine Nat.add_le_add_right ((Finset.card_insert_le _ _).trans ?_) 1
          exact Nat.add_le_add_right ((Finset.card_insert_le _ _).trans (by simp)) 1
        omega
      · push Not at hT
        have hle2 := s3z2_cn_other_le_two hgen hS hT
        omega
  have htransp_at : ∀ (g : S3Z2G ≃ S3Z2G),
      (∀ x y : S3Z2G, s3z2IsGen ((g x)⁻¹ * g y) ↔ s3z2IsGen (x⁻¹ * y)) →
      g 1 = 1 → ∀ σ : S3, IsTransp σ → ∃ τ : S3, IsTransp τ ∧ g (σ, 1) = (τ, 1) := by
    intro g hgE hg1 σ hσ
    have hgen : s3z2IsGen (g (σ, 1)) := by
      have := (hgE 1 (σ, 1)).mpr (by
        simp only [inv_one, one_mul]; exact Or.inr ⟨hσ, Or.inl rfl⟩)
      simpa only [hg1, inv_one, one_mul] using this
    have hbij : Set.BijOn g
        {q : S3Z2G | s3z2IsGen q ∧ s3z2IsGen (q⁻¹ * (σ, 1))}
        {r : S3Z2G | s3z2IsGen r ∧ s3z2IsGen (r⁻¹ * g (σ, 1))} := by
      refine ⟨fun q ⟨hq1, hq2⟩ ↦ ⟨by
        have := (hgE 1 q).mpr (by simpa using hq1); simpa [hg1] using this,
        (hgE q _).mpr hq2⟩, g.injective.injOn, fun r ⟨hr1, hr2⟩ ↦ ?_⟩
      refine ⟨g.symm r, ⟨?_, ?_⟩, g.apply_symm_apply r⟩
      · have := (hgE 1 (g.symm r)).mp (by simpa [hg1] using hr1); simpa using this
      · exact (hgE (g.symm r) _).mp (by simpa only [Equiv.apply_symm_apply] using hr2)
    have hcard_eq := Set.BijOn.ncard_eq hbij
    have h4 : ({(1, Multiplicative.ofAdd (z2e 1)), (1, Multiplicative.ofAdd (z2e 2)),
        (σ, Multiplicative.ofAdd (z2e 1)), (σ, Multiplicative.ofAdd (z2e 2))} :
          Finset S3Z2G).card = 4 := by
      have h12 : Multiplicative.ofAdd (z2e 1) ≠ Multiplicative.ofAdd (z2e 2) := fun h ↦
        absurd (z2e_inj (Multiplicative.ofAdd.injective h)) (by decide)
      rw [Finset.card_insert_of_notMem, Finset.card_insert_of_notMem, Finset.card_pair]
      · simp only [ne_eq, Prod.mk.injEq, h12, and_false, not_false_eq_true]
      · simp only [Finset.mem_insert, Prod.mk.injEq, hσ.1.symm, EmbeddingLike.apply_eq_iff_eq,
          false_and, Finset.mem_singleton, and_true, or_self, not_false_eq_true]
      · simp only [Finset.mem_insert, Prod.mk.injEq, h12, and_false, hσ.1.symm, and_true,
          Finset.mem_singleton, and_self, or_self, not_false_eq_true]
    rw [s3z2_cn_transp hσ, Set.ncard_coe_finset, h4] at hcard_eq
    by_cases hT : ∃ τ : S3, IsTransp τ ∧ g (σ, 1) = (τ, 1)
    · exact hT
    · push Not at hT
      by_cases hS : ∃ m : ℕ, g (σ, 1) = (1, Multiplicative.ofAdd (z2e m))
      · obtain ⟨m, hm⟩ := hS
        rw [hm] at hcard_eq
        have ⟨hlo, _⟩ := s3z2_cn_single_card m
        omega
      · push Not at hS
        have hle2 := s3z2_cn_other_le_two hgen hS hT
        omega
  have hshift_e : ∀ (x : S3Z2G) (n : ℕ),
      f (x * (1, Multiplicative.ofAdd (z2e n))) = f x * (1, Multiplicative.ofAdd (z2e n)) := by
    intro x n
    let gx : S3Z2G ≃ S3Z2G :=
      (Equiv.mulLeft x).trans (f.trans (Equiv.mulLeft (f x)⁻¹))
    have hgx1 : gx 1 = 1 := by simp only [Equiv.trans_apply, Equiv.coe_mulLeft, mul_one,
        inv_mul_cancel, gx]
    have hgxE : ∀ u v : S3Z2G, s3z2IsGen ((gx u)⁻¹ * gx v) ↔ s3z2IsGen (u⁻¹ * v) := by
      intro u v
      have h1' : (gx u)⁻¹ * gx v = (f (x * u))⁻¹ * f (x * v) := by
        simp only [Equiv.trans_apply, Equiv.coe_mulLeft, mul_inv_rev, inv_inv, mul_assoc,
            mul_inv_cancel_left, gx]
      have h2' : (x * u)⁻¹ * (x * v) = u⁻¹ * v := by simp only [mul_inv_rev, mul_assoc,
          inv_mul_cancel_left]
      rw [h1', hE, h2']
    have hfix := hfix_e_at gx hgxE hgx1 n
    change (f x)⁻¹ * f (x * (1, Multiplicative.ofAdd (z2e n))) = (1, Multiplicative.ofAdd (z2e n))
      at hfix
    exact eq_mul_of_inv_mul_eq hfix
  have hshift_z2 : ∀ (σ : S3) (v : Z2G), f (σ, v) = f (σ, 1) * (1, v) := by
    intro σ v
    have hA : ∀ u : Z2A,
        f (σ, Multiplicative.ofAdd u) = f (σ, 1) * (1, Multiplicative.ofAdd u) := by
      intro u
      induction u using Finsupp.induction with
      | zero => simp only [ofAdd_zero, left_eq_mul, Prod.mk_eq_one, and_self]
      | single_add n c w _ hc ih =>
        have hc1 : c = 1 := by fin_cases c; exacts [(hc rfl).elim, rfl]
        subst hc1
        have hmul : (σ, Multiplicative.ofAdd (Finsupp.single n 1 + w)) =
            (σ, Multiplicative.ofAdd w) * (1, Multiplicative.ofAdd (z2e n)) := by
          ext
          · simp only [Prod.mk_mul_mk, mul_one]
          · simp only [add_comm, ofAdd_add, toAdd_mul, toAdd_ofAdd, Finsupp.coe_add, Pi.add_apply,
              z2e, Prod.mk_mul_mk, mul_one]
        rw [hmul, hshift_e, ih, mul_assoc]
        ext
        · simp only [Prod.mk_mul_mk, mul_one, Prod.fst_mul, ofAdd_add]
        · simp only [z2e, Prod.mk_mul_mk, mul_one, Prod.snd_mul, toAdd_mul, toAdd_ofAdd, add_comm,
            Finsupp.coe_add, Pi.add_apply, ofAdd_add]
    simpa only [ofAdd_toAdd] using hA (Multiplicative.toAdd v)
  have hs3_pres : ∀ σ : S3, (f (σ, 1)).2 = 1 := by
    have hstep_t : ∀ (σ τ : S3), IsTransp τ → (f (σ, 1)).2 = 1 → (f (σ * τ, 1)).2 = 1 := by
      intro σ τ hτ hσ2
      let gx : S3Z2G ≃ S3Z2G :=
        (Equiv.mulLeft (σ, 1)).trans (f.trans (Equiv.mulLeft (f (σ, 1))⁻¹))
      have hgx1 : gx 1 = 1 := by simp only [Equiv.trans_apply, Equiv.coe_mulLeft, mul_one,
          inv_mul_cancel, gx]
      have hgxE : ∀ u v : S3Z2G, s3z2IsGen ((gx u)⁻¹ * gx v) ↔ s3z2IsGen (u⁻¹ * v) := by
        intro u v
        have h1' : (gx u)⁻¹ * gx v = (f ((σ, 1) * u))⁻¹ * f ((σ, 1) * v) := by
          simp only [Equiv.trans_apply, Equiv.coe_mulLeft, mul_inv_rev, inv_inv, mul_assoc,
              mul_inv_cancel_left, gx]
        have h2' : ((σ, 1) * u)⁻¹ * ((σ, 1) * v) = u⁻¹ * v := by
          rw [mul_inv_rev, mul_assoc, ← mul_assoc _ (σ, (1 : Z2G)), inv_mul_cancel, one_mul]
        rw [h1', hE, h2']
      obtain ⟨ρ, _, hρ⟩ := htransp_at gx hgxE hgx1 τ hτ
      have heq : f (σ * τ, 1) = f (σ, 1) * (ρ, 1) := by
        have h' : (f (σ, 1))⁻¹ * f (σ * τ, 1) = (ρ, 1) := by simpa [gx] using hρ
        exact eq_mul_of_inv_mul_eq h'
      rw [heq]; simp only [Prod.snd_mul, hσ2, mul_one]
    have hbase : (f (1, 1)).2 = 1 := by change (f 1).2 = 1; rw [h1]; rfl
    intro σ
    obtain ⟨l, hl, rfl⟩ := s3_gen_by_transp σ
    induction l using List.reverseRecOn with
    | nil => exact hbase
    | append_singleton l τ ih =>
      rw [List.prod_append, List.prod_singleton]
      exact hstep_t l.prod τ (hl τ (by simp)) (ih fun a ha ↦ hl a (by simp [ha]))
  let αFun : S3 → S3 := fun σ ↦ (f (σ, 1)).1
  have hα_inj : Injective αFun := fun σ₁ σ₂ h ↦ by
    have heq : f (σ₁, 1) = f (σ₂, 1) := Prod.ext h ((hs3_pres σ₁).trans (hs3_pres σ₂).symm)
    exact congrArg Prod.fst (f.injective heq)
  let α : S3 ≃ S3 := Equiv.ofBijective αFun (Finite.injective_iff_bijective.mp hα_inj)
  refine ⟨α, ?_, fun σ v ↦ ?_⟩
  · change (f (1, 1)).1 = 1; change (f 1).1 = 1; rw [h1]; rfl
  · rw [hshift_z2 σ v]
    refine Prod.ext ?_ ?_
    · change (f (σ, 1)).1 * 1 = (f (σ, 1)).1; simp only [mul_one]
    · change (f (σ, 1)).2 * v = v; rw [hs3_pres σ, one_mul]

private theorem s3z2_proj (p : S3Z2G) :
    s3z2IsGen p → p.2 = 1 ∨ z2IsGenA (Multiplicative.toAdd p.2) := by
  rintro (⟨_, hg⟩ | ⟨_, h | h | h⟩)
  · exact Or.inr hg
  · exact Or.inl (Multiplicative.toAdd.injective h)
  · exact Or.inr (Or.inl ⟨1, h⟩)
  · exact Or.inr (Or.inl ⟨2, h⟩)

private theorem s3z2_central :
    HasCentralTranslates s3z2IsGen {p : S3Z2G | p.1 ≠ 1 ∧ p.2 = 1} :=
  z2_central.prod s3z2_proj (fun _ hp ↦ hp.2)

private def s3z2GraphData : RegularGraphData where
  G := S3Z2G
  instGroup := inferInstance
  instDecEq := inferInstance
  instCount := inferInstanceAs (Countable (S3 × Z2A))
  instInf := inferInstance
  IsGen := s3z2IsGen
  one_not_gen := by
    rintro (⟨_, h2⟩ | ⟨ht, _⟩)
    · exact z2_zero_not_gen h2
    · exact ht.1 rfl
  gen_inv := fun _ h ↦ s3z2IsGen_inv h
  gen_conj := s3z2IsGen_conj
  connected := fun P hP x y ↦ by
    have hz2 : ∀ (σ : S3) (v : Z2G), P (σ, v) ↔ P (σ, 1) := by
      intro σ v
      refine z2_connected (fun w ↦ P (σ, w)) ?_ v 1
      exact fun a b h ↦ hP _ _ (Or.inl ⟨inv_mul_cancel σ, h⟩)
    have hs3 : ∀ σ : S3, P (σ, 1) ↔ P (1, 1) := by
      intro σ
      obtain ⟨l, hl, rfl⟩ := s3_gen_by_transp σ
      induction l using List.reverseRecOn with
      | nil => rfl
      | append_singleton l τ ih =>
        rw [List.prod_append, List.prod_singleton]
        have he : s3z2IsGen ((l.prod, (1 : Z2G))⁻¹ * (l.prod * τ, 1)) := by
          right; exact ⟨by simpa using hl τ (by simp), Or.inl (by simp)⟩
        exact (hP _ _ he).symm.trans (ih fun a ha ↦ hl a (by simp [ha]))
    exact ((hz2 x.1 x.2).trans (hs3 x.1)).trans ((hz2 y.1 y.2).trans (hs3 y.1)).symm
  Reserved := {p : S3Z2G | p.1 ≠ 1 ∧ p.2 = 1}
  one_not_reserved := fun h ↦ h.1 rfl
  avoid_pair := s3z2_central.avoid_pair
  avoid_pt := s3z2_central.avoid_pt
  KillIdx := {α : S3 ≃ S3 // α 1 = 1 ∧ α ≠ Equiv.refl S3}
  instCountKill := inferInstance
  Kills := fun α f ↦ ∀ (σ : S3) (v : Z2G), f (σ, v) = (α.val σ, v)
  catch_all := fun f hE h1 hne ↦ by
    obtain ⟨α, hα1, hα⟩ := s3z2_aut_classify f hE h1
    have hαne : α ≠ Equiv.refl S3 := by
      intro heq; subst heq; apply hne
      exact Equiv.ext fun ⟨σ, v⟩ ↦ hα σ v
    exact ⟨⟨α, hα1, hαne⟩, hα⟩
  kill_step := fun α D T ↦ by
    have hne : ∃ σ₀ : S3, α.val σ₀ ≠ σ₀ := by
      by_contra! hall
      exact α.property.2 (Equiv.ext hall)
    obtain ⟨σ₀, hσ₀⟩ := hne
    let E := insert 1 (D.image Prod.snd)
    let U := insert 1 (T.image Prod.snd)
    obtain ⟨w, hw, -, he⟩ := z2_central.avoid_pt E U
    have hd (d) (h : d ∈ D) : d.2 ∈ E :=
      Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ h)
    have ht (t) (h : t ∈ T) : t.2 ∈ U :=
      Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ h)
    refine ⟨(σ₀, w), {(α.val σ₀, w)}, fun t h h' ↦ hw _ (ht _ h) (hd _ h'), ?_, ?_, ?_, ?_,
      fun f hf ↦ Finset.mem_singleton.mpr (hf σ₀ w)⟩
    · intro t h hr
      apply hw _ (ht t h)
      change (t * (σ₀, w)).2 ∈ E
      rw [hr.2]
      exact Finset.mem_insert_self ..
    · intro t h d h' hg
      rcases s3z2_proj _ hg with heq | hgen
      · exact hw _ (ht t h) ((inv_mul_eq_one.mp heq : d.2 = t.2 * w) ▸ hd d h')
      · exact he _ (ht t h) _ (hd d h') hgen
    · intro v hv hm
      obtain rfl := Finset.mem_singleton.mp hv
      exact hw 1 (Finset.mem_insert_self ..) (by rw [one_mul]; exact hd _ hm)
    · intro v hv t _ hvt
      obtain rfl := Finset.mem_singleton.mp hv
      have h1 : α.val σ₀ = t.1 * σ₀ := congrArg Prod.fst hvt
      have h2 : w = t.2 * w := congrArg Prod.snd hvt
      exact ⟨fun ht1 ↦ hσ₀ (by rw [h1, ht1, one_mul]), mul_right_cancel
        (h2.symm.trans (one_mul w).symm)⟩

/-- A nonabelian torsion example for both contact topologies. -/
public theorem exists_perm_binary_graph :
    ∃ H : RegularGraphData, HasEscapingProducts H.IsGen H.Reserved ∧
      (¬∀ a b : H.G, a * b = b * a) ∧ ∀ g : H.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1 := by
  refine ⟨s3z2GraphData, s3z2_central.escapingProducts, not_comm_prod Z2G, ?_⟩
  change ∀ g : S3Z2G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1
  rintro ⟨σ, v⟩
  refine ⟨6, by decide, Prod.ext (s3_order_div_6 σ) ?_⟩
  apply Multiplicative.toAdd.injective
  change 6 • Multiplicative.toAdd v = 0
  rw [show (6 : ℕ) = 2 * 3 by rfl, mul_nsmul, two_nsmul, z2_add_self, smul_zero]

end TopologyByExample.OpenProblems.Solutions.Cayley
