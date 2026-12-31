/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.PairSelection
import Mathlib.Tactic

/-!
# Selectors and sparse sets on finite levels

On disjoint levels of size greater than twice the square of the index,
take the ideal of sets of bounded width. A countable list of sets can be
handled by a selector almost disjoint from each small set and a sparse set
meeting each positive set positively. We can also keep these sets almost
disjoint from the earlier sparse sets and selectors, respectively.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.OpenProblems.Resolved.ProfileSlalom

/-- Pairwise disjoint levels of positive integers. -/
def level (n : ℕ) : Finset ℕ :=
  (Finset.range (n * n + n * n + 1)).image fun k ↦ Nat.pair n k + 1

/-- The size of each level. -/
theorem level_card (n : ℕ) : (level n).card = n * n + n * n + 1 := by
  rw [level, Finset.card_image_of_injective, Finset.card_range]
  intro i j e
  simpa only [Nat.unpair_pair] using
    congrArg (fun x ↦ x.unpair.2) (Nat.add_right_cancel e)

/-- Zero will be the point of convergence. -/
theorem level_ne_zero {n x : ℕ} (h : x ∈ level n) : x ≠ 0 := by
  obtain ⟨k, _, rfl⟩ := Finset.mem_image.mp h
  exact Nat.succ_ne_zero _

