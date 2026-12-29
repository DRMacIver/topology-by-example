/-
Copyright (c) 2026 Evgenii Pavlov and David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

import Mathlib.Basic.Countable.Basic
import Mathlib.Data.Finset.Lattice.Fold
import Mathlib.Data.Fintype.EquivFin
public import TopologyByExample.OpenProblems.Resolved.Helpers.Cayley.Data
import TopologyByExample.OpenProblems.Resolved.Helpers.Cayley.Integers
import TopologyByExample.OpenProblems.Resolved.Helpers.Cayley.Permutations
import TopologyByExample.OpenProblems.Resolved.Helpers.IntegerPath

/-!
# The symmetric group times the integers

The graph determines the integer coordinate on each fibre up to translation
and reflection. Transposition edges force a common slope on all fibres.

The graph and the classification of its automorphisms are adapted from Evgenii Pavlov's
`HomeomorphismProfilesPart04`, written by
Antigravity (Google's Gemini 4 Neon) working under their direction.
The arguments for translation, connectedness and integer walks were rewritten
to use the shared lemmas.

This file was factored out and revised by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.Cayley

open TopologyByExample.OpenProblems.Solutions.AgyHomeoContactGroups

private abbrev S3IntG : Type := S3 × IntG

private def s3IntIsGen (p : S3IntG) : Prop :=
  (p.1 = 1 ∧ (Multiplicative.toAdd p.2 = 1 ∨ Multiplicative.toAdd p.2 = -1)) ∨
  (IsTransp p.1 ∧ (Multiplicative.toAdd p.2 = 0 ∨
    Multiplicative.toAdd p.2 = 1 ∨ Multiplicative.toAdd p.2 = -1))

private theorem s3IntIsGen_inv {p : S3IntG} (hp : s3IntIsGen p) : s3IntIsGen p⁻¹ := by
  rcases hp with ⟨h1, h2 | h2⟩ | ⟨ht, h2 | h2 | h2⟩
  · left; exact ⟨by simp [h1], Or.inr (by simp [toAdd_inv, h2])⟩
  · left; exact ⟨by simp [h1], Or.inl (by simp [toAdd_inv, h2])⟩
  · right
    have hinv : p.1⁻¹ = p.1 := inv_eq_of_mul_eq_one_right ht.2
    exact ⟨by simpa [hinv] using ht, Or.inl (by simp [toAdd_inv, h2])⟩
  · right
    have hinv : p.1⁻¹ = p.1 := inv_eq_of_mul_eq_one_right ht.2
    exact ⟨by simpa [hinv] using ht, Or.inr (Or.inr (by simp [toAdd_inv, h2]))⟩
  · right
    have hinv : p.1⁻¹ = p.1 := inv_eq_of_mul_eq_one_right ht.2
    exact ⟨by simpa [hinv] using ht, Or.inr (Or.inl (by simp [toAdd_inv, h2]))⟩

private theorem s3IntIsGen_conj (p q : S3IntG) : s3IntIsGen (q⁻¹ * p * q) ↔ s3IntIsGen p := by
  have h2 : Multiplicative.toAdd (q⁻¹ * p * q).2 = Multiplicative.toAdd p.2 := by simp only [
      Prod.snd_mul, Prod.snd_inv, inv_mul_cancel_comm]
  have h1 : (q⁻¹ * p * q).1 = q.1⁻¹ * p.1 * q.1 := rfl
  simp only [s3IntIsGen, h1, h2, isTransp_conj]
  constructor <;> rintro (⟨he, hv⟩ | ⟨ht, hv⟩)
  · left; exact ⟨by
      have := congrArg (fun x ↦ q.1 * x * q.1⁻¹) he
      simpa only [mul_assoc, mul_inv_cancel_left, mul_inv_cancel, mul_one] using this, hv⟩
  · right; exact ⟨ht, hv⟩
  · left; exact ⟨by simp only [he, mul_one, inv_mul_cancel], hv⟩
  · right; exact ⟨ht, hv⟩

private theorem s3Int_cn_zstep (s : ℤ) (hs : s = 1 ∨ s = -1) :
    {q : S3IntG | s3IntIsGen q ∧ s3IntIsGen (q⁻¹ * (1, Multiplicative.ofAdd s))} =
      (s3TranspSet.biUnion fun σ ↦
        {(σ, (1 : IntG)), (σ, Multiplicative.ofAdd s)} : Finset S3IntG) := by
  ext q
  simp only [s3TranspSet, Set.mem_ofPred_eq, Finset.mem_coe, Finset.mem_biUnion,
    Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert, Finset.mem_singleton]
  constructor
  · rintro ⟨hq1, hq2⟩
    rcases hq1 with ⟨hq1_1, hq1_2⟩ | ⟨ht, hq1_2⟩
    · exfalso
      rcases hq2 with ⟨_, h2⟩ | ⟨ht2, _⟩
      · simp only [Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv, toAdd_ofAdd] at h2
        rcases hs with rfl | rfl <;> rcases hq1_2 with h | h <;> rcases h2 with h' | h' <;> omega
      · exact ht2.1 (by simp only [Prod.fst_mul, Prod.fst_inv, hq1_1, inv_one, mul_one])
    · have hqinv : q.1⁻¹ = q.1 := inv_eq_of_mul_eq_one_right ht.2
      rcases hq2 with ⟨h1, _⟩ | ⟨_, h2⟩
      · exfalso; exact ht.1 (by simpa only [Prod.fst_mul, Prod.fst_inv, hqinv, mul_one] using h1)
      · simp only [Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv, toAdd_ofAdd] at h2
        refine ⟨q.1, ht, ?_⟩
        rcases hs with rfl | rfl <;> rcases hq1_2 with h | h | h <;> rcases h2 with h' | h' | h'
        all_goals try omega
        · left; exact Prod.ext rfl (Multiplicative.toAdd.injective (by simpa using h))
        · right; exact Prod.ext rfl (Multiplicative.toAdd.injective (by simpa using h))
        · left; exact Prod.ext rfl (Multiplicative.toAdd.injective (by simpa using h))
        · right; exact Prod.ext rfl (Multiplicative.toAdd.injective (by simpa using h))
  · rintro ⟨σ, hσ, rfl | rfl⟩
    · have hσinv : σ⁻¹ = σ := inv_eq_of_mul_eq_one_right hσ.2
      refine ⟨Or.inr ⟨hσ, Or.inl rfl⟩, Or.inr ⟨by simpa [hσinv] using hσ, ?_⟩⟩
      rcases hs with rfl | rfl
      · right; left; simp only [Prod.inv_mk, inv_one, Prod.mk_mul_mk, mul_one, one_mul, toAdd_ofAdd]
      · right; right; simp only [Prod.inv_mk, inv_one, Int.reduceNeg, ofAdd_neg, Prod.mk_mul_mk,
          mul_one, one_mul, toAdd_inv, toAdd_ofAdd]
    · have hσinv : σ⁻¹ = σ := inv_eq_of_mul_eq_one_right hσ.2
      refine ⟨Or.inr ⟨hσ, ?_⟩, Or.inr ⟨by simpa [hσinv] using hσ, Or.inl (by simp)⟩⟩
      rcases hs with rfl | rfl
      · right; left; simp only [toAdd_ofAdd]
      · right; right; simp only [Int.reduceNeg, ofAdd_neg, toAdd_inv, toAdd_ofAdd]

private theorem s3Int_cn_zstep_card (s : ℤ) (hs : s = 1 ∨ s = -1) :
    ({q : S3IntG | s3IntIsGen q ∧ s3IntIsGen (q⁻¹ * (1, Multiplicative.ofAdd s))}).ncard = 6 := by
  rw [s3Int_cn_zstep s hs, Set.ncard_coe_finset]
  have hdisj : (s3TranspSet : Set S3).PairwiseDisjoint
      (fun σ ↦ ({(σ, (1 : IntG)), (σ, Multiplicative.ofAdd s)} : Finset S3IntG)) := by
    intro σ₁ _ σ₂ _ hne
    rw [Function.onFun, Finset.disjoint_left]
    intro x hx1 hx2
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx1 hx2
    rcases hx1 with rfl | rfl <;> rcases hx2 with h | h <;> exact hne (congrArg Prod.fst h)
  rw [Finset.card_biUnion hdisj]
  have hpair : ∀ σ ∈ s3TranspSet,
      ({(σ, (1 : IntG)), (σ, Multiplicative.ofAdd s)} : Finset S3IntG).card = 2 := fun σ _ ↦ by
    apply Finset.card_pair
    intro h
    have h0 := congrArg (fun p : S3IntG ↦ Multiplicative.toAdd p.2) h
    simp only [toAdd_one, toAdd_ofAdd] at h0
    rcases hs with rfl | rfl <;> omega
  rw [Finset.sum_congr rfl hpair, Finset.sum_const, smul_eq_mul, s3TranspSet, isTransp_card]

private theorem s3Int_cn_transp {σ : S3} (hσ : IsTransp σ) :
    {q : S3IntG | s3IntIsGen q ∧ s3IntIsGen (q⁻¹ * (σ, 1))} =
      ({(1, Multiplicative.ofAdd 1), (1, Multiplicative.ofAdd (-1)),
        (σ, Multiplicative.ofAdd 1), (σ, Multiplicative.ofAdd (-1))} : Finset S3IntG) := by
  have hσinv : σ⁻¹ = σ := inv_eq_of_mul_eq_one_right hσ.2
  ext q
  simp only [Set.mem_ofPred_eq, Finset.mem_coe, Finset.mem_insert, Finset.mem_singleton]
  constructor
  · rintro ⟨hq1, hq2⟩
    rcases hq1 with ⟨hq1_1, hq1_2⟩ | ⟨ht, hq1_2⟩
    · rcases hq2 with ⟨h1, _⟩ | ⟨_, _⟩
      · exact (hσ.1 (by simpa [hq1_1] using h1)).elim
      · rcases hq1_2 with h | h
        · exact Or.inl (Prod.ext hq1_1 (Multiplicative.toAdd.injective (by simpa using h)))
        · exact Or.inr (Or.inl (Prod.ext hq1_1 (Multiplicative.toAdd.injective (by simpa using h))))
    · have hqinv : q.1⁻¹ = q.1 := inv_eq_of_mul_eq_one_right ht.2
      rcases hq2 with ⟨h1, h2⟩ | ⟨ht2, _⟩
      · have hqeq : q.1 = σ := by
          simp only [Prod.fst_mul, Prod.fst_inv, hqinv] at h1
          calc q.1 = q.1 * (σ * σ) := by rw [hσ.2, mul_one]
            _ = (q.1 * σ) * σ := (mul_assoc _ _ _).symm
            _ = σ := by rw [h1, one_mul]
        simp only [Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv, toAdd_one, add_zero] at h2
        rcases h2 with h | h
        · exact Or.inr (Or.inr (Or.inr (Prod.ext hqeq
            (Multiplicative.toAdd.injective (by simp only [toAdd_ofAdd]; omega)))))
        · exact Or.inr (Or.inr (Or.inl (Prod.ext hqeq
            (Multiplicative.toAdd.injective (by simp only [toAdd_ofAdd]; omega)))))
      · exfalso
        simp only [Prod.fst_mul, Prod.fst_inv, hqinv] at ht2
        exact isTransp_mul_not_transp ht hσ ht2
  · rintro (rfl | rfl | rfl | rfl)
    · exact ⟨Or.inl ⟨rfl, Or.inl rfl⟩, Or.inr ⟨by simpa using hσ, Or.inr (Or.inr (by simp))⟩⟩
    · exact ⟨Or.inl ⟨rfl, Or.inr rfl⟩, Or.inr ⟨by simpa using hσ, Or.inr (Or.inl (by simp))⟩⟩
    · exact ⟨Or.inr ⟨hσ, Or.inr (Or.inl rfl)⟩,
        Or.inl ⟨by simp [hσinv, hσ.2], Or.inr (by simp)⟩⟩
    · exact ⟨Or.inr ⟨hσ, Or.inr (Or.inr rfl)⟩,
        Or.inl ⟨by simp [hσinv, hσ.2], Or.inl (by simp)⟩⟩

private theorem s3Int_cn_transp_card {σ : S3} (hσ : IsTransp σ) :
    ({q : S3IntG | s3IntIsGen q ∧ s3IntIsGen (q⁻¹ * (σ, 1))}).ncard = 4 := by
  rw [s3Int_cn_transp hσ, Set.ncard_coe_finset]
  have h1m : Multiplicative.ofAdd (1 : ℤ) ≠ (Multiplicative.ofAdd (1 : ℤ))⁻¹ := fun h ↦ by
    have h0 := congrArg Multiplicative.toAdd h; simp only [toAdd_ofAdd, toAdd_inv, Int.reduceNeg,
        reduceCtorEq] at h0
  rw [Finset.card_insert_of_notMem, Finset.card_insert_of_notMem, Finset.card_pair]
  · simp only [Int.reduceNeg, ofAdd_neg, ne_eq, Prod.mk.injEq, h1m, and_false, not_false_eq_true]
  · simp only [Int.reduceNeg, ofAdd_neg, Finset.mem_insert, Prod.mk.injEq, hσ.1.symm, false_and,
      Finset.mem_singleton, and_true, or_self, not_false_eq_true]
  · simp only [Int.reduceNeg, ofAdd_neg, Finset.mem_insert, Prod.mk.injEq, h1m, and_false,
      hσ.1.symm, and_true, Finset.mem_singleton, and_self, or_self, not_false_eq_true]

private theorem s3Int_cn_diag_le_two {σ : S3} (hσ : IsTransp σ) {s : ℤ} (hs : s = 1 ∨ s = -1) :
    ({q : S3IntG | s3IntIsGen q ∧ s3IntIsGen (q⁻¹ * (σ, Multiplicative.ofAdd s))}).ncard ≤ 2 := by
  have hsub : {q : S3IntG | s3IntIsGen q ∧ s3IntIsGen (q⁻¹ * (σ, Multiplicative.ofAdd s))} ⊆
      ({(1, Multiplicative.ofAdd s), (σ, (1 : IntG))} : Finset S3IntG) := by
    intro q ⟨hq1, hq2⟩
    simp only [Finset.mem_coe, Finset.mem_insert, Finset.mem_singleton]
    rcases hq1 with ⟨hq1_1, hq1_2⟩ | ⟨ht, hq1_2⟩
    · rcases hq2 with ⟨h1, _⟩ | ⟨_, h2⟩
      · exact (hσ.1 (by simpa [hq1_1] using h1)).elim
      · simp only [Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv, toAdd_ofAdd] at h2
        left
        refine Prod.ext hq1_1 (Multiplicative.toAdd.injective (by
          simp only [toAdd_ofAdd]
          rcases hs with rfl | rfl <;> rcases hq1_2 with h | h <;>
            rcases h2 with h' | h' | h' <;> omega))
    · have hqinv : q.1⁻¹ = q.1 := inv_eq_of_mul_eq_one_right ht.2
      rcases hq2 with ⟨h1, h2⟩ | ⟨ht2, _⟩
      · have hqeq : q.1 = σ := by
          simp only [Prod.fst_mul, Prod.fst_inv, hqinv] at h1
          calc q.1 = q.1 * (σ * σ) := by rw [hσ.2, mul_one]
            _ = (q.1 * σ) * σ := (mul_assoc _ _ _).symm
            _ = σ := by rw [h1, one_mul]
        simp only [Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv, toAdd_ofAdd] at h2
        right
        refine Prod.ext hqeq (Multiplicative.toAdd.injective (by
          simp only [toAdd_one]
          rcases hs with rfl | rfl <;> rcases hq1_2 with h | h | h <;>
            rcases h2 with h' | h' <;> omega))
      · exfalso
        simp only [Prod.fst_mul, Prod.fst_inv, hqinv] at ht2
        exact isTransp_mul_not_transp ht hσ ht2
  calc
    _ ≤ ({(1, Multiplicative.ofAdd s), (σ, (1 : IntG))} : Finset S3IntG).card := by
      rw [← Set.ncard_coe_finset]
      exact Set.ncard_le_ncard hsub (Finset.finite_toSet _)
    _ ≤ 2 := (Finset.card_insert_le _ _).trans (by simp)

private theorem s3Int_aut_preserves_types (g : S3IntG ≃ S3IntG)
    (hgE : ∀ x y : S3IntG, s3IntIsGen ((g x)⁻¹ * g y) ↔ s3IntIsGen (x⁻¹ * y))
    (hg1 : g 1 = 1) :
    (∀ s : ℤ, (s = 1 ∨ s = -1) →
      g (1, Multiplicative.ofAdd s) = (1, Multiplicative.ofAdd 1) ∨
      g (1, Multiplicative.ofAdd s) = (1, Multiplicative.ofAdd (-1))) ∧
    (∀ σ : S3, IsTransp σ → ∃ τ : S3, IsTransp τ ∧ g (σ, 1) = (τ, 1)) := by
  have hbij_gen : ∀ p : S3IntG,
      ({q : S3IntG | s3IntIsGen q ∧ s3IntIsGen (q⁻¹ * p)}).ncard =
      ({r : S3IntG | s3IntIsGen r ∧ s3IntIsGen (r⁻¹ * g p)}).ncard := fun p ↦ by
    apply Set.BijOn.ncard_eq
    refine ⟨fun q ⟨hq1, hq2⟩ ↦ ⟨by
      have := (hgE 1 q).mpr (by simpa using hq1); simpa [hg1] using this,
      (hgE q p).mpr hq2⟩, g.injective.injOn, fun r ⟨hr1, hr2⟩ ↦ ?_⟩
    refine ⟨g.symm r, ⟨?_, ?_⟩, g.apply_symm_apply r⟩
    · have := (hgE 1 (g.symm r)).mp (by simpa [hg1] using hr1); simpa using this
    · exact (hgE (g.symm r) p).mp (by simpa only [Equiv.apply_symm_apply] using hr2)
  constructor
  · intro s hs
    have hgen : s3IntIsGen (g (1, Multiplicative.ofAdd s)) := by
      have := (hgE 1 (1, Multiplicative.ofAdd s)).mpr (by
        simp only [inv_one, one_mul]; exact Or.inl ⟨rfl, hs⟩)
      simpa only [hg1, inv_one, one_mul] using this
    have hcard := hbij_gen (1, Multiplicative.ofAdd s)
    rw [s3Int_cn_zstep_card s hs] at hcard
    rcases hgen with ⟨h1, h2 | h2⟩ | ⟨ht, h2 | h2 | h2⟩
    · left; exact Prod.ext h1 (Multiplicative.toAdd.injective (by simpa using h2))
    · right; exact Prod.ext h1 (Multiplicative.toAdd.injective (by simpa using h2))
    · exfalso
      have heq : g (1, Multiplicative.ofAdd s) = ((g (1, Multiplicative.ofAdd s)).1, 1) :=
        Prod.ext rfl (Multiplicative.toAdd.injective (by simpa using h2))
      rw [heq, s3Int_cn_transp_card ht] at hcard; omega
    · exfalso
      have heq : g (1, Multiplicative.ofAdd s) =
          ((g (1, Multiplicative.ofAdd s)).1, Multiplicative.ofAdd 1) :=
        Prod.ext rfl (Multiplicative.toAdd.injective (by simpa only [toAdd_ofAdd] using h2))
      have hle := s3Int_cn_diag_le_two ht (Or.inl rfl)
      rw [heq] at hcard; omega
    · exfalso
      have heq : g (1, Multiplicative.ofAdd s) =
          ((g (1, Multiplicative.ofAdd s)).1, Multiplicative.ofAdd (-1)) :=
        Prod.ext rfl (Multiplicative.toAdd.injective (by simpa using h2))
      have hle := s3Int_cn_diag_le_two ht (Or.inr rfl)
      rw [heq] at hcard; omega
  · intro σ hσ
    have hgen : s3IntIsGen (g (σ, 1)) := by
      have := (hgE 1 (σ, 1)).mpr (by
        simp only [inv_one, one_mul]; exact Or.inr ⟨hσ, Or.inl rfl⟩)
      simpa only [hg1, inv_one, one_mul] using this
    have hcard := hbij_gen (σ, 1)
    rw [s3Int_cn_transp_card hσ] at hcard
    rcases hgen with ⟨h1, h2 | h2⟩ | ⟨ht, h2 | h2 | h2⟩
    · exfalso
      have heq : g (σ, 1) = (1, Multiplicative.ofAdd 1) :=
        Prod.ext h1 (Multiplicative.toAdd.injective (by simpa only [toAdd_ofAdd] using h2))
      rw [heq, s3Int_cn_zstep_card 1 (Or.inl rfl)] at hcard; omega
    · exfalso
      have heq : g (σ, 1) = (1, Multiplicative.ofAdd (-1)) :=
        Prod.ext h1 (Multiplicative.toAdd.injective (by simpa using h2))
      rw [heq, s3Int_cn_zstep_card (-1) (Or.inr rfl)] at hcard; omega
    · exact ⟨(g (σ, 1)).1, ht, Prod.ext rfl (Multiplicative.toAdd.injective (by simpa using h2))⟩
    · exfalso
      have heq : g (σ, 1) = ((g (σ, 1)).1, Multiplicative.ofAdd 1) :=
        Prod.ext rfl (Multiplicative.toAdd.injective (by simpa only [toAdd_ofAdd] using h2))
      have hle := s3Int_cn_diag_le_two ht (Or.inl rfl)
      rw [heq] at hcard; omega
    · exfalso
      have heq : g (σ, 1) = ((g (σ, 1)).1, Multiplicative.ofAdd (-1)) :=
        Prod.ext rfl (Multiplicative.toAdd.injective (by simpa using h2))
      have hle := s3Int_cn_diag_le_two ht (Or.inr rfl)
      rw [heq] at hcard; omega

private theorem s3Int_aut_classify (f : S3IntG ≃ S3IntG)
    (hE : ∀ x y : S3IntG, s3IntIsGen ((f x)⁻¹ * f y) ↔ s3IntIsGen (x⁻¹ * y))
    (h1 : f 1 = 1) :
    ∃ (α : S3 ≃ S3) (s : Bool), α 1 = 1 ∧
      ∀ (σ : S3) (z : IntG), f (σ, z) = (α σ, if s then z else z⁻¹) := by
  have hshift_at : ∀ x : S3IntG,
      (∀ s : ℤ, (s = 1 ∨ s = -1) →
        f (x * (1, Multiplicative.ofAdd s)) = f x * (1, Multiplicative.ofAdd 1) ∨
        f (x * (1, Multiplicative.ofAdd s)) = f x * (1, Multiplicative.ofAdd (-1))) ∧
      (∀ σ : S3, IsTransp σ → ∃ τ : S3, IsTransp τ ∧ f (x * (σ, 1)) = f x * (τ, 1)) := by
    intro x
    let gx : S3IntG ≃ S3IntG := (Equiv.mulLeft x).trans (f.trans (Equiv.mulLeft (f x)⁻¹))
    have hgx1 : gx 1 = 1 := by simp only [Equiv.trans_apply, Equiv.coe_mulLeft, mul_one,
        inv_mul_cancel, gx]
    have hgxE : ∀ u v : S3IntG, s3IntIsGen ((gx u)⁻¹ * gx v) ↔ s3IntIsGen (u⁻¹ * v) := by
      intro u v
      have h1' : (gx u)⁻¹ * gx v = (f (x * u))⁻¹ * f (x * v) := by
        simp only [Equiv.trans_apply, Equiv.coe_mulLeft, mul_inv_rev, inv_inv, mul_assoc,
            mul_inv_cancel_left, gx]
      have h2' : (x * u)⁻¹ * (x * v) = u⁻¹ * v := by
        rw [mul_inv_rev, mul_assoc, ← mul_assoc _ x, inv_mul_cancel, one_mul]
      rw [h1', hE, h2']
    obtain ⟨hz, ht⟩ := s3Int_aut_preserves_types gx hgxE hgx1
    refine ⟨fun s hs ↦ ?_, fun σ hσ ↦ ?_⟩
    · rcases hz s hs with h | h
      · left; exact eq_mul_of_inv_mul_eq h
      · right; exact eq_mul_of_inv_mul_eq h
    · obtain ⟨τ, hτ, h⟩ := ht σ hσ
      exact ⟨τ, hτ, eq_mul_of_inv_mul_eq h⟩
  have hz_fiber : ∀ σ : S3, ∃ s : ℤ, (s = 1 ∨ s = -1) ∧
      ∀ z : IntG, f (σ, z) = f (σ, 1) * (1, Multiplicative.ofAdd (s * Multiplicative.toAdd z)) := by
    intro σ
    let g (n : ℤ) := f (σ, Multiplicative.ofAdd n)
    have hs (n : ℤ) : (g (n + 1)).1 = (g n).1 ∧
        |Multiplicative.toAdd (g (n + 1)).2 - Multiplicative.toAdd (g n).2| = 1 := by
      have h := (hshift_at (σ, Multiplicative.ofAdd n)).1 1 (Or.inl rfl)
      rw [show (σ, Multiplicative.ofAdd n) * (1, Multiplicative.ofAdd 1) =
        (σ, Multiplicative.ofAdd (n + 1)) from Prod.ext (mul_one _) rfl] at h
      unfold g
      rcases h with h | h <;> rw [h] <;> simp [toAdd_mul]
    have hfst := IntegerPath.eq_apply_zero (g := fun n ↦ (g n).1) (fun n ↦ (hs n).1)
    have hinj : Injective (fun n ↦ Multiplicative.toAdd (g n).2) := by
      intro m n h
      have he : g m = g n :=
        Prod.ext ((hfst m).trans (hfst n).symm) (Multiplicative.toAdd.injective h)
      exact Multiplicative.ofAdd.injective (congrArg Prod.snd (f.injective he))
    have hsign : ∃ s : ℤ, (s = 1 ∨ s = -1) ∧ ∀ n,
        Multiplicative.toAdd (g n).2 = Multiplicative.toAdd (g 0).2 + s * n := by
      rcases IntegerPath.eq_add_or_sub (f := fun n ↦ Multiplicative.toAdd (g n).2)
          (fun n ↦ (hs n).2) (fun n ↦ hinj.ne (by omega)) with h | h
      · exact ⟨1, Or.inl rfl, by simpa only [one_mul] using h⟩
      · exact ⟨-1, Or.inr rfl, by simpa only [neg_one_mul, sub_eq_add_neg] using h⟩
    obtain ⟨s, hs, hgs⟩ := hsign
    refine ⟨s, hs, fun z ↦ Prod.ext ?_ ?_⟩
    · simpa only [g, ofAdd_toAdd, ofAdd_zero, Prod.fst_mul, mul_one] using
        hfst (Multiplicative.toAdd z)
    · apply Multiplicative.toAdd.injective
      simpa only [g, ofAdd_toAdd, ofAdd_zero, Prod.snd_mul, toAdd_mul, toAdd_ofAdd] using
        hgs (Multiplicative.toAdd z)
  choose sOf hsOf_pm hsOf_eq using hz_fiber
  have hs3_pres : ∀ σ : S3, (f (σ, 1)).2 = 1 ∧ sOf σ = sOf 1 := by
    have hstep_t : ∀ (σ τ : S3), IsTransp τ → (f (σ, 1)).2 = 1 ∧ sOf σ = sOf 1 →
        (f (σ * τ, 1)).2 = 1 ∧ sOf (σ * τ) = sOf 1 := by
      intro σ τ hτ ⟨hσ2, hσs⟩
      obtain ⟨ρ, hρ, hstep0⟩ := (hshift_at (σ, 1)).2 τ hτ
      have hmul0 : (σ, (1 : IntG)) * (τ, 1) = (σ * τ, 1) := Prod.ext rfl (mul_one 1)
      rw [hmul0] at hstep0
      have h2_eq : (f (σ * τ, 1)).2 = 1 := by rw [hstep0]; simp only [Prod.snd_mul, hσ2, mul_one]
      refine ⟨h2_eq, ?_⟩
      obtain ⟨ρ', _, hstep1⟩ := (hshift_at (σ, Multiplicative.ofAdd (1 : ℤ))).2 τ hτ
      have hmul1 : ((σ, Multiplicative.ofAdd (1 : ℤ)) : S3IntG) * (τ, 1) =
          (σ * τ, Multiplicative.ofAdd (1 : ℤ)) := Prod.ext rfl (mul_one _)
      rw [hmul1] at hstep1
      have hsnd := congrArg (fun p : S3IntG ↦ Multiplicative.toAdd p.2) hstep1
      rw [hsOf_eq (σ * τ) (Multiplicative.ofAdd 1), hsOf_eq σ (Multiplicative.ofAdd 1)] at hsnd
      simp only [Prod.snd_mul, hσ2, h2_eq, one_mul, mul_one, toAdd_ofAdd] at hsnd
      rw [hsnd, hσs]
    have hbase : (f (1, 1)).2 = 1 ∧ sOf 1 = sOf 1 :=
      ⟨by change (f 1).2 = 1; rw [h1]; rfl, rfl⟩
    intro σ
    obtain ⟨l, hl, rfl⟩ := s3_gen_by_transp σ
    induction l using List.reverseRecOn with
    | nil => exact hbase
    | append_singleton l τ ih =>
      rw [List.prod_append, List.prod_singleton]
      exact hstep_t l.prod τ (hl τ (by simp)) (ih fun a ha ↦ hl a (by simp [ha]))
  let αFun : S3 → S3 := fun σ ↦ (f (σ, 1)).1
  have hα_inj : Injective αFun := fun σ₁ σ₂ h ↦ by
    have heq : f (σ₁, 1) = f (σ₂, 1) :=
      Prod.ext h ((hs3_pres σ₁).1.trans (hs3_pres σ₂).1.symm)
    exact congrArg Prod.fst (f.injective heq)
  let α : S3 ≃ S3 := Equiv.ofBijective αFun (Finite.injective_iff_bijective.mp hα_inj)
  refine ⟨α, decide (sOf 1 = 1), by change (f 1).1 = 1; rw [h1]; rfl, fun σ z ↦ ?_⟩
  rw [hsOf_eq σ z, (hs3_pres σ).2]
  refine Prod.ext (by simp only [Prod.fst_mul, mul_one, Equiv.ofBijective_apply, α, αFun]) ?_
  simp only [Prod.snd_mul, (hs3_pres σ).1, one_mul]
  rcases hsOf_pm 1 with hpos | hneg
  · rw [hpos]; simp only [decide_true, ↓reduceIte, one_mul, ofAdd_toAdd]
  · rw [hneg]
    have hne : ((-1 : ℤ) = 1) = False := by decide
    simp only [hne, decide_false, Bool.false_eq_true, ↓reduceIte]
    exact Multiplicative.toAdd.injective (by simp)

private theorem s3Int_central :
    HasCentralTranslates s3IntIsGen {p : S3IntG | p.1 ≠ 1 ∧ p.2 = 1} := by
  refine int_central.prod ?_ (fun _ hp ↦ hp.2)
  rintro p (⟨_, hg⟩ | ⟨_, h | h⟩)
  · exact Or.inr hg
  · exact Or.inl (Multiplicative.toAdd.injective h)
  · exact Or.inr h

private def s3IntGraphData : RegularGraphData where
  G := S3IntG
  instGroup := inferInstance
  instDecEq := inferInstance
  instCount := inferInstanceAs (Countable (S3 × ℤ))
  instInf := inferInstance
  IsGen := s3IntIsGen
  one_not_gen := by
    rintro (⟨_, h | h⟩ | ⟨ht, _⟩)
    · simp only [Prod.snd_one, toAdd_one, zero_ne_one] at h
    · simp only [Prod.snd_one, toAdd_one, Int.reduceNeg, zero_eq_neg, one_ne_zero] at h
    · exact ht.1 rfl
  gen_inv := fun _ h ↦ s3IntIsGen_inv h
  gen_conj := s3IntIsGen_conj
  connected := fun P hP x y ↦ by
    have hz : ∀ (σ : S3) (z : IntG), P (σ, z) ↔ P (σ, 1) := by
      intro σ z
      refine int_connected (fun w ↦ P (σ, w)) ?_ z 1
      exact fun a b h ↦ hP _ _ (Or.inl ⟨inv_mul_cancel σ, h⟩)
    have hs3 : ∀ σ : S3, P (σ, 1) ↔ P (1, 1) := by
      intro σ
      obtain ⟨l, hl, rfl⟩ := s3_gen_by_transp σ
      induction l using List.reverseRecOn with
      | nil => rfl
      | append_singleton l τ ih =>
        rw [List.prod_append, List.prod_singleton]
        have he : s3IntIsGen ((l.prod, (1 : IntG))⁻¹ * (l.prod * τ, 1)) :=
          Or.inr ⟨by simpa using hl τ (by simp), Or.inl (by simp)⟩
        exact (hP _ _ he).symm.trans (ih fun a ha ↦ hl a (by simp [ha]))
    exact ((hz x.1 x.2).trans (hs3 x.1)).trans ((hz y.1 y.2).trans (hs3 y.1)).symm
  Reserved := {p : S3IntG | p.1 ≠ 1 ∧ p.2 = 1}
  one_not_reserved := fun h ↦ h.1 rfl
  avoid_pair := s3Int_central.avoid_pair
  avoid_pt := s3Int_central.avoid_pt
  KillIdx := {p : (S3 ≃ S3) × Bool // p.1 1 = 1 ∧ (p.1 ≠ Equiv.refl S3 ∨ p.2 = false)}
  instCountKill := inferInstance
  Kills := fun k f ↦ ∀ (σ : S3) (z : IntG), f (σ, z) = (k.val.1 σ, if k.val.2 then z else z⁻¹)
  catch_all := fun f hE h1 hne ↦ by
    obtain ⟨α, s, hα1, hα⟩ := s3Int_aut_classify f hE h1
    have hor : α ≠ Equiv.refl S3 ∨ s = false := by
      by_contra hnot
      push Not at hnot
      obtain ⟨rfl, hs⟩ := hnot
      have hst : s = true := by cases s <;> simp_all
      apply hne
      exact Equiv.ext fun ⟨σ, z⟩ ↦ by simpa only [Equiv.refl_apply, hst, ↓reduceIte] using hα σ z
    exact ⟨⟨(α, s), hα1, hor⟩, hα⟩
  kill_step := fun k D T ↦ by
    let B : ℤ := (((D.sup fun p : S3IntG ↦ (Multiplicative.toAdd p.2).natAbs) : ℕ) : ℤ) +
      (((T.sup fun p : S3IntG ↦ (Multiplicative.toAdd p.2).natAbs) : ℕ) : ℤ) + 10
    have hσ_ex : ∃ σ₀ : S3, k.val.2 = false ∨ k.val.1 σ₀ ≠ σ₀ := by
      rcases k.property.2 with hαne | hs
      · by_contra! hall
        exact hαne (Equiv.ext fun σ ↦ (hall σ).2)
      · exact ⟨1, Or.inl hs⟩
    obtain ⟨σ₀, hσ₀⟩ := hσ_ex
    let w : S3IntG := (σ₀, Multiplicative.ofAdd B)
    let v0 : S3IntG := (k.val.1 σ₀,
      if k.val.2 then Multiplicative.ofAdd B else (Multiplicative.ofAdd B)⁻¹)
    refine ⟨w, {v0}, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro t ht hm
      have hleD := Finset.le_sup (f := fun p : S3IntG ↦ (Multiplicative.toAdd p.2).natAbs) hm
      have hleT := Finset.le_sup (f := fun p : S3IntG ↦ (Multiplicative.toAdd p.2).natAbs) ht
      have h1 : Multiplicative.toAdd (t * w).2 = Multiplicative.toAdd t.2 + B := by
        simp only [Prod.snd_mul, toAdd_mul, toAdd_ofAdd, w]
      omega
    · intro t ht hr
      have hleT := Finset.le_sup (f := fun p : S3IntG ↦ (Multiplicative.toAdd p.2).natAbs) ht
      have h1 : Multiplicative.toAdd (t * w).2 = 0 := by rw [hr.2]; rfl
      simp only [w, Prod.snd_mul, toAdd_mul, toAdd_ofAdd] at h1; omega
    · intro t ht d hd hg
      have hleD := Finset.le_sup (f := fun p : S3IntG ↦ (Multiplicative.toAdd p.2).natAbs) hd
      have hleT := Finset.le_sup (f := fun p : S3IntG ↦ (Multiplicative.toAdd p.2).natAbs) ht
      rcases hg with ⟨_, h | h⟩ | ⟨_, h | h | h⟩ <;>
        simp only [w, Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv, toAdd_ofAdd] at h <;> omega
    · intro v hv hm
      obtain rfl := Finset.mem_singleton.mp hv
      have hleD := Finset.le_sup (f := fun p : S3IntG ↦ (Multiplicative.toAdd p.2).natAbs) hm
      have h1 : (Multiplicative.toAdd v0.2).natAbs = B.natAbs := by
        dsimp only [v0]; split_ifs <;> simp
      omega
    · intro v hv t ht hvt
      obtain rfl := Finset.mem_singleton.mp hv
      have hleT := Finset.le_sup (f := fun p : S3IntG ↦ (Multiplicative.toAdd p.2).natAbs) ht
      have h1 := congrArg Prod.fst hvt
      have h2 := congrArg (fun p : S3IntG ↦ Multiplicative.toAdd p.2) hvt
      rcases hσ₀ with hfalse | hαne
      · exfalso
        simp only [v0, w, hfalse, Bool.false_eq_true, ↓reduceIte, Prod.snd_mul,
          toAdd_mul, toAdd_inv, toAdd_ofAdd] at h2
        omega
      · cases hs : k.val.2
        · exfalso
          simp only [v0, w, hs, Bool.false_eq_true, ↓reduceIte, Prod.snd_mul,
            toAdd_mul, toAdd_inv, toAdd_ofAdd] at h2
          omega
        · simp only [v0, w, hs, ↓reduceIte, Prod.snd_mul, toAdd_mul, toAdd_ofAdd] at h2
          have ht2 : t.2 = 1 := Multiplicative.toAdd.injective (by
            change Multiplicative.toAdd t.2 = 0; omega)
          refine ⟨fun ht1 ↦ hαne (by simpa [v0, w, ht1] using h1), ht2⟩
    · intro f hf
      rw [Finset.mem_singleton]
      exact hf σ₀ (Multiplicative.ofAdd B)

/-- A nonabelian, non-torsion example for the thin contact topology. -/
public theorem exists_perm_integer_graph :
    ∃ H : RegularGraphData, HasEscapingProducts H.IsGen H.Reserved ∧
      (¬∀ a b : H.G, a * b = b * a) ∧ ¬∀ g : H.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1 := by
  refine ⟨s3IntGraphData, s3Int_central.escapingProducts, not_comm_prod IntG, ?_⟩
  intro h
  obtain ⟨n, hn, heq⟩ := h ((1 : S3), Multiplicative.ofAdd 1)
  have h0 := congrArg Multiplicative.toAdd
    (show (Multiplicative.ofAdd (1 : ℤ)) ^ n = 1 from congrArg Prod.snd heq)
  simp only [toAdd_pow, toAdd_ofAdd, toAdd_one, Int.nsmul_eq_mul, Int.mul_one] at h0
  omega

end TopologyByExample.OpenProblems.Solutions.Cayley
