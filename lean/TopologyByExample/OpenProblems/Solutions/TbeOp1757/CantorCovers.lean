/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.Solutions.TbeOp1003.NullAdditive

/-!
# Covers of subsets of the Cantor space by cylinders

Bookkeeping for the Haar null sets `IsCantorNull` of `{0, 1}^ℕ` used in the catalogue statement
`TopologyByExample.OpenProblems.Opit2Ch01To17.TsabanNullAdditiveRealToCantor` (TBE-OP-1757).
A cylinder `cyl s v` is the set of sequences agreeing with `v` on the finite set `s`; it has
measure `2⁻ᶜᵃʳᵈ ˢ`. `CylCover N r` says that `N` is covered by a sequence of cylinders all of
whose partial sums of measures are at most `r`. We prove

* `cylCover_iUnion` and `isCantorNull_iUnion`: countable unions;
* `IsCantorNull.exists_frequently`: a null set is covered by one sequence of cylinders with
  summable measures, each of its points lying in cylinders of arbitrarily large index;
* `isCantorNull_of_frequently`: a set lying in infinitely many of the sets `W n`, where `W n` is
  covered by finitely many cylinders of total measure at most `2⁻ⁿ`, is null.

This is the standard elementary measure theory of cylinders, proved directly, in parallel with
the file `Boxes` of the TBE-OP-1003 machinery (whose two generic summation lemmas we reuse).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Finset
open TopologyByExample.OpenProblems.Opit2Ch01To17
open TopologyByExample.OpenProblems.Solutions.TbeOp1003 (sum_range_unpair_le
  sum_finset_le_of_rows)

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1757

/-- The cylinder of sequences agreeing with `v` on the finite set `s`. -/
def cyl (s : Finset ℕ) (v : ℕ → Bool) : Set (ℕ → Bool) := {x | ∀ i ∈ s, x i = v i}

/-- `CylCover N r`: `N` is covered by cylinders `cyl (s n) (v n)` all of whose partial sums of
measures `2⁻ᶜᵃʳᵈ ˢ ⁿ` are at most `r`. -/
def CylCover (N : Set (ℕ → Bool)) (r : ℝ) : Prop :=
  ∃ (s : ℕ → Finset ℕ) (v : ℕ → ℕ → Bool), N ⊆ ⋃ n, cyl (s n) (v n) ∧
    ∀ k : ℕ, ∑ n ∈ range k, (1 / 2 : ℝ) ^ (s n).card ≤ r

