/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.CichonDiagram
import Mathlib.Topology.MetricSpace.PiNat

/-!
# Generic sets with prescribed countable traces

Let `P n` and `Q n` be increasing sequences of sets of natural numbers with finite intersections
`P n ∩ Q n`. If the real line is not the union of `ℵ₁` meagre sets, then some set `z` almost
contains every `P n`, is almost disjoint from every `Q n`, and is otherwise generic for `ℵ₁` given
sets: it almost contains only those which some `P n` almost contains, and it is almost disjoint only
from those which some `Q n` almost contains. If moreover no `P n ∪ Q n` is cofinite, then `z` can
be chosen different from a given set modulo finite sets.

The set `z` is read off a function `r : ℕ → ℕ` which avoids `ℵ₁` meagre sets. The number `r n` says
from where on `z` follows the sets `P n` and `Q n`, and the parity of `r j` decides whether `j`
belongs to `z` if no such sets apply to `j`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal TopologyByExample.CardinalCharacteristics

namespace TopologyByExample

namespace FilteredReals

variable {P Q : ℕ → Set ℕ}

/-- The number `n` applies to `j` for the function `r`. -/
private def App (P Q : ℕ → Set ℕ) (r : ℕ → ℕ) (j n : ℕ) : Prop :=
  n ≤ j ∧ r n ≤ j ∧ j ∈ P n ∪ Q n

/-- The set coded by the function `r`. -/
private def code (P Q : ℕ → Set ℕ) (r : ℕ → ℕ) : Set ℕ :=
  {j | (∃ n, App P Q r j n ∧ (∀ m < n, ¬App P Q r j m) ∧ j ∈ P n) ∨
    ((∀ n, ¬App P Q r j n) ∧ Even (r j))}

private theorem mem_code_congr {r s : ℕ → ℕ} {j : ℕ} (h : ∀ i ≤ j, r i = s i) :
    j ∈ code P Q r ↔ j ∈ code P Q s := by
  have h1 (n) : App P Q r j n ↔ App P Q s j n :=
    and_congr_right fun hn ↦ by rw [h n hn]
  simp only [code, mem_ofPred_eq, h1, h j le_rfl]

