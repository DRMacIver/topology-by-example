/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1003.Covers
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Data.Nat.Pairing

/-!
# Covers by sequences of open rectangles

Bookkeeping for the planar null sets `IsNull2` of TBE-OP-1003. `RectCover N s` says that `N` is
covered by a sequence of open rectangles with ordered corners all of whose partial sums of areas
are at most `s`. The main facts are

* `rectCover_iUnion`: covers of countably many sets with summable bounds combine, through the
  pairing function `Nat.unpair`, into one cover of the union, bounded by the sum of the bounds;
* `rectCover_of_finite`: a finite doubly indexed family of rectangles is a cover;
* `isNull2_iUnion`: a countable union of null sets is null;
* `IsNull2.exists_frequently`: a null set is covered by one sequence of rectangles with summable
  areas such that each of its points lies in infinitely many of the rectangles.

All of this is the standard elementary measure theory of boxes, proved directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Finset

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1003

/-- `RectCover N s`: `N` is covered by open rectangles `(a n, b n) × (c n, d n)` with
`a n ≤ b n` and `c n ≤ d n`, all of whose partial sums of areas are at most `s`. -/
def RectCover (N : Set (ℝ × ℝ)) (s : ℝ) : Prop :=
  ∃ a b c d : ℕ → ℝ, (∀ n, a n ≤ b n ∧ c n ≤ d n) ∧
    N ⊆ ⋃ n, Ioo (a n) (b n) ×ˢ Ioo (c n) (d n) ∧
    ∀ k : ℕ, ∑ n ∈ range k, (b n - a n) * (d n - c n) ≤ s