/-- Covers pass to subsets and to larger bounds. -/
theorem CylCover.mono {N N' : Set (ℕ → Bool)} {r r' : ℝ} (H : CylCover N r) (hN : N' ⊆ N)
    (hr : r ≤ r') : CylCover N' r' := by
  obtain ⟨s, v, hcov, hsum⟩ := H
  exact ⟨s, v, hN.trans hcov, fun k => (hsum k).trans hr⟩

/-- `IsCantorNull` in terms of `CylCover`. -/
theorem isCantorNull_iff_cylCover {N : Set (ℕ → Bool)} :
    IsCantorNull N ↔ ∀ ε : ℝ, 0 < ε → CylCover N ε := by
  constructor
  · intro H ε hε
    obtain ⟨s, v, hcov, hsum⟩ := H ε hε
    exact ⟨s, v, hcov, fun k => (hsum k).le⟩
  · intro H ε hε
    obtain ⟨s, v, hcov, hsum⟩ := H (ε / 2) (by positivity)
    exact ⟨s, v, hcov, fun k => (hsum k).trans_lt (by linarith)⟩

/-- Null sets pass to subsets. -/
theorem IsCantorNull.mono {N N' : Set (ℕ → Bool)} (H : IsCantorNull N) (hN : N' ⊆ N) :
    IsCantorNull N' :=
  isCantorNull_iff_cylCover.2 fun ε hε => (isCantorNull_iff_cylCover.1 H ε hε).mono hN le_rfl

/-- Covers of countably many sets with summable bounds `r m` combine into a cover of the union
with bound `∑' m, r m`. -/
theorem cylCover_iUnion {N : ℕ → Set (ℕ → Bool)} {r : ℕ → ℝ} (H : ∀ m, CylCover (N m) (r m))
    (hr : Summable r) (hr0 : ∀ m, 0 ≤ r m) : CylCover (⋃ m, N m) (∑' m, r m) := by
  choose s v hcov hsum using H
  refine ⟨fun j => s (Nat.unpair j).1 (Nat.unpair j).2, fun j => v (Nat.unpair j).1
    (Nat.unpair j).2, ?_, fun k => ?_⟩
  · intro z hz
    obtain ⟨m, hm⟩ := mem_iUnion.1 hz
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov m hm)
    exact mem_iUnion.2 ⟨Nat.pair m i, by simpa [Nat.unpair_pair] using hi⟩
  · exact sum_range_unpair_le (fun x => (1 / 2 : ℝ) ^ (s x.1 x.2).card)
      (sum_finset_le_of_rows _ (fun x => by positivity) r hr hr0 (fun m k => hsum m k)) k

/-- A countable union of null subsets of the Cantor space is null. -/
theorem isCantorNull_iUnion {S : ℕ → Set (ℕ → Bool)} (H : ∀ m, IsCantorNull (S m)) :
    IsCantorNull (⋃ m, S m) := by
  refine isCantorNull_iff_cylCover.2 fun ε hε => ?_
  have hsum : Summable fun m : ℕ => ε / 4 * (1 / 2 : ℝ) ^ m :=
    (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
  have htsum : ∑' m : ℕ, ε / 4 * (1 / 2 : ℝ) ^ m = ε / 2 := by
    rw [tsum_mul_left, tsum_geometric_of_lt_one (by norm_num) (by norm_num)]; ring
  have := cylCover_iUnion (r := fun m : ℕ => ε / 4 * (1 / 2 : ℝ) ^ m)
    (fun m => isCantorNull_iff_cylCover.1 (H m) _ (by positivity)) hsum (fun m => by positivity)
  exact this.mono subset_rfl (by rw [htsum]; linarith)

/-- A null subset of the Cantor space is covered by a single sequence of cylinders with summable
measures such that every point of the set lies in cylinders of arbitrarily large index. -/
theorem IsCantorNull.exists_frequently {N : Set (ℕ → Bool)} (H : IsCantorNull N) :
    ∃ (s : ℕ → Finset ℕ) (v : ℕ → ℕ → Bool), Summable (fun n => (1 / 2 : ℝ) ^ (s n).card) ∧
      ∀ t ∈ N, ∀ J : ℕ, ∃ j ≥ J, t ∈ cyl (s j) (v j) := by
  have H' := fun m : ℕ => isCantorNull_iff_cylCover.1 H ((1 / 2 : ℝ) ^ m) (by positivity)
  choose s v hcov hsum using H'
  have hgeo : Summable fun m : ℕ => (1 / 2 : ℝ) ^ m :=
    summable_geometric_of_lt_one (by norm_num) (by norm_num)
  refine ⟨fun j => s (Nat.unpair j).1 (Nat.unpair j).2, fun j => v (Nat.unpair j).1
    (Nat.unpair j).2, ?_, fun t ht J => ?_⟩
  · refine summable_of_sum_range_le (c := ∑' m : ℕ, (1 / 2 : ℝ) ^ m)
      (fun j => by positivity) fun k => ?_
    exact sum_range_unpair_le (fun x => (1 / 2 : ℝ) ^ (s x.1 x.2).card)
      (sum_finset_le_of_rows _ (fun x => by positivity) _ hgeo (fun m => by positivity)
        (fun m k => hsum m k)) k
  · obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov J ht)
    exact ⟨Nat.pair J i, Nat.left_le_pair J i, by simpa [Nat.unpair_pair] using hi⟩

/-- Splitting a sum of an `if` at a threshold `M`. -/
theorem sum_range_ite_le (a b : ℕ → ℝ) (ha : ∀ i, 0 ≤ a i) (hb : ∀ i, 0 ≤ b i) (M k : ℕ) :
    ∑ i ∈ range k, (if i < M then a i else b i) ≤
      ∑ i ∈ range M, a i + ∑ i ∈ range k, b i := by
  rw [Finset.sum_ite]
  gcongr ?_ + ?_
  · refine Finset.sum_le_sum_of_subset_of_nonneg (fun i hi => ?_) fun i _ _ => ha i
    simp only [Finset.mem_filter, Finset.mem_range] at hi ⊢
    exact hi.2
  · exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _)
      fun i _ _ => hb i

/-- The padding sum `∑_{i<k} 2^-(n+i+1) ≤ 2⁻ⁿ`. -/
theorem sum_range_pow_succ_le (n k : ℕ) :
    ∑ i ∈ range k, (1 / 2 : ℝ) ^ (n + i + 1) ≤ (1 / 2 : ℝ) ^ n := by
  have h : ∑ i ∈ range k, (1 / 2 : ℝ) ^ (n + i + 1) =
      (1 / 2 : ℝ) ^ (n + 1) * ∑ i ∈ range k, (1 / 2 : ℝ) ^ i := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [← pow_add]; congr 1; omega
  rw [h]
  calc (1 / 2 : ℝ) ^ (n + 1) * ∑ i ∈ range k, (1 / 2 : ℝ) ^ i ≤ (1 / 2 : ℝ) ^ (n + 1) * 2 :=
        by gcongr; exact sum_geometric_two_le k
    _ = (1 / 2 : ℝ) ^ n := by rw [pow_succ]; ring

/-- **Borel–Cantelli for cylinders.** If each `W n` is covered by the finitely many cylinders
`cyl (s n i) (v n i)`, `i < M n`, of total measure at most `2⁻ⁿ`, then every set lying, for every
`n₀`, in some `W n` with `n ≥ n₀` is null. -/
theorem isCantorNull_of_frequently {S : Set (ℕ → Bool)} {W : ℕ → Set (ℕ → Bool)} (M : ℕ → ℕ)
    (s : ℕ → ℕ → Finset ℕ) (v : ℕ → ℕ → ℕ → Bool)
    (hW : ∀ n, W n ⊆ ⋃ i ∈ range (M n), cyl (s n i) (v n i))
    (hM : ∀ n, ∑ i ∈ range (M n), (1 / 2 : ℝ) ^ (s n i).card ≤ (1 / 2 : ℝ) ^ n)
    (hS : ∀ z ∈ S, ∀ n₀, ∃ n ≥ n₀, z ∈ W n) : IsCantorNull S := by
  classical
  refine isCantorNull_iff_cylCover.2 fun δ hδ => ?_
  obtain ⟨n₀, hn₀⟩ := exists_pow_lt_of_lt_one (by positivity : 0 < δ / 4)
    (by norm_num : (1 / 2 : ℝ) < 1)
  -- row `m` lists the cylinders of `W (n₀ + m)`, padded by small cylinders
  let s' : ℕ → ℕ → Finset ℕ := fun m i =>
    if i < M (n₀ + m) then s (n₀ + m) i else range (n₀ + m + i + 1)
  let v' : ℕ → ℕ → ℕ → Bool := fun m i => if i < M (n₀ + m) then v (n₀ + m) i else fun _ => false
  have hrow : ∀ m, CylCover (W (n₀ + m)) (2 * (1 / 2 : ℝ) ^ (n₀ + m)) := by
    intro m
    refine ⟨s' m, v' m, fun z hz => ?_, fun k => ?_⟩
    · obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.1 (hW _ hz)
      have hi' : i < M (n₀ + m) := Finset.mem_range.1 hi
      exact mem_iUnion.2 ⟨i, by simpa [s', v', hi'] using hzi⟩
    · have hk : ∑ i ∈ range k, (1 / 2 : ℝ) ^ (s' m i).card = ∑ i ∈ range k,
          (if i < M (n₀ + m) then (1 / 2 : ℝ) ^ (s (n₀ + m) i).card
            else (1 / 2 : ℝ) ^ (n₀ + m + i + 1)) := by
        refine Finset.sum_congr rfl fun i _ => ?_
        by_cases hi : i < M (n₀ + m) <;> simp [s', hi]
      rw [hk]
      refine (sum_range_ite_le _ _ (fun _ => by positivity) (fun _ => by positivity) _ _).trans ?_
      have := sum_range_pow_succ_le (n₀ + m) k
      linarith [hM (n₀ + m)]
  have hsum : Summable fun m : ℕ => 2 * (1 / 2 : ℝ) ^ (n₀ + m) := by
    simp_rw [pow_add]
    exact ((summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _).mul_left _
  have htsum : ∑' m : ℕ, 2 * (1 / 2 : ℝ) ^ (n₀ + m) = 4 * (1 / 2 : ℝ) ^ n₀ := by
    simp_rw [pow_add]
    rw [tsum_mul_left, tsum_mul_left, tsum_geometric_of_lt_one (by norm_num) (by norm_num)]
    ring
  refine (cylCover_iUnion hrow hsum (fun m => by positivity)).mono (fun z hz => ?_)
    (by rw [htsum]; linarith)
  obtain ⟨n, hn, hzn⟩ := hS z hz n₀
  exact mem_iUnion.2 ⟨n - n₀, by rwa [Nat.add_sub_cancel' hn]⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1757
