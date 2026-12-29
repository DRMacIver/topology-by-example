/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.TowerCH
import all TopologyByExample.Theorems.GammaPairTower

/-!
# A γ-set realizing prescribed patterns on infinitely many rows

A point has a marker bit and rows of length 2n+3. Given a prescribed integer for
each marker and row, the set contains a point of each marker realizing those
integers as singleton patterns on a common infinite set of rows, when in range.
The accompanying requests for open covers are handled by thinning the sets of
rows, as in the usual interval construction of γ-sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Cardinal Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.MarkedGamma

@[expose] public noncomputable section

open GammaPair SelectionPrinciples

open Classical in
/-- A point supported on the designated rows, with one possible bit set per row. -/
def marked (b : Bool) (A : Set ℕ) (f : ℕ → ℕ) : Bits
  | 0 => b
  | i + 1 =>
    let n := (Nat.unpair i).1
    let k := (Nat.unpair i).2
    decide (n ∈ A ∧ k < 2 * n + 3 ∧ f (2 * n + b.toNat) = k)

theorem marked_zero (b : Bool) (A : Set ℕ) (f : ℕ → ℕ) : marked b A f 0 = b := rfl

theorem marked_pair (b : Bool) (A : Set ℕ) (f : ℕ → ℕ) (n : ℕ) (k : Fin (2 * n + 3)) :
    marked b A f (Nat.pair n k + 1) = true ↔ n ∈ A ∧ f (2 * n + b.toNat) = k.val := by
  simp [marked, Nat.unpair_pair, k.isLt]

private def after (r : ℕ) := Nat.pair (r + 1) (2 * r + 3) + 2

private theorem after_gt (r : ℕ) : r < after r := by
  have := Nat.left_le_pair (r + 1) (2 * r + 3)
  unfold after
  omega

private theorem position {b : Bool} {A : Set ℕ} {f : ℕ → ℕ} {r i : ℕ}
    (hi : after r ≤ i) (hx : marked b A f i = true) :
    ∃ n ∈ A, r < n ∧ n ≤ i := by
  cases i with
  | zero => exact ((after_gt r).not_ge (hi.trans (Nat.zero_le _))).elim
  | succ j =>
    obtain ⟨n, k, rfl⟩ : ∃ n k, Nat.pair n k = j :=
      ⟨_, _, Nat.pair_unpair j⟩
    simp only [marked, Nat.unpair_pair, decide_eq_true_eq] at hx
    refine ⟨n, hx.1, ?_, (Nat.left_le_pair _ _).trans (Nat.le_succ _)⟩
    by_contra! hn
    have ht := (Nat.pair_lt_pair_left k (Nat.lt_succ_of_le hn)).trans
      (Nat.pair_lt_pair_right (r + 1) (show k < 2 * r + 3 by omega))
    unfold after at hi
    omega

theorem single_mem (b : Bool) (n : ℕ) (f : ℕ → ℕ) :
    marked b {n} f ∈ variants (fun _ => false) := by
  refine eventually_atTop.mpr ⟨after n, fun i hi => Bool.eq_false_iff.mpr fun hx => ?_⟩
  obtain ⟨m, hm, hnm, -⟩ := position hi hx
  exact hnm.ne' hm

/-- The chosen tiles work on the countable set and on any future points whose
supports lie almost inside the selected set of rows. -/
private theorem select {D : Set Bits} (hd : D.Countable)
    (h0 : variants (fun _ => false) ⊆ D) (U : Set Tile) (P : Set ℕ) (hp : P.Infinite) :
    ∃ A ⊆ P, A.Infinite ∧ (Catches U D →
      Selects U (D ∪ {x | ∃ b B f, (B \ A).Finite ∧ x = marked b B f})) := by
  by_cases hc : Catches U D
  swap
  · exact ⟨P, Subset.rfl, hp, fun h => (hc h).elim⟩
  obtain ⟨u, m, hu, he, hm⟩ := initial_selection hd
    (show Catches U (D ∪ variants (fun _ => false)) by rwa [union_eq_self_of_subset_right h0])
  choose g hg hgt using fun r => hp.exists_gt (max r (m (after r)))
  let r (i : ℕ) := g^[i] (Classical.choose hp.nonempty)
  have hs (i) : r (i + 1) = g (r i) := Function.iterate_succ_apply' _ _ _
  have hr : StrictMono r := strictMono_nat_of_lt_succ fun i => by
    rw [hs]
    exact (le_max_left _ _).trans_lt (hgt _)
  have ht : Tendsto (fun i => after (r i)) atTop atTop :=
    tendsto_atTop_mono (fun i => (after_gt (r i)).le) hr.tendsto_atTop
  refine ⟨range r, range_subset_iff.mpr ?_, infinite_range_of_injective hr.injective,
    fun _ => ⟨fun i => u (after (r i)), fun i => hu _, ?_⟩⟩
  · intro i
    cases i with
    | zero => exact Classical.choose_spec hp.nonempty
    | succ i => rw [hs]; exact hg _
  rintro y (hy | ⟨b, B, f, hf, rfl⟩)
  · exact ht.eventually (he y hy)
  obtain ⟨N, hN⟩ := hf.bddAbove
  filter_upwards [hr.tendsto_atTop.eventually (eventually_ge_atTop N)] with i hi
  apply hm
  intro j hj hj'
  apply Bool.eq_false_iff.mpr
  intro hx
  obtain ⟨n, hn, hni, hnj⟩ := position hj hx
  obtain ⟨k, rfl⟩ : n ∈ range r := by_contra fun h => hni.not_ge ((hN ⟨hn, h⟩).trans hi)
  have hk : i + 1 ≤ k := hr.lt_iff_lt.mp hni
  have hgt' : m (after (r i)) < r (i + 1) := by
    rw [hs]
    exact (le_max_right _ _).trans_lt (hgt _)
  exact (hnj.trans_lt hj').not_ge (hgt'.le.trans (hr.monotone hk))

