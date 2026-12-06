/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.14: the increasing enumerations of an ultrafilter

The item concerns the family of increasing enumerations `f_x`, for `x` ranging over the members of an
ultrafilter `U` on `ω`. Part (a) says that for a free ultrafilter this family is unbounded (no single
function eventually dominates all of its members). Part (b) says that for a Q-point this family is
dominating (every function is eventually dominated by one of its members). Both are stated for the
glossary predicates `IsFreeUltrafilter`, `IsQPointUltrafilter`, `IsUnboundedFamily` and `IsDominatingFamily`,
with the family written as `incEnum '' {x | x ∈ U}`. Freeness is part of each hypothesis, so every member
`x` of `U` is infinite and `incEnum x` is the book's `f_x`; no separate infiniteness hypothesis is stated.
The preamble's "free family `U ⊆ [ω]^ω`" is carried by these hypotheses. No claim of the item is deferred.

The proofs cut `ω` into consecutive finite blocks at cut points that grow faster than the given function.
In part (a) the two complementary unions of alternate blocks are the sets whose enumerations escape the
function; a counting bound on the members below each cut point gives the escape. In part (b) the blocks
form a partition into finite pieces, and the Q-point property yields a member of `U` meeting each piece in
at most one point, which forces the enumeration of that member above the cut points.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-! ### Counting and enumerations -/

/-- If every member of `p` below `M` lies below `N`, then `p` has at most `N` members below `M`. -/
private lemma count_le_of_forall_lt {p : ℕ → Prop} [DecidablePred p] {M N : ℕ}
    (h : ∀ n, n < M → p n → n < N) : Nat.count p M ≤ N := by
  rw [Nat.count_eq_card_filter_range]
  refine le_trans (Finset.card_le_card ?_) (Finset.card_range N).le
  intro n hn
  simp only [Finset.mem_filter, Finset.mem_range] at hn ⊢
  exact h n hn.1 hn.2

open scoped Classical in
/-- An infinite set `z` has its `j`-th element at least `M` as soon as at most `j` of its members lie below
`M`. -/
private lemma le_incEnum_of_count {z : Set ℕ} (hz : z.Infinite) (M j : ℕ)
    (h : Nat.count (· ∈ z) M ≤ j) : M ≤ incEnum z j := by
  by_contra hlt
  rw [not_le] at hlt
  have hmem : incEnum z j ∈ z := Nat.nth_mem_of_infinite (p := fun x => x ∈ z) hz j
  have hcount : Nat.count (· ∈ z) (incEnum z j) = j := Nat.count_nth_of_infinite (p := fun x => x ∈ z) hz j
  have h1 : Nat.count (· ∈ z) (incEnum z j + 1) = j + 1 := by
    rw [Nat.count_succ, hcount]
    simp [hmem]
  have h2 : Nat.count (· ∈ z) (incEnum z j + 1) ≤ Nat.count (· ∈ z) M :=
    Nat.count_monotone (p := fun x => x ∈ z) (Nat.succ_le_of_lt hlt)
  omega

/-- Membership of an infinite set in a free ultrafilter. -/
private lemma infinite_of_free {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U) {z : Set ℕ} (hz : z ∈ U) :
    z.Infinite :=
  ((isFreeFilter_iff (U : Filter ℕ)).1 hU).1 z hz

/-! ### Part (a): the cut points and the two complementary block unions -/

