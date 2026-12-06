/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.3: the splitting number is at most the dominating number

The item states that the splitting number `𝔰` is at most the dominating number `𝔡`. Both are glossary definitions
of type `Cardinal.{0}`: `splittingNumber` is the least cardinality of a splitting family of infinite subsets of
the naturals, and `dominatingNumber` is the least cardinality of a dominating family of functions `ℕ → ℕ`. The
statement is therefore about those two named objects, and it needs no hypothesis: the glossary already supplies
the witnesses that make both minima meaningful.

The proof follows the book's construction. From a function `g : ℕ → ℕ` we build a set `σ_g` of naturals as the
union of the blocks `[a (2n), a (2n+1))`, where `a k` is the `k`-th iterate of `g` applied to `0`. A dominating
family `D` is first replaced, function by function, by strictly increasing functions with positive value at `0`
that still dominate; the sets `σ` of these functions form a splitting family of size at most `#D`. For an infinite
set `y`, the increasing enumeration of `y` is eventually dominated by some member of `D`, and then the block
structure makes `σ_g` split `y`: the enumeration sends each block index `k` to a point of `y` lying in the `k`-th
block, so the points of `y` in `σ_g` are those with an even index and the others have an odd index.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open scoped Cardinal

/-! ### Helper definitions and lemmas -/

/-- Partial sums of `g + 1`, the strictly increasing majorant used to make a dominating function increasing. -/
private def blk (g : ℕ → ℕ) (n : ℕ) : ℕ :=
  ∑ i ∈ Finset.range (n + 1), (g i + 1)

/-- The block set `σ_g`: the union of the intervals `[g^[2n] 0, g^[2n+1] 0)`. -/
private def sigmaSet (g : ℕ → ℕ) : Set ℕ :=
  {m | ∃ n, g^[2 * n] 0 ≤ m ∧ m < g^[2 * n + 1] 0}

private lemma blk_ge (g : ℕ → ℕ) (k : ℕ) : g k < blk g k := by
  unfold blk
  have h : g k + 1 ≤ ∑ i ∈ Finset.range (k + 1), (g i + 1) :=
    Finset.single_le_sum (f := fun i => g i + 1) (fun i _ => Nat.zero_le _)
      (Finset.self_mem_range_succ k)
  omega

private lemma blk_pos (g : ℕ → ℕ) : 0 < blk g 0 :=
  lt_of_le_of_lt (Nat.zero_le _) (blk_ge g 0)

private lemma blk_strictMono (g : ℕ → ℕ) : StrictMono (blk g) := by
  apply strictMono_nat_of_lt_succ
  intro n
  have h : blk g (n + 1) = blk g n + (g (n + 1) + 1) :=
    Finset.sum_range_succ (fun i => g i + 1) (n + 1)
  omega

private lemma lt_self_of_strictMono {g : ℕ → ℕ} (hg : StrictMono g) (h0 : 0 < g 0) (m : ℕ) :
    m < g m := by
  induction m with
  | zero => exact h0
  | succ m ih => exact lt_of_le_of_lt (Nat.succ_le_of_lt ih) (hg (Nat.lt_succ_self m))

