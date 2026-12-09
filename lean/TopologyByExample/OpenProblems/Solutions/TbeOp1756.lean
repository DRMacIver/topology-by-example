/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.Solutions.TbeOp1756.Transfer

/-!
# Meagre-additive subsets of `[0, 1]` have meagre-additive binary expansions

Problem TBE-OP-1756 (Tsaban's survey in *Open Problems in Topology II*, Problem 12.6, category
part) asks: if `X ⊆ [0, 1]` is meagre-additive in `ℝ`, is the set of all binary expansions of
points of `X` meagre-additive in the Cantor group `({0, 1}^ℕ, xor)`? The answer is yes, by a
theorem of T. Weiss (*Bull. Pol. Acad. Sci. Math.* 57 (2009), 91–99, Theorem 10).

The proof follows Weiss's: rotate `X` so that a meagre `F_σ` hull avoids the dyadic rationals,
show that the expansions of the rotated set have meagre xor-sum with the basic meagre sets
`B e 0`, extract a combinatorial description of these expansions, and undo the rotation, which
costs one carry. Two departures: the gap estimate is stated with floors of reals rather than
with runs of digits, and the final step (Weiss's appeal to his Claim 2) is replaced by grouping
the blocks two at a time and placing the two possible words on the two halves.

## Main results

* `transfer`: the transfer theorem, for the set of all expansions of points of `X`.
* `proved`: the problem's statement.

Weiss's paper was read directly in writing this file. The statement of Tsaban's problem was
checked only through an OpenAI Codex literature search, and the two facts Weiss cites from
Bartoszyński and Judah's *Set Theory* were proved here without consulting that book.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology PiNat

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1756

/-- Positions are partitioned into the blocks `[s n, s (n + 1))`. -/
lemma exists_blockIndex {s : ℕ → ℕ} (hs : StrictMono s) (h0 : s 0 = 0) :
    ∃ ι : ℕ → ℕ, ∀ i n, ι i = n ↔ s n ≤ i ∧ i < s (n + 1) := by
  classical
  have hex : ∀ i, ∃ n, i < s (n + 1) := fun i =>
    ⟨i, lt_of_lt_of_le (Nat.lt_succ_self i) (hs.id_le (i + 1))⟩
  refine ⟨fun i => Nat.find (hex i), fun i n => ?_⟩
  change Nat.find (hex i) = n ↔ _
  have hι : s (Nat.find (hex i)) ≤ i ∧ i < s (Nat.find (hex i) + 1) := by
    refine ⟨?_, Nat.find_spec (hex i)⟩
    rcases Nat.eq_zero_or_pos (Nat.find (hex i)) with h | h
    · rw [h, h0]; exact Nat.zero_le _
    · have := Nat.find_min (hex i) (show Nat.find (hex i) - 1 < Nat.find (hex i) by omega)
      rw [Nat.sub_add_cancel h] at this
      omega
  constructor
  · rintro rfl; exact hι
  · rintro ⟨h₁, h₂⟩
    obtain ⟨h₃, h₄⟩ := hι
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · have := hs.monotone (show Nat.find (hex i) + 1 ≤ n by omega); omega
    · have := hs.monotone (show n + 1 ≤ Nat.find (hex i) by omega); omega

/-- Undoing the rotation by `t` costs at most one carry: the block of an expansion of `y` is
determined, up to one unit, by the block of the greedy expansion of the fractional part of
`y + t`. -/
lemma unrotate {x : ℕ → Bool} {y : ℝ} (hx : IsExp x y) (t : ℝ) (a len : ℕ) :
    ∃ ε : Bool, (blk x a len : ℤ) =
      ((blk (greedy (Int.fract (y + t))) a len : ℤ) - ⌊(2 : ℝ) ^ (a + len) * t⌋ - bit ε) %
        2 ^ len := by
  set b := a + len with hb
  set x' := greedy (Int.fract (y + t))
  set A : ℤ := (blk x 0 b : ℤ) with hA
  set A' : ℤ := (blk x' 0 b : ℤ) with hA'
  set F : ℤ := ⌊(2 : ℝ) ^ b * t⌋ with hF
  set N : ℤ := ⌊y + t⌋ with hN
  have hA'eq : A' = ⌊(2 : ℝ) ^ b * Int.fract (y + t)⌋ :=
    blk_greedy (Int.fract_nonneg _) (Int.fract_lt_one _) b
  have hfr : Int.fract (y + t) = y + t - N := (Int.self_sub_floor _).symm
  obtain ⟨hx1, hx2⟩ := hx b
  have hAr : ((blk x 0 b : ℕ) : ℝ) = (A : ℝ) := by simp [hA]
  rw [hAr] at hx1 hx2
  have hF1 := Int.floor_le ((2 : ℝ) ^ b * t)
  have hF2 := Int.lt_floor_add_one ((2 : ℝ) ^ b * t)
  have hA'1 := Int.floor_le ((2 : ℝ) ^ b * Int.fract (y + t))
  have hA'2 := Int.lt_floor_add_one ((2 : ℝ) ^ b * Int.fract (y + t))
  rw [← hA'eq, hfr] at hA'1 hA'2
  rw [← hF] at hF1 hF2
  have hpow : ((2 ^ b : ℤ) : ℝ) = (2 : ℝ) ^ b := by push_cast; rfl
  have e1 : ((A' - A - F + 2 ^ b * N : ℤ) : ℝ) < 2 := by
    push_cast; nlinarith
  have e2 : (-1 : ℝ) < ((A' - A - F + 2 ^ b * N : ℤ) : ℝ) := by
    push_cast; nlinarith
  have i1 : A' - A - F + 2 ^ b * N < 2 := by exact_mod_cast e1
  have i2 : -1 < A' - A - F + 2 ^ b * N := by exact_mod_cast e2
  set δ := A' - A - F + 2 ^ b * N with hδ
  refine ⟨decide (δ = 1), ?_⟩
  have hbit : ((bit (decide (δ = 1)) : ℕ) : ℤ) = δ := by
    by_cases h : δ = 1
    · simp [h, bit]
    · simp [h, bit]; omega
  rw [hbit]
  have hx_mod : (blk x a len : ℤ) = A % 2 ^ len := by
    rw [hA, blk_eq_mod]; push_cast; rfl
  have hx'_mod : (blk x' a len : ℤ) = A' % 2 ^ len := by
    rw [hA', blk_eq_mod]; push_cast; rfl
  rw [hx_mod, hx'_mod]
  have hsplit : A' % 2 ^ len - F - δ = A + 2 ^ len * (-(A' / 2 ^ len) - 2 ^ a * N) := by
    rw [Int.emod_def, hδ, hb, pow_add]
    ring
  rw [hsplit, Int.add_mul_emod_self_left]

/-- The singleton `{0}` is meagre in `ℝ`. -/
lemma isMeagre_zero : IsMeagre ({0} : Set ℝ) :=
  IsNowhereDense.isMeagre ((isClosed_singleton).isNowhereDense_iff.2 (interior_singleton 0))

/-- **Weiss's transfer theorem.** If `X ⊆ [0, 1]` is meagre-additive in `ℝ`, then the set of all
binary expansions of points of `X` is meagre-additive in the Cantor group. -/
theorem transfer {X : Set ℝ} (hX01 : X ⊆ Icc 0 1)
    (hadd : ∀ M : Set ℝ, IsMeagre M → IsMeagre (addSet X M)) {M : Set (ℕ → Bool)}
    (hM : IsMeagre M) : IsMeagre (xorSet {x | ∃ r ∈ X, IsExp x r} M) := by
  classical
  obtain ⟨f, hf, hf0, z, hMz⟩ := exists_B_of_isMeagre hM
  set e : ℕ → ℕ := fun k => f (2 * k) with he_def
  have he : StrictMono e := hf.comp fun a b h => by omega
  have hXm : IsMeagre X := by
    have h := hadd {0} isMeagre_zero
    have : addSet X {0} = X := by ext y; simp [addSet]
    rwa [this] at h
  obtain ⟨t, K, hK, hXK, hKd⟩ := exists_rotation hXm hX01
  obtain ⟨G, hG, h, hT⟩ :=
    exists_template he (isMeagre_xorSet_Yrot hadd hK hXK hKd he)
  obtain ⟨ι, hι⟩ := exists_blockIndex hf hf0
  -- lengths of the coarse blocks, the two candidate words, and the pattern
  let len : ℕ → ℕ := fun k => e (k + 1) - e k
  let ρ : ℕ → Bool → ℤ := fun k ε =>
    ((blk h (e k) (len k) : ℤ) - ⌊(2 : ℝ) ^ (e k + len k) * t⌋ - bit ε) % 2 ^ len k
  let cw : ℕ → Bool → ℕ → Bool := fun k ε =>
    if hc : ∃ v : ℕ → Bool, (blk v (e k) (len k) : ℤ) = ρ k ε then hc.choose else h
  let p : ℕ → Bool := fun i => cw (ι i / 2) (decide (ι i % 2 = 1)) i
  let q : ℕ → Bool := fun i => Bool.xor (p i) (z i)
  refine IsMeagre.mono ?_ (isMeagre_B (he.comp hG) q)
  rintro v ⟨x, ⟨y, hy, hxy⟩, μ, hμ, hv⟩
  obtain ⟨N₁, hN₁⟩ := eventually_atTop.1 (hMz hμ)
  have hx' : greedy (Int.fract (y + t)) ∈ Yrot X t := by
    refine ⟨y, hy, ⌊y + t⌋, ?_⟩
    rw [Int.self_sub_floor]
    exact isExp_greedy (Int.fract_nonneg _) (Int.fract_lt_one _)
  obtain ⟨N₂, hN₂⟩ := eventually_atTop.1 (hT _ hx')
  refine eventually_atTop.2 ⟨max N₁ N₂, fun n hn => ?_⟩
  obtain ⟨k, hk₁, hk₂, hagree⟩ := hN₂ n (le_trans (le_max_right _ _) hn)
  have hek : e k < e (k + 1) := he (Nat.lt_succ_self k)
  have hlen : e k + len k = e (k + 1) := by simp only [len]; omega
  obtain ⟨ε, hε⟩ := unrotate hxy t (e k) (len k)
  have hblk' : blk (greedy (Int.fract (y + t))) (e k) (len k) = blk h (e k) (len k) :=
    blk_eq_iff.2 fun i hi => hagree _ (by omega) (by omega)
  rw [hblk'] at hε
  have hc : ∃ v : ℕ → Bool, (blk v (e k) (len k) : ℤ) = ρ k ε := ⟨x, hε⟩
  have hcw : cw k ε = hc.choose := by simp only [cw, hc, ↓reduceDIte]
  have hxcw : ∀ i, e k ≤ i → i < e (k + 1) → x i = cw k ε i := by
    have heq : blk x (e k) (len k) = blk (cw k ε) (e k) (len k) := by
      rw [hcw]
      have hρ : (blk x (e k) (len k) : ℤ) = ρ k ε := hε
      exact_mod_cast hρ.trans hc.choose_spec.symm
    intro i hi₁ hi₂
    have := blk_eq_iff.1 heq (i - e k) (by omega)
    rwa [show e k + (i - e k) = i by omega] at this
  -- the sub-block carrying the word `cw k ε`
  set j := 2 * k + bit ε with hj
  have hbitle := bit_le_one ε
  have hkn : n ≤ k := le_trans (hG.id_le n) hk₁
  have hmax := le_max_left N₁ N₂
  obtain ⟨i, hi₁, hi₂, hi₃⟩ := hN₁ j (by omega)
  have hιi : ι i = j := (hι i j).2 ⟨hi₁, hi₂⟩
  have hj2 : j / 2 = k := by omega
  have hjε : decide (j % 2 = 1) = ε := by
    cases ε <;> simp [hj, bit]
  have hpi : p i = cw k ε i := by
    simp only [p, hιi, hj2, hjε]
  have hfj₁ : e k ≤ f j := hf.monotone (by omega)
  have hfj₂ : f (j + 1) ≤ e (k + 1) := hf.monotone (by omega)
  refine ⟨i, le_trans (he.monotone hk₁) (le_trans hfj₁ hi₁),
    lt_of_lt_of_le (lt_of_lt_of_le hi₂ hfj₂) (he.monotone (by omega)), ?_⟩
  have hxi := hxcw i (le_trans hfj₁ hi₁) (lt_of_lt_of_le hi₂ hfj₂)
  simp only [q, hpi, ← hxi, hv i]
  cases x i <;> cases hμi : μ i <;> cases hzi : z i <;> simp_all

/-- TBE-OP-1756 holds: the binary expansions of a meagre-additive subset of `[0, 1]` form a
meagre-additive subset of the Cantor group. -/
theorem proved : OpenProblems.Opit2Ch01To17.TsabanMeagreAdditiveRealToCantor := by
  intro X hX01 hadd Xc M hM
  have hset : {x : ℕ → Bool | ∃ r ∈ X, OpenProblems.Opit2Ch01To17.IsBinaryExpansionOf x r} =
      {x | ∃ r ∈ X, IsExp x r} :=
    Set.ext fun x => exists_congr fun r => and_congr_right fun _ => (isExp_iff x r).symm
  have := transfer hX01 hadd hM
  rw [← hset] at this
  exact this

end TopologyByExample.OpenProblems.Solutions.TbeOp1756