/-- The cut points of part (a): `blk f 0 = 0` and `blk f (k + 1) = blk f k + f (blk f k) + 1`. The extra `+ 1`
makes the cut points strictly increasing, so every block is nonempty. -/
private def blk (f : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | k + 1 => blk f k + f (blk f k) + 1

private lemma blk_succ (f : ℕ → ℕ) (k : ℕ) : blk f (k + 1) = blk f k + f (blk f k) + 1 := rfl

private lemma blk_strictMono (f : ℕ → ℕ) : StrictMono (blk f) :=
  strictMono_nat_of_lt_succ fun k => by rw [blk_succ]; omega

/-- Two blocks with distinct indices are disjoint. -/
private lemma not_mem_both_blocks (f : ℕ → ℕ) {k k' n : ℕ} (hne : k' ≠ k)
    (h1 : blk f k' ≤ n) (h2 : n < blk f (k' + 1)) (h3 : blk f k ≤ n) (h4 : n < blk f (k + 1)) :
    False := by
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have := (blk_strictMono f).monotone (show k' + 1 ≤ k by omega)
    omega
  · have := (blk_strictMono f).monotone (show k + 1 ≤ k' by omega)
    omega

/-- The union of the blocks with even index. -/
private def evenBlocks (f : ℕ → ℕ) : Set ℕ :=
  {n | ∃ k, Even k ∧ blk f k ≤ n ∧ n < blk f (k + 1)}

private lemma mem_evenBlocks_of_even (f : ℕ → ℕ) {k : ℕ} (hk : Even k) {n : ℕ}
    (h1 : blk f k ≤ n) (h2 : n < blk f (k + 1)) : n ∈ evenBlocks f :=
  ⟨k, hk, h1, h2⟩

private lemma not_mem_evenBlocks_of_odd (f : ℕ → ℕ) {k : ℕ} (hk : ¬ Even k) {n : ℕ}
    (h1 : blk f k ≤ n) (h2 : n < blk f (k + 1)) : n ∉ evenBlocks f := by
  rintro ⟨k', hk', h1', h2'⟩
  exact not_mem_both_blocks f (fun h => hk (by rw [← h]; exact hk')) h1' h2' h1 h2

open scoped Classical in
/-- A block of cut points omitted by an infinite set `z` forces `f (blk f k) < incEnum z (blk f k)`. -/
private lemma lt_incEnum_of_block_missed (f : ℕ → ℕ) {z : Set ℕ} (hz : z.Infinite) (k : ℕ)
    (hk : ∀ n, blk f k ≤ n → n < blk f (k + 1) → n ∉ z) :
    f (blk f k) < incEnum z (blk f k) := by
  have hc : Nat.count (· ∈ z) (blk f (k + 1)) ≤ blk f k :=
    count_le_of_forall_lt fun n hn hnz => by
      by_contra hcon
      exact hk n (not_lt.1 hcon) hn hnz
  have := le_incEnum_of_count hz (blk f (k + 1)) (blk f k) hc
  rw [blk_succ] at this
  omega

/-- Halbeisen 11.14 (a). If `U` is a free ultrafilter on `ω`, then the family `{f_x : x ∈ U}` of increasing
enumerations of its members is unbounded in `ω^ω`. -/
theorem incEnum_unbounded_of_free_ultrafilter (U : Ultrafilter ℕ) (hU : IsFreeUltrafilter U) :
    IsUnboundedFamily (incEnum '' {x : Set ℕ | x ∈ U}) := by
  intro f
  classical
  have key : ∃ z ∈ U, ∀ N, ∃ k, N ≤ k ∧ ∀ n, blk f k ≤ n → n < blk f (k + 1) → n ∉ z := by
    rcases U.mem_or_compl_mem (evenBlocks f) with h | h
    · refine ⟨evenBlocks f, h, fun N => ⟨2 * N + 1, by omega, ?_⟩⟩
      have hodd : ¬ Even (2 * N + 1) := by
        rw [Nat.even_add_one, not_not]
        exact even_two_mul N
      intro n h1 h2
      exact not_mem_evenBlocks_of_odd f hodd h1 h2
    · refine ⟨(evenBlocks f)ᶜ, h, fun N => ⟨2 * N, by omega, ?_⟩⟩
      intro n h1 h2 hn
      exact absurd (mem_evenBlocks_of_even f (even_two_mul N) h1 h2) hn
  obtain ⟨z, hzU, hz⟩ := key
  refine ⟨incEnum z, ⟨z, hzU, rfl⟩, ?_⟩
  rintro ⟨N₀, hN₀⟩
  obtain ⟨k, hk, hmiss⟩ := hz N₀
  have hlt := lt_incEnum_of_block_missed f (infinite_of_free hU hzU) k hmiss
  have hle : N₀ ≤ blk f k := le_trans hk ((blk_strictMono f).id_le k)
  have := hN₀ (blk f k) hle
  omega

/-! ### Part (b): a partition into finite intervals -/

/-- The majorant of part (b): `Fsum f n = ∑_{i ≤ n+1} (f i + 1)`. It is strictly increasing and exceeds `f (n + 1)`. -/
private def Fsum (f : ℕ → ℕ) (n : ℕ) : ℕ := ∑ i ∈ Finset.range (n + 2), (f i + 1)

private lemma Fsum_succ (f : ℕ → ℕ) (n : ℕ) : Fsum f (n + 1) = Fsum f n + (f (n + 2) + 1) := by
  unfold Fsum
  rw [show n + 1 + 2 = (n + 2) + 1 by omega, Finset.sum_range_succ]

private lemma succ_lt_Fsum (f : ℕ → ℕ) (n : ℕ) : f (n + 1) < Fsum f n := by
  have h : f (n + 1) + 1 ≤ Fsum f n :=
    Finset.single_le_sum (f := fun i => f i + 1) (fun i _ => Nat.zero_le _)
      (Finset.mem_range.2 (show n + 1 < n + 2 by omega))
  omega

/-- The cut points of part (b): `bdry f 0 = 0` and `bdry f (m + 1) = Fsum f m + 1`. -/
private def bdry (f : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | m + 1 => Fsum f m + 1

private lemma bdry_strictMono (f : ℕ → ℕ) : StrictMono (bdry f) := by
  refine strictMono_nat_of_lt_succ fun m => ?_
  cases m with
  | zero =>
    show 0 < Fsum f 0 + 1
    omega
  | succ m =>
    show Fsum f m + 1 < Fsum f (m + 1) + 1
    rw [Fsum_succ]
    omega

/-- For each `n` some piece `[b m, b (m + 1))` of a strictly increasing cut sequence starting at `0`
contains `n`. -/
private lemma exists_piece (b : ℕ → ℕ) (hb : StrictMono b) (h0 : b 0 = 0) (n : ℕ) :
    ∃ m, b m ≤ n ∧ n < b (m + 1) := by
  classical
  have hex : ∃ m, n < b m := ⟨n + 1, lt_of_lt_of_le (Nat.lt_succ_self n) (hb.id_le (n + 1))⟩
  have hspec := Nat.find_spec hex
  have hpos : Nat.find hex ≠ 0 := by
    intro h
    rw [h, h0] at hspec
    omega
  obtain ⟨m, hm⟩ : ∃ m, Nat.find hex = m + 1 := ⟨Nat.find hex - 1, by omega⟩
  refine ⟨m, ?_, ?_⟩
  · have hmin := Nat.find_min hex (show m < Nat.find hex by omega)
    exact not_lt.1 hmin
  · rw [← hm]
    exact hspec

/-- The pieces `[b m, b (m + 1))` of a strictly increasing cut sequence starting at `0` form an indexed
partition of `ω`. -/
private lemma isIndexedPartition_Ico (b : ℕ → ℕ) (hb : StrictMono b) (h0 : b 0 = 0) :
    IsIndexedPartition (fun m => Set.Ico (b m) (b (m + 1))) := by
  unfold IsIndexedPartition
  refine ⟨Set.eq_univ_of_forall fun n => ?_, fun m n hne => ?_⟩
  · obtain ⟨m, h1, h2⟩ := exists_piece b hb h0 n
    exact Set.mem_iUnion.2 ⟨m, Set.mem_Ico.2 ⟨h1, h2⟩⟩
  · refine Set.eq_empty_iff_forall_notMem.2 fun p hp => ?_
    have h1 := Set.mem_Ico.1 hp.1
    have h2 := Set.mem_Ico.1 hp.2
    rcases lt_or_gt_of_ne hne with h | h
    · have := hb.monotone (show m + 1 ≤ n by omega)
      omega
    · have := hb.monotone (show n + 1 ≤ m by omega)
      omega

open scoped Classical in
/-- Adding one interval, which contains at most one member of `z`, raises the count by at most one. -/
private lemma count_le_succ (z : Set ℕ) {a c : ℕ} (hac : a ≤ c)
    (hsub : (z ∩ Set.Ico a c).Subsingleton) :
    Nat.count (· ∈ z) c ≤ Nat.count (· ∈ z) a + 1 := by
  have hsplit : Finset.range c = Finset.range a ∪ Finset.Ico a c := by
    ext i
    simp only [Finset.mem_range, Finset.mem_union, Finset.mem_Ico]
    omega
  simp only [Nat.count_eq_card_filter_range]
  rw [hsplit, Finset.filter_union]
  have h1 := Finset.card_union_le (Finset.filter (fun x => x ∈ z) (Finset.range a))
    (Finset.filter (fun x => x ∈ z) (Finset.Ico a c))
  have h2 : (Finset.filter (fun x => x ∈ z) (Finset.Ico a c)).card ≤ 1 := by
    rw [Finset.card_le_one]
    intro i hi j hj
    simp only [Finset.mem_filter, Finset.mem_Ico] at hi hj
    exact hsub (Set.mem_inter hi.2 (Set.mem_Ico.2 hi.1)) (Set.mem_inter hj.2 (Set.mem_Ico.2 hj.1))
  omega

/-- Halbeisen 11.14 (b). If `U` is a Q-point on `ω`, then the family `{f_x : x ∈ U}` of increasing
enumerations of its members is dominating in `ω^ω`. -/
theorem incEnum_dominating_of_qPoint_ultrafilter (U : Ultrafilter ℕ) (hU : IsQPointUltrafilter U) :
    IsDominatingFamily (incEnum '' {x : Set ℕ | x ∈ U}) := by
  intro f
  classical
  have hpart := isIndexedPartition_Ico (bdry f) (bdry_strictMono f) rfl
  obtain ⟨z, hzU, hzsub⟩ := hU.2 (fun m => Set.Ico (bdry f m) (bdry f (m + 1)))
    hpart (fun m => Set.finite_Ico _ _)
  have hsub : ∀ m, (z ∩ Set.Ico (bdry f m) (bdry f (m + 1))).Subsingleton := hzsub
  have hz : z.Infinite := infinite_of_free hU.1 hzU
  have hcnt : ∀ j, Nat.count (· ∈ z) (bdry f j) ≤ j := by
    intro j
    induction j with
    | zero => simp [bdry]
    | succ m ih =>
      have hle : bdry f m ≤ bdry f (m + 1) := (bdry_strictMono f).monotone (Nat.le_succ m)
      have := count_le_succ z hle (hsub m)
      omega
  refine ⟨incEnum z, ⟨z, hzU, rfl⟩, ?_⟩
  unfold EventuallyLT
  refine ⟨1, fun k hk => ?_⟩
  obtain ⟨m, rfl⟩ : ∃ m, k = m + 1 := ⟨k - 1, by omega⟩
  have h1 : bdry f (m + 1) ≤ incEnum z (m + 1) := le_incEnum_of_count hz _ _ (hcnt (m + 1))
  have h2 : f (m + 1) < Fsum f m := succ_lt_Fsum f m
  have h3 : bdry f (m + 1) = Fsum f m + 1 := rfl
  omega

end Halbeisen