/-- Sets described by conditions on finitely many values are meagre if every finite sequence has an
extension outside. -/
private theorem isMeagre_compl {S : ℕ → Set (ℕ → ℕ)}
    (hS : ∀ j r s, (∀ i ≤ j, r i = s i) → r ∈ S j → s ∈ S j)
    (hd : ∀ (r : ℕ → ℕ) k, ∃ s, (∀ i < k, s i = r i) ∧ ∃ j, s ∈ S j) :
    IsMeagre (⋃ j, S j)ᶜ := by
  have ho : IsOpen (⋃ j, S j) := isOpen_iUnion fun j ↦ by
    refine PiNat.isTopologicalBasis_cylinders _ |>.isOpen_iff.mpr fun r hr ↦
      ⟨_, ⟨r, j + 1, rfl⟩, PiNat.self_mem_cylinder _ _, fun s hs ↦ hS j r s (fun i hi ↦ ?_) hr⟩
    exact (PiNat.mem_cylinder_iff.mp hs i (Nat.lt_succ_of_le hi)).symm
  have hd' : Dense (⋃ j, S j) := by
    refine (PiNat.isTopologicalBasis_cylinders _).dense_iff.mpr ?_
    rintro _ ⟨r, k, rfl⟩ -
    obtain ⟨s, h1, j, h2⟩ := hd r k
    exact ⟨s, PiNat.mem_cylinder_iff.mpr h1, mem_iUnion.mpr ⟨j, h2⟩⟩
  exact (isClosed_compl_and_isNowhereDense_compl.mpr ⟨ho, hd'⟩).2.isMeagre

/-- The finite sequence of the first `k` values of `r` is continued such that no number `n ≥ k`
applies to `j`. -/
private theorem exists_extension (r : ℕ → ℕ) (k j : ℕ) (hj : k ≤ j) (hr : ∀ i < k, r i ≤ j)
    (b : Prop) : ∃ s : ℕ → ℕ, (∀ i < k, s i = r i) ∧
      (∀ n, App P Q s j n ↔ n < k ∧ j ∈ P n ∪ Q n) ∧ (Even (s j) ↔ b) := by
  classical
  refine ⟨fun i ↦ if i < k then r i else if b then 2 * j + 2 else 2 * j + 3,
    fun i hi ↦ ite_eq_left hi, fun n ↦ ?_, ?_⟩
  · by_cases hn : n < k
    · simp [App, hn, hr n hn, hn.le.trans hj]
    · simp only [App, hn, ite_false, false_and, iff_false]
      split_ifs <;> omega
  · simp only [hj.not_gt, ite_false]
    split_ifs with hb
    · simp only [hb, iff_true]
      exact ⟨j + 1, by omega⟩
    · simp only [hb, iff_false, Nat.not_even_iff_odd]
      exact ⟨j + 1, by omega⟩

private theorem exists_large (r : ℕ → ℕ) (k N : ℕ) {A : Set ℕ} (hA : A.Infinite) :
    ∃ j ∈ A, k ≤ j ∧ N ≤ j ∧ ∀ i < k, r i ≤ j := by
  obtain ⟨M, hM⟩ := ((finite_Iio k).image r).bddAbove
  obtain ⟨j, hj, h⟩ := hA.exists_gt (max (max k N) M)
  rw [max_lt_iff, max_lt_iff] at h
  exact ⟨j, hj, h.1.1.le, h.1.2.le, fun i hi ↦ (hM (mem_image_of_mem r hi)).trans h.2.le⟩

private theorem meagre_not_subset (hP : Monotone P) {b : Set ℕ} (hb : ∀ n, (b \ P n).Infinite)
    (N : ℕ) : IsMeagre (⋃ j, {r | N ≤ j ∧ j ∈ b ∧ j ∉ code P Q r})ᶜ := by
  refine isMeagre_compl (fun j r s h ⟨h1, h2, h3⟩ ↦ ⟨h1, h2, fun h4 ↦
    h3 ((mem_code_congr h).mpr h4)⟩) fun r k ↦ ?_
  obtain ⟨j, hj, h1, h2, h3⟩ := exists_large r k N (hb k)
  obtain ⟨s, h4, h5, h6⟩ := exists_extension (P := P) (Q := Q) r k j h1 h3 False
  refine ⟨s, h4, j, h2, hj.1, ?_⟩
  rintro (⟨n, h7, -, h8⟩ | ⟨-, h7⟩)
  · exact hj.2 (hP ((h5 n).mp h7).1.le h8)
  · exact h6.mp h7

private theorem meagre_not_disjoint (hQ : Monotone Q) {b : Set ℕ}
    (hb : ∀ n, (b \ Q n).Infinite) (N : ℕ) :
    IsMeagre (⋃ j, {r | N ≤ j ∧ j ∈ b ∧ j ∈ code P Q r})ᶜ := by
  classical
  refine isMeagre_compl (fun j r s h ⟨h1, h2, h3⟩ ↦ ⟨h1, h2, (mem_code_congr h).mp h3⟩)
    fun r k ↦ ?_
  obtain ⟨j, hj, h1, h2, h3⟩ := exists_large r k N (hb k)
  obtain ⟨s, h4, h5, h6⟩ := exists_extension (P := P) (Q := Q) r k j h1 h3 True
  refine ⟨s, h4, j, h2, hj.1, ?_⟩
  by_cases h : ∃ n, App P Q s j n
  · refine .inl ⟨Nat.find h, Nat.find_spec h, fun m ↦ Nat.find_min h, ?_⟩
    have h7 := (h5 _).mp (Nat.find_spec h)
    exact h7.2.resolve_right fun h8 ↦ hj.2 (hQ h7.1.le h8)
  · exact .inr ⟨not_exists.mp h, h6.mpr trivial⟩

private theorem meagre_ne (hP : Monotone P) (hQ : Monotone Q) (hPQ : ∀ n, (P n ∪ Q n)ᶜ.Infinite)
    (w : Set ℕ) (N : ℕ) : IsMeagre (⋃ j, {r | N ≤ j ∧ ¬(j ∈ code P Q r ↔ j ∈ w)})ᶜ := by
  refine isMeagre_compl (fun j r s h ⟨h1, h2⟩ ↦ ⟨h1, by rwa [← mem_code_congr h]⟩) fun r k ↦ ?_
  obtain ⟨j, hj, h1, h2, h3⟩ := exists_large r k N (hPQ k)
  obtain ⟨s, h4, h5, h6⟩ := exists_extension (P := P) (Q := Q) r k j h1 h3 (j ∉ w)
  have h7 (n) : ¬App P Q s j n := fun h ↦ by
    obtain ⟨h7, h8⟩ := (h5 n).mp h
    exact hj (union_subset_union (hP h7.le) (hQ h7.le) h8)
  have h8 : j ∈ code P Q s ↔ j ∉ w := by
    rw [← h6]
    exact ⟨fun h ↦ h.elim (fun ⟨n, h, _⟩ ↦ (h7 n h).elim) And.right, fun h ↦ .inr ⟨h7, h⟩⟩
  exact ⟨s, h4, j, h2, by rw [h8]; tauto⟩

private theorem subset_code (hPQ : ∀ m n, (P m ∩ Q n).Finite) (r : ℕ → ℕ) (n : ℕ) :
    (P n \ code P Q r).Finite := by
  classical
  refine ((finite_Iio (max n (r n))).union ((finite_Iic n).biUnion fun m _ ↦ hPQ n m)).subset ?_
  rintro j ⟨h1, h2⟩
  by_contra h
  simp only [mem_union, mem_Iio, mem_iUnion, not_or, not_lt, max_le_iff, not_exists] at h
  have h3 : ∃ n, App P Q r j n := ⟨n, h.1.1, h.1.2, .inl h1⟩
  refine h2 (.inl ⟨Nat.find h3, Nat.find_spec h3, fun m ↦ Nat.find_min h3, ?_⟩)
  exact (Nat.find_spec h3).2.2.resolve_right fun h4 ↦
    h.2 _ (Nat.find_min' h3 ⟨h.1.1, h.1.2, .inl h1⟩) ⟨h1, h4⟩

private theorem inter_code (hPQ : ∀ m n, (P m ∩ Q n).Finite) (r : ℕ → ℕ) (n : ℕ) :
    (Q n ∩ code P Q r).Finite := by
  classical
  refine ((finite_Iio (max n (r n))).union ((finite_Iic n).biUnion fun m _ ↦ hPQ m n)).subset ?_
  rintro j ⟨h1, h2⟩
  by_contra h
  simp only [mem_union, mem_Iio, mem_iUnion, not_or, not_lt, max_le_iff, not_exists] at h
  have h3 : App P Q r j n := ⟨h.1.1, h.1.2, .inr h1⟩
  rcases h2 with ⟨m, h4, h5, h6⟩ | ⟨h4, -⟩
  · exact h.2 m (not_lt.mp fun hm ↦ h5 n hm h3) ⟨h6, h1⟩
  · exact h4 n h3

/-- **Generic sets with prescribed countable traces.** -/
theorem exists_generic (hcov : ℵ₁ < meagreCoveringNumber) (hP : Monotone P) (hQ : Monotone Q)
    (hPQ : ∀ m n, (P m ∩ Q n).Finite) {B : Set (Set ℕ)} (hB : #B ≤ ℵ₁) (w : Set ℕ) :
    ∃ z : Set ℕ, (∀ n, (P n \ z).Finite) ∧ (∀ n, (Q n ∩ z).Finite) ∧
      (∀ b ∈ B, (∀ n, (b \ P n).Infinite) → (b \ z).Infinite) ∧
      (∀ b ∈ B, (∀ n, (b \ Q n).Infinite) → (b ∩ z).Infinite) ∧
      ((∀ n, (P n ∪ Q n)ᶜ.Infinite) → (symmDiff z w).Infinite) := by
  classical
  let ι := (B × ℕ ⊕ B × ℕ) ⊕ ℕ
  let D : ι → Set (ℕ → ℕ) := Sum.elim (Sum.elim
    (fun p ↦ if ∀ n, (p.1.val \ P n).Infinite then
      (⋃ j, {r | p.2 ≤ j ∧ j ∈ p.1.val ∧ j ∉ code P Q r})ᶜ else ∅)
    (fun p ↦ if ∀ n, (p.1.val \ Q n).Infinite then
      (⋃ j, {r | p.2 ≤ j ∧ j ∈ p.1.val ∧ j ∈ code P Q r})ᶜ else ∅))
    (fun N ↦ if ∀ n, (P n ∪ Q n)ᶜ.Infinite then
      (⋃ j, {r | N ≤ j ∧ ¬(j ∈ code P Q r ↔ j ∈ w)})ᶜ else ∅)
  have hι : #ι ≤ ℵ₁ := by
    have h1 : ℵ₀ ≤ ℵ₁ := aleph0_lt_aleph_one.le
    have h2 : #(B × ℕ) ≤ ℵ₁ := by
      rw [mk_prod, lift_uzero, lift_uzero]
      exact mul_le_of_le h1 hB (by simp)
    rw [mk_sum, mk_sum]
    simp only [lift_uzero]
    exact add_le_of_le h1 (add_le_of_le h1 h2 h2) (by simp)
  have hD : ∀ M ∈ range D, IsMeagre M := by
    rintro _ ⟨(p | p) | N, rfl⟩
    · dsimp only [D, Sum.elim_inl]
      split_ifs with h
      · exact meagre_not_subset hP h _
      · exact .empty
    · dsimp only [D, Sum.elim_inl, Sum.elim_inr]
      split_ifs with h
      · exact meagre_not_disjoint hQ h _
      · exact .empty
    · dsimp only [D, Sum.elim_inr]
      split_ifs with h
      · exact meagre_ne hP hQ h _ _
      · exact .empty
  obtain ⟨r, hr⟩ := (ne_univ_iff_exists_notMem _).mp
    (sUnion_ne_univ_of_mk_lt_meagreCoveringNumber hD (mk_range_le.trans_lt (hι.trans_lt hcov)))
  have hr' (i) : r ∉ D i := fun h ↦ hr ⟨_, mem_range_self i, h⟩
  have hinf {A : Set ℕ} (h : ∀ N, ∃ j, N ≤ j ∧ j ∈ A) : A.Infinite :=
    fun hf ↦ by
      obtain ⟨M, hM⟩ := hf.bddAbove
      obtain ⟨j, h1, h2⟩ := h (M + 1)
      exact absurd (hM h2) (by omega)
  refine ⟨code P Q r, subset_code hPQ r, inter_code hPQ r, fun b hb h ↦ hinf fun N ↦ ?_,
    fun b hb h ↦ hinf fun N ↦ ?_, fun h ↦ hinf fun N ↦ ?_⟩
  · have := hr' (.inl (.inl (⟨b, hb⟩, N)))
    simpa only [D, Sum.elim_inl, ite_eq_left h, notMem_compl_iff, mem_iUnion, mem_ofPred_eq,
      mem_sdiff, mem_inter_iff] using this
  · have := hr' (.inl (.inr (⟨b, hb⟩, N)))
    simpa only [D, Sum.elim_inl, Sum.elim_inr, ite_eq_left h, notMem_compl_iff, mem_iUnion,
      mem_ofPred_eq, mem_sdiff, mem_inter_iff] using this
  · have := hr' (.inr N)
    simp only [D, Sum.elim_inr, ite_eq_left h, notMem_compl_iff, mem_iUnion,
      mem_ofPred_eq] at this
    obtain ⟨j, h1, h2⟩ := this
    refine ⟨j, h1, ?_⟩
    rw [mem_symmDiff]
    tauto

end FilteredReals

end TopologyByExample
