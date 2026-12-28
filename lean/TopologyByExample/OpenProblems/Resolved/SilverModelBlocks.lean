/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SilverModelShift

/-!
# Alternating blocks in the free positions of a Silver condition

Take successive endpoints far enough apart to allow a full shift and a
spare free position. Either parity gives a family of test intervals after
the corresponding thresholds.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Silver

open Forcing Forcing.TransitiveModel
open ZFSet (pair)

open Forcing.PartitionTight Forcing.PointKept Forcing.MeasuredModel Forcing.PartitionForcing

variable {𝒩 : Set (Set ℕ)} {M : Set ZFSet.{u}} [TransitiveModel M]
  {W : Set ℕ} {g : ZFSet.{u}} {a c : ℕ → ℕ}

/-- Every initial count is attainable beyond any prescribed starting point. -/
theorem tally_large (hw : ∀ n : ℕ, ∃ k > n, k ∈ W) (d n : ℕ) :
    ∃ k > n, d ≤ tally W k := by
  induction d with
  | zero => exact ⟨n + 1, by omega, Nat.zero_le _⟩
  | succ d ih =>
    obtain ⟨j, hj, hd⟩ := ih
    obtain ⟨k, hk, hkw⟩ := hw j
    have hm : Monotone (tally W) := monotone_nat_of_le_succ fun i ↦ by
      rw [tally_step]
      split <;> omega
    refine ⟨k + 1, by omega, ?_⟩
    rw [tally_step, ite_eq_left hkw]
    exact Nat.succ_le_succ (hd.trans (hm hk.le))

/-- The two arithmetic endpoint sequences, the space for shifts and the threshold bound. -/
structure Blocks (𝒩 : Set (Set ℕ)) (W : Set ℕ) (g : ZFSet.{u}) (a c : ℕ → ℕ) : Prop where
  /-- Starts of the gaps. -/
  left : Graph 𝒩 a
  /-- Starts of the test intervals. -/
  right : Graph 𝒩 c
  /-- Every gap is nonempty. -/
  lt : ∀ n, a n < c n
  /-- Every test interval is nonempty. -/
  next : ∀ n, c n < a (n + 1)
  /-- Each gap has room for a shift and at least one further position. -/
  room : ∀ n, tally W (a n) + modulus n < tally W (c n)
  /-- The n-th test interval starts above the n-th threshold. -/
  bound : ∀ n, apply g (zfNat n) ∈ zfNat (c n)

/-- Union of the test intervals. -/
def band (a c : ℕ → ℕ) (k : ℕ) : Prop := ∃ n, c n ≤ k ∧ k < a (n + 1)

/-- The test intervals are arithmetic in their endpoints. -/
theorem ar_band (h : ArithClosed 𝒩) (ha : Graph 𝒩 a) (hc : Graph 𝒩 c) :
    Ar 𝒩 (band a c) := by
  unfold Graph at ha hc
  have he : Ar 𝒩 fun k : ℕ ↦ ∃ n b d : ℕ, At c (n, b) ∧ At a (n + 1, d) ∧
      b ≤ k ∧ k < d := by arith h [ha, hc]
  exact he.of_iff fun k ↦ by simp [At, band]

/-- Starts of successive gaps are strictly increasing. -/
theorem Blocks.mono (hb : Blocks 𝒩 W g a c) : StrictMono a :=
  strictMono_nat_of_lt_succ fun n ↦ (hb.lt n).trans (hb.next n)