/-- Under CH some γ-set realizes all pairs of prescribed patterns infinitely often. -/
theorem exists_marked (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ X : Set Bits, GerlitsNagy X ∧ variants (fun _ => false) ⊆ X ∧
      ∀ f : ℕ → ℕ, ∃ A : Set ℕ, A.Infinite ∧ ∀ b, marked b A f ∈ X := by
  obtain ⟨t, ht⟩ := GammaPair.enumerate ch
  let rows (a : OmegaOne) (A : Set ℕ) := range fun b => marked b A (t a).2.2
  let D (a : OmegaOne) (p : Iio a → Set ℕ) :=
    variants (fun _ => false) ∪ ⋃ i : Iio a, rows i.val (p i)
  let R (a : OmegaOne) (p : Iio a → Set ℕ) (A : Set ℕ) :=
    A.Infinite ∧ (∀ i, (A \ p i).Finite) ∧ (Catches (t a).2.1 (D a p) →
      Selects (t a).2.1 (D a p ∪ {x | ∃ b B f, (B \ A).Finite ∧ x = marked b B f}))
  have step (a : OmegaOne) (p : Iio a → Set ℕ)
      (h : ∀ i : Iio a, R i.val
        (fun j => p ⟨j.val, mem_Iio.mpr
          ((mem_Iio.mp j.property).trans (mem_Iio.mp i.property))⟩) (p i)) :
      ∃ A, R a p A := by
    have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
    have hd : (D a p).Countable :=
      (variants_countable _).union (countable_iUnion fun _ => countable_range _)
    obtain ⟨P, hp, hP⟩ := TowerRecursion.exists_pseudointersection p
      (fun i => (h i).1) fun i j => by
        rcases lt_trichotomy i.val j.val with h' | h' | h'
        · exact Or.inr ((h j).2.1 ⟨_, h'⟩)
        · rw [Subtype.ext h']
          simp
        · exact Or.inl ((h i).2.1 ⟨_, h'⟩)
    obtain ⟨A, hA, hi, hs⟩ := select hd subset_union_left (t a).2.1 P hp
    exact ⟨A, hi, fun i => (hP i).subset (sdiff_subset_sdiff_left hA), hs⟩
  obtain ⟨A, hA⟩ := TowerRecursion.exists_transfinite R step
  let X := variants (fun _ => false) ∪ ⋃ i, rows i (A i)
  refine ⟨X, gerlitsNagy_of_tiles ?_, subset_union_left, fun f => ?_⟩
  · intro U hc
    obtain ⟨a, he⟩ := ht (false, U, 0)
    have hu : (t a).2.1 = U := by rw [he]
    let p : Iio a → Set ℕ := fun j => A j.val
    have hd : D a p ⊆ X :=
      union_subset_union_right _
        (iUnion_subset fun i => subset_iUnion (fun j => rows j (A j)) i.val)
    have hc' : Catches (t a).2.1 (D a p) := by
      rw [hu]
      exact fun s hs hsD => hc s hs (hsD.trans hd)
    obtain ⟨u, hm, hcov⟩ := (hA a).2.2 hc'
    refine ⟨u, fun n => hu ▸ hm n, fun x hx => hcov x ?_⟩
    rcases hx with hx | hx
    · exact Or.inl (Or.inl hx)
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    rcases lt_trichotomy i a with h | rfl | h
    · exact Or.inl (Or.inr (mem_iUnion.mpr ⟨⟨i, h⟩, hi⟩))
    · obtain ⟨b, rfl⟩ := hi
      exact Or.inr ⟨b, A i, (t i).2.2, by simp, rfl⟩
    · obtain ⟨b, rfl⟩ := hi
      exact Or.inr ⟨b, A i, (t i).2.2, (hA i).2.1 ⟨a, h⟩, rfl⟩
  · obtain ⟨a, he⟩ := ht (false, ∅, f)
    exact ⟨A a, (hA a).1, fun b => Or.inr (mem_iUnion.mpr ⟨a, b, by rw [he]⟩)⟩

end

end TopologyByExample.OpenProblems.Resolved.MarkedGamma