private lemma iter_strictMono {g : ℕ → ℕ} (hg : StrictMono g) (h0 : 0 < g 0) :
    StrictMono (fun k => g^[k] 0) := by
  apply strictMono_nat_of_lt_succ
  intro k
  rw [Function.iterate_succ_apply']
  exact lt_self_of_strictMono hg h0 _

private lemma self_le_iter {g : ℕ → ℕ} (hg : StrictMono g) (h0 : 0 < g 0) (k : ℕ) :
    k ≤ g^[k] 0 :=
  (iter_strictMono hg h0).id_le k

/-- For `a k ≤ m < a (k+1)`, the point `m` lies in `σ_g` exactly when `k` is even. -/
private lemma mem_sigmaSet_iff {g : ℕ → ℕ} (hg : StrictMono g) (h0 : 0 < g 0) {m k : ℕ}
    (hk : g^[k] 0 ≤ m) (hm : m < g^[k + 1] 0) : m ∈ sigmaSet g ↔ Even k := by
  have ha := iter_strictMono hg h0
  simp only [sigmaSet, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨n, h1, h2⟩
    have hA : 2 * n = k := by
      rcases lt_trichotomy (2 * n) k with h | h | h
      · have : g^[2 * n + 1] 0 ≤ g^[k] 0 := ha.monotone (by omega)
        omega
      · exact h
      · have : g^[k + 1] 0 ≤ g^[2 * n] 0 := ha.monotone (by omega)
        omega
    exact ⟨n, by omega⟩
  · rintro ⟨r, hr⟩
    refine ⟨r, ?_, ?_⟩
    · have e : 2 * r = k := by omega
      rw [e]
      exact hk
    · have e : 2 * r + 1 = k + 1 := by omega
      rw [e]
      exact hm

private lemma sigmaSet_infinite {g : ℕ → ℕ} (hg : StrictMono g) (h0 : 0 < g 0) :
    (sigmaSet g).Infinite := by
  have ha := iter_strictMono hg h0
  refine Set.infinite_of_injective_forall_mem (f := fun n : ℕ => g^[2 * n] 0) ?_ ?_
  · intro i j hij
    have h1 : 2 * i = 2 * j := ha.injective hij
    omega
  · intro n
    exact ⟨n, le_rfl, ha (Nat.lt_succ_self _)⟩

/-- The block set of `f` splits every infinite set `y` admitting a strictly increasing enumeration `f`
of its points that is eventually below `g`. -/
private lemma splits_sigmaSet {g : ℕ → ℕ} (hg : StrictMono g) (h0 : 0 < g 0) {y : Set ℕ}
    {f : ℕ → ℕ} (hf : StrictMono f) (hfy : ∀ k, f k ∈ y) {n0 : ℕ}
    (hdom : ∀ k, n0 ≤ k → f k < g k) : Splits (sigmaSet g) y := by
  have ha := iter_strictMono hg h0
  have key : ∀ k, n0 ≤ k → (f (g^[k] 0) ∈ sigmaSet g ↔ Even k) := by
    intro k hk
    apply mem_sigmaSet_iff hg h0
    · exact (hf.id_le (g^[k] 0))
    · rw [Function.iterate_succ_apply']
      exact hdom _ (le_trans hk (self_le_iter hg h0 k))
  constructor
  · refine Set.infinite_of_injective_forall_mem
      (f := fun j : ℕ => f (g^[2 * (j + n0)] 0)) ?_ ?_
    · intro i j hij
      have h1 : g^[2 * (i + n0)] 0 = g^[2 * (j + n0)] 0 := hf.injective hij
      have h2 : 2 * (i + n0) = 2 * (j + n0) := ha.injective h1
      omega
    · intro j
      refine ⟨hfy _, (key _ ?_).2 ⟨j + n0, by omega⟩⟩
      omega
  · refine Set.infinite_of_injective_forall_mem
      (f := fun j : ℕ => f (g^[2 * (j + n0) + 1] 0)) ?_ ?_
    · intro i j hij
      have h1 : g^[2 * (i + n0) + 1] 0 = g^[2 * (j + n0) + 1] 0 := hf.injective hij
      have h2 : 2 * (i + n0) + 1 = 2 * (j + n0) + 1 := ha.injective h1
      omega
    · intro j
      refine ⟨hfy _, fun hmem => ?_⟩
      have hev := (key _ ?_).1 hmem
      · obtain ⟨r, hr⟩ := hev
        omega
      · omega

/-! ### The theorem -/

/-- Halbeisen 9.3. The splitting number `𝔰` is at most the dominating number `𝔡`. -/
theorem splittingNumber_le_dominatingNumber : splittingNumber ≤ dominatingNumber := by
  obtain ⟨D, hD, hcard⟩ := dominatingNumber_exists_witness
  have hS : IsSplittingFamily ((fun g => sigmaSet (blk g)) '' D) := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨g, -, rfl⟩
      exact (mem_infSubsets_nat _ _).2
        ⟨Set.subset_univ _, sigmaSet_infinite (blk_strictMono g) (blk_pos g)⟩
    · intro y hy
      obtain ⟨-, hyinf⟩ := (mem_infSubsets_nat _ _).1 hy
      have hfy : ∀ k, Nat.nth (fun n => n ∈ y) k ∈ y := fun k => Nat.nth_mem_of_infinite hyinf k
      have hf : StrictMono (Nat.nth (fun n => n ∈ y)) := Nat.nth_strictMono hyinf
      obtain ⟨g, hgD, hfg⟩ := hD (Nat.nth (fun n => n ∈ y))
      unfold EventuallyLT at hfg
      obtain ⟨n0, hn0⟩ := hfg
      refine ⟨sigmaSet (blk g), ⟨g, hgD, rfl⟩, ?_⟩
      exact splits_sigmaSet (blk_strictMono g) (blk_pos g) hf hfy
        (fun k hk => (hn0 k hk).trans (blk_ge g k))
  calc splittingNumber ≤ #((fun g => sigmaSet (blk g)) '' D) := splittingNumber_le_of_witness hS
    _ ≤ #D := Cardinal.mk_image_le
    _ = dominatingNumber := hcard

end Halbeisen