/-- The index is determined by any element of the level. -/
theorem level_unique {m n x : ℕ} (h : x ∈ level m) (h' : x ∈ level n) : m = n := by
  obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp h
  obtain ⟨j, _, e⟩ := Finset.mem_image.mp h'
  simpa only [Nat.unpair_pair] using
    congrArg (fun x ↦ x.unpair.1) (Nat.add_right_cancel e.symm)

/-- A sequence of finite sets. -/
abbrev Row := ℕ → Finset ℕ

/-- Uniformly bounded cardinality. -/
def Small (X : Row) : Prop := ∃ k : ℕ, ∀ n, (X n).card ≤ k

/-- Almost disjointness across levels. -/
def Apart (X Y : Row) : Prop := ∀ᶠ n in atTop, Disjoint (X n) (Y n)

/-- Truncate an oversized set by discarding it entirely. -/
def cap (k : ℕ) (s : Finset ℕ) : Finset ℕ := if s.card ≤ k then s else ∅

private theorem first (n k : ℕ) (F : ℕ → Finset ℕ) :
    ((Finset.range n).biUnion fun i ↦ cap k (F i)).card ≤ n * k := by
  have h := Finset.card_biUnion_le_card_mul (Finset.range n) (fun i ↦ cap k (F i)) k
  rw [Finset.card_range] at h
  exact h fun i _ ↦ by unfold cap; split <;> simp_all

/-- The selector respects all earlier sparse sets and all small requests. -/
theorem selector (H D : ℕ → Row) :
    ∃ E : Row, (∀ n, E n ⊆ level n) ∧ (∀ n, (E n).card = 1) ∧
      (∀ i, Small (H i) → Apart E (H i)) ∧
      ∀ i, (∀ n, (D i n).card ≤ n) → Apart E (D i) := by
  let F (B : ℕ → Row) (n : ℕ) := (Finset.range n).biUnion fun i ↦ cap n (B i n)
  have hf (B : ℕ → Row) (n) : (F B n).card ≤ n * n := first n n (fun i ↦ B i n)
  have pick (n) : ∃ x ∈ level n, x ∉ F H n ∪ F D n := by
    by_contra! hn
    have h := (Finset.card_le_card (show level n ⊆ F H n ∪ F D n from fun _ ↦ hn _)).trans
      (Finset.card_union_le _ _)
    rw [level_card] at h
    exact (not_lt_of_ge (h.trans (Nat.add_le_add (hf _ _) (hf _ _)))) (Nat.lt_succ_self _)
  choose x hx hn using pick
  refine ⟨fun n ↦ {x n}, fun n ↦ Finset.singleton_subset_iff.mpr (hx n), fun _ ↦ ?_,
    fun i hi ↦ ?_, fun i hi ↦ ?_⟩
  · exact Finset.card_singleton _
  · obtain ⟨k, hk⟩ := hi
    filter_upwards [eventually_gt_atTop i, eventually_ge_atTop k] with n hin hkn
    apply Finset.disjoint_singleton_left.mpr
    intro he
    exact hn n (Finset.mem_union_left _ (Finset.mem_biUnion.mpr
      ⟨i, Finset.mem_range.mpr hin, by simpa only [cap, ite_eq_left ((hk n).trans hkn)] using he⟩))
  filter_upwards [eventually_gt_atTop i] with n hin
  apply Finset.disjoint_singleton_left.mpr
  intro he
  exact hn n (Finset.mem_union_right _ (Finset.mem_biUnion.mpr
    ⟨i, Finset.mem_range.mpr hin, by simpa only [cap, ite_eq_left (hi n)] using he⟩))

private theorem large_levels {X : Row} (h : ¬ Small X) (k : ℕ) :
    {n | k ≤ n ∧ k + k + 1 < (X n).card}.Infinite := by
  refine infinite_of_forall_exists_gt fun t ↦ ?_
  let F := (Finset.range (t + k + 1)).biUnion X
  obtain ⟨n, hn⟩ := not_forall.mp (show ¬ ∀ n : ℕ, (X n).card ≤ F.card + k + k + 1
    from fun he ↦ h ⟨_, he⟩)
  have hm : t + k < n := by
    by_contra! hh
    have hle : (X n).card ≤ F.card := Finset.card_le_card fun _ hx ↦
      Finset.mem_biUnion.mpr ⟨n, Finset.mem_range.mpr (by omega), hx⟩
    omega
  exact ⟨n, ⟨by omega, by omega⟩, by omega⟩

/-- The sparse part meets every positive request positively and avoids the selectors. -/
theorem sparse (H D : ℕ → Row) (hH : ∀ i n, H i n ⊆ level n) (E : Row)
    (he : ∀ n, (E n).card = 1) :
    ∃ A : Row, (∀ n, A n ⊆ level n) ∧ (∀ n, (A n).card ≤ n) ∧ Apart E A ∧
      (∀ i, ¬ Small (H i) → ¬ Small (fun n ↦ H i n ∩ A n)) ∧
      ∀ i, (∀ n, (D i n).card = 1) → Apart (D i) A := by
  classical
  let req (m : ℕ) := H m.unpair.1
  have many (m : ℕ) : {n | Small (req m) ∨ m ≤ n ∧ m + m + 1 < (req m n).card}.Infinite := by
    by_cases h : Small (req m)
    · exact infinite_univ.mono (fun _ _ ↦ Or.inl h)
    exact (large_levels h m).mono (fun _ hh ↦ Or.inr hh)
  obtain ⟨l, hl, hg⟩ := exists_injective_mem_of_infinite many
  let omitAt (m : ℕ) :=
    E (l m) ∪ (Finset.range m).biUnion fun i ↦ cap 1 (D i (l m))
  have hp (m : ℕ) : ∃ b : Finset ℕ, b ⊆ req m (l m) \ omitAt m ∧ b.card ≤ l m ∧
      (¬ Small (req m) → b.card = m) := by
    by_cases h : Small (req m)
    · exact ⟨∅, Finset.empty_subset _, by simp, fun hn ↦ (hn h).elim⟩
    obtain ⟨hm, hlt⟩ := (hg m).resolve_left h
    have hc : (omitAt m).card ≤ 1 + m := by
      apply (Finset.card_union_le _ _).trans
      rw [he]
      exact Nat.add_le_add_left (by simpa using first m 1 (fun i ↦ D i (l m))) _
    have hgt : m ≤ (req m (l m) \ omitAt m).card := by
      apply le_trans _ (Finset.le_card_sdiff _ _)
      omega
    obtain ⟨b, hb, hb'⟩ := Finset.exists_subset_card_eq hgt
    exact ⟨b, hb, hb'.le.trans hm, fun _ ↦ hb'⟩
  choose b hb hc hm using hp
  let A (n) := if n ∈ range l then b (Function.invFun l n) else ∅
  have ha (m) : A (l m) = b m := by
    simp only [A, ite_eq_left (mem_range_self m), Function.leftInverse_invFun hl m]
  have iffA (n x) (hx : x ∈ A n) : ∃ m, l m = n ∧ x ∈ b m := by
    by_cases h : n ∈ range l
    · obtain ⟨m, rfl⟩ := h
      exact ⟨m, rfl, by rwa [ha] at hx⟩
    simp only [A, ite_eq_right h, Finset.notMem_empty] at hx
  refine ⟨A, ?_, ?_, ?_, ?_, ?_⟩
  · intro n x hx
    obtain ⟨m, rfl, hb'⟩ := iffA n x hx
    exact hH _ _ (Finset.mem_sdiff.mp (hb m hb')).1
  · intro n
    by_cases h : n ∈ range l
    · obtain ⟨m, rfl⟩ := h
      rw [ha]
      exact hc m
    simp only [A, ite_eq_right h, Finset.card_empty, Nat.zero_le]
  · apply Eventually.of_forall
    intro n
    rw [Finset.disjoint_left]
    intro x he hx
    obtain ⟨m, rfl, hb'⟩ := iffA n x hx
    exact (Finset.mem_sdiff.mp (hb m hb')).2 (Finset.mem_union_left _ he)
  · rintro i hi ⟨k, hk⟩
    let m := Nat.pair i (k + 1)
    have hreq : req m = H i := by simp [req, m]
    have hs : b m ⊆ H i (l m) ∩ A (l m) := by
      rw [ha, ← hreq]
      exact fun _ h ↦ Finset.mem_inter.mpr ⟨(Finset.mem_sdiff.mp (hb _ h)).1, h⟩
    have hh := (Finset.card_le_card hs).trans (hk (l m))
    rw [hm m (by rwa [hreq])] at hh
    exact Nat.not_succ_le_self k ((Nat.right_le_pair _ _).trans hh)
  intro i hi
  have hav : ∀ᶠ n in atTop, n ∉ l '' Iic i := by
    rw [← Nat.cofinite_eq_atTop]
    exact (finite_Iic i).image l |>.compl_mem_cofinite
  filter_upwards [hav] with n hn
  rw [Finset.disjoint_left]
  intro x hd hx
  obtain ⟨m, rfl, hb'⟩ := iffA n x hx
  have him : i < m := lt_of_not_ge fun h ↦ hn ⟨m, h, rfl⟩
  apply (Finset.mem_sdiff.mp (hb m hb')).2
  exact Finset.mem_union_right _ (Finset.mem_biUnion.mpr
    ⟨i, Finset.mem_range.mpr him, by simp [cap, hi, hd]⟩)

end TopologyByExample.OpenProblems.Resolved.ProfileSlalom