/-- Covers pass to subsets and to larger bounds. -/
theorem RectCover.mono {N N' : Set (ℝ × ℝ)} {s s' : ℝ} (H : RectCover N s) (hN : N' ⊆ N)
    (hs : s ≤ s') : RectCover N' s' := by
  obtain ⟨a, b, c, d, hab, hcov, hsum⟩ := H
  exact ⟨a, b, c, d, hab, hN.trans hcov, fun k => (hsum k).trans hs⟩

/-- `IsNull2` in terms of `RectCover`. -/
theorem isNull2_iff_rectCover {N : Set (ℝ × ℝ)} : IsNull2 N ↔ ∀ ε : ℝ, 0 < ε → RectCover N ε := by
  constructor
  · intro H ε hε
    obtain ⟨a, b, c, d, hab, hcov, hsum⟩ := H ε hε
    exact ⟨a, b, c, d, hab, hcov, fun k => (hsum k).le⟩
  · intro H ε hε
    obtain ⟨a, b, c, d, hab, hcov, hsum⟩ := H (ε / 2) (by positivity)
    exact ⟨a, b, c, d, hab, hcov, fun k => (hsum k).trans_lt (by linarith)⟩

/-- Null sets pass to subsets. -/
theorem IsNull2.mono {N N' : Set (ℝ × ℝ)} (H : IsNull2 N) (hN : N' ⊆ N) : IsNull2 N' :=
  isNull2_iff_rectCover.2 fun ε hε => (isNull2_iff_rectCover.1 H ε hε).mono hN le_rfl

/-- Partial sums along the enumeration `Nat.unpair` of `ℕ × ℕ` are bounded by any bound for the
sums over finite subsets of `ℕ × ℕ`. -/
theorem sum_range_unpair_le (g : ℕ × ℕ → ℝ) {S : ℝ}
    (h : ∀ t : Finset (ℕ × ℕ), ∑ x ∈ t, g x ≤ S) (k : ℕ) :
    ∑ j ∈ range k, g (Nat.unpair j) ≤ S := by
  rw [← Finset.sum_image (g := Nat.unpair) (fun x _ y _ hxy => by
    simpa [Nat.pair_unpair] using congrArg (fun p : ℕ × ℕ => Nat.pair p.1 p.2) hxy)]
  exact h _

/-- A nonnegative double sequence whose rows have partial sums bounded by a summable sequence
`s` has all finite sums bounded by `∑' m, s m`. -/
theorem sum_finset_le_of_rows (g : ℕ × ℕ → ℝ) (hg : ∀ x, 0 ≤ g x) (s : ℕ → ℝ)
    (hs : Summable s) (hs0 : ∀ m, 0 ≤ s m) (hrow : ∀ m k, ∑ i ∈ range k, g (m, i) ≤ s m)
    (t : Finset (ℕ × ℕ)) : ∑ x ∈ t, g x ≤ ∑' m, s m := by
  set M := t.sup (fun x => max x.1 x.2) + 1
  have ht : t ⊆ range M ×ˢ range M := by
    intro x hx
    have hle : max x.1 x.2 ≤ t.sup (fun x => max x.1 x.2) :=
      Finset.le_sup (f := fun x => max x.1 x.2) hx
    simp only [Finset.mem_product, Finset.mem_range, M]
    omega
  calc ∑ x ∈ t, g x ≤ ∑ x ∈ range M ×ˢ range M, g x :=
        Finset.sum_le_sum_of_subset_of_nonneg ht fun x _ _ => hg x
    _ = ∑ m ∈ range M, ∑ i ∈ range M, g (m, i) := Finset.sum_product _ _ _
    _ ≤ ∑ m ∈ range M, s m := Finset.sum_le_sum fun m _ => hrow m M
    _ ≤ ∑' m, s m := hs.sum_le_tsum _ fun m _ => hs0 m

/-- Covers of countably many sets with summable bounds `s m` combine into a cover of the union
with bound `∑' m, s m`. -/
theorem rectCover_iUnion {N : ℕ → Set (ℝ × ℝ)} {s : ℕ → ℝ} (H : ∀ m, RectCover (N m) (s m))
    (hs : Summable s) (hs0 : ∀ m, 0 ≤ s m) : RectCover (⋃ m, N m) (∑' m, s m) := by
  choose a b c d hab hcov hsum using H
  refine ⟨fun j => a (Nat.unpair j).1 (Nat.unpair j).2,
    fun j => b (Nat.unpair j).1 (Nat.unpair j).2, fun j => c (Nat.unpair j).1 (Nat.unpair j).2,
    fun j => d (Nat.unpair j).1 (Nat.unpair j).2,
    fun j => hab _ _, ?_, fun k => ?_⟩
  · intro z hz
    obtain ⟨m, hm⟩ := mem_iUnion.1 hz
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov m hm)
    exact mem_iUnion.2 ⟨Nat.pair m i, by simpa [Nat.unpair_pair] using hi⟩
  · exact sum_range_unpair_le (fun x => (b x.1 x.2 - a x.1 x.2) * (d x.1 x.2 - c x.1 x.2))
      (sum_finset_le_of_rows _ (fun x => mul_nonneg (sub_nonneg.2 (hab x.1 x.2).1)
        (sub_nonneg.2 (hab x.1 x.2).2)) s hs hs0 (fun m k => hsum m k)) k

/-- A finite doubly indexed family of rectangles `(i, k)`, `i < H`, `k < L`, with ordered
corners, is a cover of any set it covers, with bound the total area. -/
theorem rectCover_of_finite {N : Set (ℝ × ℝ)} {H L : ℕ} {A B C D : ℕ → ℕ → ℝ} {s : ℝ}
    (hAB : ∀ i k, A i k ≤ B i k ∧ C i k ≤ D i k)
    (hcov : ∀ z ∈ N, ∃ i < H, ∃ k < L, z ∈ Ioo (A i k) (B i k) ×ˢ Ioo (C i k) (D i k))
    (hsum : ∑ i ∈ range H, ∑ k ∈ range L, (B i k - A i k) * (D i k - C i k) ≤ s) :
    RectCover N s := by
  classical
  let P : ℕ × ℕ → Prop := fun x => x.1 < H ∧ x.2 < L
  let pick : (ℕ → ℕ → ℝ) → ℕ → ℝ := fun F j =>
    if P (Nat.unpair j) then F (Nat.unpair j).1 (Nat.unpair j).2 else 0
  refine ⟨pick A, pick B, pick C, pick D, fun j => ?_, ?_, fun k => ?_⟩
  · simp only [pick]; split_ifs
    · exact hAB _ _
    · exact ⟨le_rfl, le_rfl⟩
  · intro z hz
    obtain ⟨i, hi, k, hk, hz⟩ := hcov z hz
    refine mem_iUnion.2 ⟨Nat.pair i k, ?_⟩
    have hP : P (i, k) := ⟨hi, hk⟩
    simpa [pick, hP, Nat.unpair_pair] using hz
  · let g : ℕ × ℕ → ℝ := fun x =>
      if P x then (B x.1 x.2 - A x.1 x.2) * (D x.1 x.2 - C x.1 x.2) else 0
    have hg0 : ∀ x, 0 ≤ g x := fun x => by
      simp only [g]; split_ifs
      · exact mul_nonneg (sub_nonneg.2 (hAB _ _).1) (sub_nonneg.2 (hAB _ _).2)
      · exact le_rfl
    have hterm : ∀ j, (pick B j - pick A j) * (pick D j - pick C j) = g (Nat.unpair j) := by
      intro j; simp only [pick, g]; split_ifs <;> ring
    simp only [hterm]
    refine sum_range_unpair_le g (fun t => ?_) k
    have hfin : ∑ x ∈ range H ×ˢ range L, g x ≤ s := by
      rw [Finset.sum_product]
      refine le_trans (le_of_eq ?_) hsum
      refine Finset.sum_congr rfl fun i hi => Finset.sum_congr rfl fun k hk => ?_
      simp [g, P, Finset.mem_range.1 hi, Finset.mem_range.1 hk]
    calc ∑ x ∈ t, g x = ∑ x ∈ t.filter P, g x := by
          rw [Finset.sum_filter]; exact Finset.sum_congr rfl fun x _ => by
            simp only [g]; split_ifs <;> rfl
      _ ≤ ∑ x ∈ range H ×ˢ range L, g x := by
          refine Finset.sum_le_sum_of_subset_of_nonneg (fun x hx => ?_) fun x _ _ => hg0 x
          obtain ⟨-, h1, h2⟩ := Finset.mem_filter.1 hx
          exact Finset.mem_product.2 ⟨Finset.mem_range.2 h1, Finset.mem_range.2 h2⟩
      _ ≤ s := hfin

/-- A countable union of planar null sets is null. -/
theorem isNull2_iUnion {S : ℕ → Set (ℝ × ℝ)} (H : ∀ m, IsNull2 (S m)) : IsNull2 (⋃ m, S m) := by
  refine isNull2_iff_rectCover.2 fun ε hε => ?_
  have hsum : Summable fun m : ℕ => ε / 4 * (1 / 2 : ℝ) ^ m :=
    (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
  have htsum : ∑' m : ℕ, ε / 4 * (1 / 2 : ℝ) ^ m = ε / 2 := by
    rw [tsum_mul_left, tsum_geometric_of_lt_one (by norm_num) (by norm_num)]; ring
  have := rectCover_iUnion (s := fun m : ℕ => ε / 4 * (1 / 2 : ℝ) ^ m)
    (fun m => isNull2_iff_rectCover.1 (H m) _ (by positivity)) hsum (fun m => by positivity)
  exact this.mono subset_rfl (by rw [htsum]; linarith)

/-- A null set is covered by a single sequence of open rectangles with ordered corners and
summable areas such that every point of the set lies in rectangles of arbitrarily large
index. -/
theorem IsNull2.exists_frequently {N : Set (ℝ × ℝ)} (H : IsNull2 N) :
    ∃ a b c d : ℕ → ℝ, (∀ n, a n ≤ b n ∧ c n ≤ d n) ∧
      Summable (fun n => (b n - a n) * (d n - c n)) ∧
      ∀ t ∈ N, ∀ J : ℕ, ∃ j ≥ J, t ∈ Ioo (a j) (b j) ×ˢ Ioo (c j) (d j) := by
  have H' := fun m : ℕ => isNull2_iff_rectCover.1 H ((1 / 2 : ℝ) ^ m) (by positivity)
  choose a b c d hab hcov hsum using H'
  have hgeo : Summable fun m : ℕ => (1 / 2 : ℝ) ^ m :=
    summable_geometric_of_lt_one (by norm_num) (by norm_num)
  refine ⟨fun j => a (Nat.unpair j).1 (Nat.unpair j).2,
    fun j => b (Nat.unpair j).1 (Nat.unpair j).2, fun j => c (Nat.unpair j).1 (Nat.unpair j).2,
    fun j => d (Nat.unpair j).1 (Nat.unpair j).2,
    fun j => hab _ _, ?_, fun t ht J => ?_⟩
  · refine summable_of_sum_range_le (c := ∑' m : ℕ, (1 / 2 : ℝ) ^ m)
      (fun j => mul_nonneg (sub_nonneg.2 (hab _ _).1) (sub_nonneg.2 (hab _ _).2)) fun k => ?_
    exact sum_range_unpair_le (fun x => (b x.1 x.2 - a x.1 x.2) * (d x.1 x.2 - c x.1 x.2))
      (sum_finset_le_of_rows _ (fun x => mul_nonneg (sub_nonneg.2 (hab x.1 x.2).1)
        (sub_nonneg.2 (hab x.1 x.2).2)) _ hgeo (fun m => by positivity)
        (fun m k => hsum m k)) k
  · obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov J ht)
    exact ⟨Nat.pair J i, Nat.left_le_pair J i, by simpa [Nat.unpair_pair] using hi⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1003