private theorem cuts (hw : ∀ n : ℕ, ∃ k > n, k ∈ W) (ha : Ar (reals M) (· ∈ W))
    (hg : g ∈ omegaFunsIn M) :
    ∃ d : ℕ → ℕ, Graph (reals M) d ∧ d 0 = 0 ∧ ∀ i, d i < d (i + 1) ∧
      tally W (d i) + modulus (i / 2) < tally W (d (i + 1)) ∧
      apply g (zfNat (i / 2)) ∈ zfNat (d (i + 1)) := by
  have h := arithClosed_reals (V := M)
  have ht := graph_tally h ha
  unfold Graph at ht
  obtain ⟨hgm, hgf⟩ := mem_omegaFunsIn.mp hg
  let Q (p : ℕ × ℕ) := pair (zfNat p.1) (zfNat p.2) ∈ g
  have hq : Ar (reals M) Q := ar_pair (P := fun i j ↦ pair i j ∈ g) (by zfdef)
  let R (p : ℕ × ℕ × ℕ) := p.2.1 < p.2.2 ∧ ∃ x y z : ℕ,
    At (tally W) (p.2.1, x) ∧ At (tally W) (p.2.2, y) ∧ x + modulus (p.1 / 2) < y ∧
    Q (p.1 / 2, z) ∧ z < p.2.2
  have hr : Ar (reals M) R := by
    unfold R
    arith h [ht, hq, Primrec.nat_div, prim_modulus]
  obtain ⟨d, hd, h0, he⟩ := build_seq h hr fun i b ↦ by
    obtain ⟨z, hz⟩ := mem_omega_iff.mp (apply_mem_codomain hgf (zfNat_mem_omega (i / 2)))
    obtain ⟨k, hk, hkw⟩ := tally_large hw (tally W b + modulus (i / 2) + 1) (max b z)
    have hmem := pair_apply_mem (isFunction_of_isFunc hgf)
      ((dom_eq_of_isFunc hgf).symm ▸ zfNat_mem_omega (i / 2))
    rw [hz] at hmem
    exact ⟨k, show b < k by omega, tally W b, tally W k, z, rfl, rfl, hkw, hmem,
      show z < k by omega⟩
  refine ⟨d, hd, h0, fun i ↦ ?_⟩
  obtain ⟨hlt, x, y, z, hx, hy, hxy, hq', hz⟩ := he i
  dsimp only [At] at hx hy
  subst x y
  exact ⟨hlt, hxy, by
    rw [apply_eq_of_mem (isFunction_of_isFunc hgf) hq']
    exact zfNat_mem_iff.mpr hz⟩

/-- The test intervals for either parity are preceded by gaps with sufficient room.
The two choices partition a tail of the natural numbers. -/
theorem blocks (hw : ∀ n : ℕ, ∃ k > n, k ∈ W) (ha : Ar (reals M) (· ∈ W))
    (hg : g ∈ omegaFunsIn M) :
    ∃ a c a' c', Blocks (reals M) W g a c ∧ Blocks (reals M) W g a' c' ∧
      ∃ K : ℕ, ∀ k ≥ K, ¬ band a c k → band a' c' k := by
  obtain ⟨d, hd, -, he⟩ := cuts hw ha hg
  let f (b n : ℕ) := d (2 * n + b)
  have hf (b) : Graph (reals M) (f b) := by
    have h := arithClosed_reals (V := M)
    exact hd.comp h (f := fun p : ℕ × ℕ ↦ (2 * p.1 + b, p.2)) (by arith h [Primrec.nat_mul])
  have hb (b : ℕ) (h : b ≤ 1) : Blocks (reals M) W g (f b) (f (b + 1)) := by
    refine ⟨hf _, hf _, fun n ↦ (he (2 * n + b)).1, fun n ↦ ?_, fun n ↦ ?_, fun n ↦ ?_⟩
    · unfold f
      rw [show 2 * (n + 1) + b = 2 * n + (b + 1) + 1 by omega]
      exact (he _).1
    · simpa only [f, ← Nat.add_assoc, show (2 * n + b)/2 = n by omega]
        using (he (2 * n + b)).2.1
    · simpa only [f, ← Nat.add_assoc, show (2 * n + b)/2 = n by omega]
        using (he (2 * n + b)).2.2
  have hm := (hb 0 (by decide)).mono
  refine ⟨_, _, _, _, hb 0 (by decide), hb 1 (by decide), f 0 1, fun k hk hnot ↦ ?_⟩
  obtain ⟨n, hn, hl, hr⟩ := hm.tendsto_atTop.exists_le_lt_succ hk
  have hlt : k < f 1 n := lt_of_not_ge fun h ↦ hnot ⟨n, h, hr⟩
  refine ⟨n - 1, ?_, by rwa [Nat.sub_add_cancel hn]⟩
  unfold f
  rwa [show 2 * (n - 1) + 2 = 2 * n + 0 by omega]

end TopologyByExample.OpenProblems.Resolved.Silver
