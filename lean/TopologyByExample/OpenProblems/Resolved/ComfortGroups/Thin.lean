/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ComfortGroups.Tests
import Mathlib.Order.Interval.Finset.Nat

/-!
# Selective diagonalization of binary tests

Given a sequence of functionals, choose nested sets witnessing the vanishing
conditions. From each set take a change point, and thin these choices so
that their unit codes all tend to one bit. Selectivity makes the unit codes
of earlier choices have that exact value at any later selected index.
There the front of a test is evaluated by a multiple of its partial sum,
while the tail belongs to the vanishing subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.ComfortGroups

open Set Filter Topology

open UltrafilterProperties

variable {p : BetaNatRemainder} {x : ℕ → Point}

private theorem descending (hx : ∀ n, Good p (x n)) {C : Set ℕ} (hc : C.Infinite) :
    ∃ D : ℕ → Set ℕ, Antitone D ∧ ∀ n, D n ⊆ C ∧ (D n).Infinite ∧ Vanishes p (x n) (D n) := by
  let T := {D : Set ℕ // D.Infinite}
  have he (n : ℕ) (D : T) : ∃ E : T, E.val ⊆ D.val ∧ Vanishes p (x n) E.val := by
    obtain ⟨E, hs, hi, hv⟩ := (hx n).2 D.val D.property
    exact ⟨⟨E, hi⟩, hs, hv⟩
  choose g hs hv using he
  let D : ℕ → T := Nat.rec ⟨C, hc⟩ g
  have hd : Antitone (fun n ↦ (D n).val) :=
    antitone_nat_of_succ_le fun n ↦ hs n (D n)
  exact ⟨fun n ↦ (D (n + 1)).val, fun _ _ h ↦ hd (Nat.succ_le_succ h),
    fun n ↦ ⟨hd (Nat.zero_le (n + 1)), (D (n + 1)).property, hv n (D n)⟩⟩

private theorem many (p : BetaNatRemainder) {S : Set ℕ} (hs : S ∈ p.val) :
    S.Infinite := fun hf ↦ Ultrafilter.compl_mem_iff_notMem.mp
      (p.property hf.compl_mem_cofinite) hs

/-- The selected cuts determine both the front and the tail at sufficiently many indices. -/
private theorem diagonal (hp : IsSelective p.val) {D : ℕ → Set ℕ} (hd : Antitone D)
    (hi : ∀ n, (D n).Infinite) (x : ℕ → Point) :
    ∃ E ⊆ D 0, E.Infinite ∧ ∃ b : Bit, ∀ᶠ n in (p.val : Filter ℕ),
      (∀ i ∈ E, i ≤ n → x n (unit i) = b) ∧ (∀ i ∈ E, n < i → i ∈ D n) := by
  choose d hm hlt using fun n ↦ (hi n).exists_gt n
  choose c hc using fun m ↦ exists_constant_member (U := p.val) (fun n ↦ x n (unit (d m)))
  obtain ⟨b, hb⟩ := exists_constant_member (U := p.val) c
  choose k hk hmk using fun m ↦ (many p hb).exists_gt m
  let j (m : ℕ) := d (k m)
  have hj (m) : m < j m := (hmk m).trans (hlt _)
  let A (m : ℕ) := {n | j m < n ∧ x n (unit (j m)) = b}
  have ha (m) : A m ∈ p.val := by
    have hh : c (k m) = b := hk m
    have hu : {n | j m < n} ∈ p.val :=
      p.property (mem_cofinite.mpr (show (Ioi (j m))ᶜ.Finite by
        rw [compl_Ioi]
        exact finite_Iic _))
    exact inter_mem hu (hh ▸ hc (k m))
  obtain ⟨S, hs, hS⟩ := hp.diagonalSelection A ha
  refine ⟨j '' S, ?_, ?_, b, ?_⟩
  · rintro _ ⟨m, _, rfl⟩
    exact hd (Nat.zero_le _) (hm _)
  · refine infinite_of_forall_exists_gt fun r ↦ ?_
    obtain ⟨m, h, hr⟩ := (many p hs).exists_gt r
    exact ⟨j m, mem_image_of_mem _ h, hr.trans (hj m)⟩
  · filter_upwards [hs] with n hn
    constructor
    · rintro _ ⟨m, h, rfl⟩ hmn
      exact (hS m h n hn ((hj m).trans_le hmn)).2
    · rintro _ ⟨m, h, rfl⟩ hnm
      have hle : n ≤ m := le_of_not_gt fun hmn ↦ hnm.asymm (hS m h n hn hmn).1
      exact hd (hle.trans (hmk m).le) (hm _)

private theorem apply_tail {y : Point} (hy : Linear y) {D : Set ℕ} (hv : Vanishes p y D)
    {n : ℕ} {f : Code} (hf : ∀ i, f i ≠ 0 → n < i → i ∈ D)
    (h0 : read n f = 0) (h : ∀ᶠ k in (p.val : Filter ℕ), read k f = 0) :
    y f = y (front n f) := by
  have ht : On D (f - front n f) := by
    intro i hi
    by_cases hn : i ≤ n
    · simp [front, hn] at hi
    exact hf i (by simpa [front, hn] using hi) (not_le.mp hn)
  have hz : y (f - front n f) = 0 := by
    apply hv _ ht
    have hlarge : Ici n ∈ p.val := p.property (mem_cofinite.mpr (by
      rw [compl_Ici]
      exact finite_Iio n))
    filter_upwards [h, hlarge] with k hk hnk
    have hh : read k (f - front n f) = read k f - read k (front n f) := by
      simp only [read, Pi.sub_apply, Finset.sum_sub_distrib]
    rw [hh, hk, read_front hnk, h0, sub_zero]
  calc
    _ = y (f - front n f + front n f) := by rw [sub_add_cancel]
    _ = _ := by rw [hy.2.1, hz, zero_add]

/-- Pointwise ultrafilter limits of the tests again satisfy the vanishing property. -/
theorem good_limit (hp : IsSelective p.val) (hx : ∀ n, Good p (x n))
    {y : Point} (hy : ∀ f, ∀ᶠ n in (p.val : Filter ℕ), x n f = y f) : Good p y := by
  constructor
  · refine ⟨?_, fun f g ↦ ?_, fun b f ↦ ?_⟩
    · obtain ⟨n, hn⟩ := (hy 0).exists
      exact hn.symm.trans (hx n).1.1
    · obtain ⟨n, h, hf, hg⟩ := ((hy (f + g)).and ((hy f).and (hy g))).exists
      rw [← h, ← hf, ← hg]
      exact (hx n).1.2.1 f g
    · obtain ⟨n, h, hf⟩ := ((hy (b • f)).and (hy f)).exists
      rw [← h, ← hf]
      exact (hx n).1.2.2 b f
  intro C hc
  obtain ⟨D, hd, hD⟩ := descending hx hc
  obtain ⟨E, hes, hei, b, he⟩ := diagonal hp hd (fun n ↦ (hD n).2.1) x
  refine ⟨E, hes.trans (hD 0).1, hei, fun f hf h ↦ ?_⟩
  obtain ⟨n, hn, h0, hfront, htail⟩ := ((hy f).and (h.and he)).exists
  rw [← hn, apply_tail (hx n).1 (hD n).2.2 (fun i hi ↦ htail i (hf i hi)) h0 h,
    map_front (hx n).1 (b := b) (fun i hle hi ↦ hfront i (hf i hi) hle), h0, zero_mul]

end TopologyByExample.OpenProblems.Resolved.ComfortGroups
