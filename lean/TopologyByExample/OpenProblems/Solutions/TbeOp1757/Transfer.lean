/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1757.CantorCore
public import TopologyByExample.OpenProblems.Solutions.TbeOp1003.BoxNull

/-!
# From box-null sets of reals to box-null sets of binary expansions

`cantorBoxNull_expansions`: if `X ⊆ ℝ` is box-null (`TbeOp1003.IsBoxNull`), then the set of all
binary expansions of the points of `X` (both expansions of a dyadic rational included) is
box-null in the Cantor space (`CantorBoxNull`).

The point is that a ball of radius `2⁻ᴸ` around `y` only meets expansions whose first `L` digits
give a partial sum `m / 2ᴸ` with `⌊2ᴸ y⌋ - 1 ≤ m ≤ ⌊2ᴸ y⌋ + 1`, and that the first `L` digits are
determined by that partial sum (`eq_of_psum_eq`). So `B` balls give at most `3 B` prefixes. This
is the counting step of the proof of Corollary 5.2 in O. Zindulka, *Null-additive sets and
packing measures* (preprint, arXiv:2610.05283), where the preimage of a set of diameter `δ` under
the binary-expansion map is covered by three sets of diameter at most `δ`; the details here are
our own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Finset
open TopologyByExample.OpenProblems.Opit2Ch01To17
open TopologyByExample.OpenProblems.Solutions.TbeOp1003 (IsBoxNull)

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1757

/-- The partial sum `∑_{i<L} x i / 2^(i+1)` of a binary sequence, as in `IsBinaryExpansionOf`. -/
noncomputable def psum (L : ℕ) (x : ℕ → Bool) : ℝ :=
  (Finset.range L).sum (fun i => if x i then ((1 : ℝ) / 2) ^ (i + 1) else 0)

/-- Partial sums are nonnegative. -/
theorem psum_nonneg (L : ℕ) (x : ℕ → Bool) : 0 ≤ psum L x :=
  Finset.sum_nonneg fun i _ => by split_ifs <;> positivity

/-- Partial sums are at most `1 - 2⁻ᴸ`. -/
theorem psum_le (L : ℕ) (x : ℕ → Bool) : psum L x ≤ 1 - (1 / 2 : ℝ) ^ L := by
  induction L with
  | zero => simp [psum]
  | succ L ih =>
    simp only [psum, Finset.sum_range_succ] at ih ⊢
    have : (if x L then ((1 : ℝ) / 2) ^ (L + 1) else 0) ≤ (1 / 2 : ℝ) ^ (L + 1) := by
      split_ifs <;> first | exact le_rfl | positivity
    rw [pow_succ] at this ⊢
    linarith

/-- Peeling off the first digit. -/
theorem psum_succ (L : ℕ) (x : ℕ → Bool) :
    psum (L + 1) x = (if x 0 then 1 / 2 else 0) + psum L (fun i => x (i + 1)) / 2 := by
  simp only [psum, Finset.sum_range_succ', Finset.sum_div]
  rw [add_comm]
  congr 1
  · split_ifs <;> norm_num
  · refine Finset.sum_congr rfl fun i _ => ?_
    split_ifs <;> ring

/-- The first `L` digits are determined by the partial sum. -/
theorem eq_of_psum_eq {L : ℕ} {x x' : ℕ → Bool} (h : psum L x = psum L x') :
    ∀ i < L, x i = x' i := by
  induction L generalizing x x' with
  | zero => intro i hi; omega
  | succ L ih =>
    rw [psum_succ, psum_succ] at h
    have ha := psum_nonneg L (fun i => x (i + 1))
    have hb := psum_le L (fun i => x (i + 1))
    have ha' := psum_nonneg L (fun i => x' (i + 1))
    have hb' := psum_le L (fun i => x' (i + 1))
    have hp : (0 : ℝ) < (1 / 2) ^ L := by positivity
    have h0 : x 0 = x' 0 := by
      cases hx : x 0 <;> cases hx' : x' 0 <;> simp only [hx, hx'] at h ⊢ <;>
        simp at h <;> nlinarith
    rw [h0] at h
    have htail := ih (x := fun i => x (i + 1)) (x' := fun i => x' (i + 1)) (by linarith)
    intro i hi
    rcases i with _ | i
    · exact h0
    · exact htail i (by omega)

/-- `2ᴸ` times a partial sum is an integer. -/
theorem exists_int_psum (L : ℕ) (x : ℕ → Bool) : ∃ m : ℤ, psum L x * 2 ^ L = m := by
  induction L generalizing x with
  | zero => exact ⟨0, by simp [psum]⟩
  | succ L ih =>
    obtain ⟨m, hm⟩ := ih (fun i => x (i + 1))
    refine ⟨(if x 0 then 2 ^ L else 0) + m, ?_⟩
    rw [psum_succ, pow_succ]
    split_ifs
    · push_cast; rw [← hm]; ring
    · push_cast; rw [← hm]; ring

/-- `B k / 3 → ∞` when `B k → ∞`. -/
theorem tendsto_div_three {B : ℕ → ℕ} (hB : Tendsto B atTop atTop) :
    Tendsto (fun k => B k / 3) atTop atTop := by
  refine tendsto_atTop.2 fun m => ?_
  filter_upwards [tendsto_atTop.1 hB (3 * m)] with k hk
  exact (Nat.le_div_iff_mul_le (by norm_num)).2 (by omega)

/-- **Expansions of a box-null set of reals form a box-null subset of the Cantor space.** -/
theorem cantorBoxNull_expansions {X : Set ℝ} (hX : IsBoxNull X) :
    CantorBoxNull {x | ∃ r ∈ X, IsBinaryExpansionOf x r} := by
  classical
  intro ℓ B hB
  obtain ⟨S, hXS, hS⟩ := hX (fun k => (1 / 2 : ℝ) ^ ℓ k) (fun k => by positivity) _
    (tendsto_div_three hB)
  refine ⟨fun j => {x | ∃ r ∈ S j, IsBinaryExpansionOf x r}, fun x ⟨r, hr, hxr⟩ => ?_,
    fun j => ?_⟩
  · obtain ⟨j, hj⟩ := mem_iUnion.1 (hXS hr)
    exact mem_iUnion.2 ⟨j, r, hj, hxr⟩
  filter_upwards [hS j] with k ⟨F, hF, hFS⟩
  set L := ℓ k
  set T : Set (ℕ → Bool) := {x | ∃ r ∈ S j, IsBinaryExpansionOf x r}
  -- a witness in `T` for each value of `2ᴸ · psum`
  have hw : ∀ m : ℤ, ∃ w : ℕ → Bool, (∃ x ∈ T, psum L x * 2 ^ L = m) → psum L w * 2 ^ L = m := by
    intro m
    by_cases hm : ∃ x ∈ T, psum L x * 2 ^ L = m
    · obtain ⟨x, -, hx⟩ := hm
      exact ⟨x, fun _ => hx⟩
    · exact ⟨fun _ => false, fun h' => absurd h' hm⟩
  choose w hw using hw
  refine ⟨(F ×ˢ range 3).image fun p => w (⌊p.1 * 2 ^ L⌋ + p.2 - 1), ?_, fun x hx => ?_⟩
  · calc _ ≤ (F ×ˢ range 3).card := Finset.card_image_le
      _ = F.card * 3 := by rw [Finset.card_product, Finset.card_range]
      _ ≤ B k / 3 * 3 := Nat.mul_le_mul_right _ hF
      _ ≤ B k := Nat.div_mul_le_self _ _
  obtain ⟨r, hr, hxr⟩ := hx
  obtain ⟨y, hy, hry⟩ := mem_iUnion₂.1 (hFS hr)
  rw [Metric.mem_ball, Real.dist_eq, abs_lt] at hry
  obtain ⟨m, hm⟩ := exists_int_psum L x
  have h2L : (0 : ℝ) < 2 ^ L := by positivity
  have hhalf : (1 / 2 : ℝ) ^ L * 2 ^ L = 1 := by rw [← mul_pow]; norm_num
  have hlo : psum L x ≤ r := (hxr L).1
  have hhi : r ≤ psum L x + (1 / 2 : ℝ) ^ L := (hxr L).2
  -- `m` is within one of `⌊2ᴸ y⌋`
  have hm1 : (m : ℝ) ≤ r * 2 ^ L := by rw [← hm]; exact mul_le_mul_of_nonneg_right hlo h2L.le
  have hm2 : r * 2 ^ L ≤ m + 1 := by
    rw [← hm, ← hhalf, ← add_mul]; exact mul_le_mul_of_nonneg_right hhi h2L.le
  have hy1 : (r - y) * 2 ^ L < 1 := by rw [← hhalf]; exact mul_lt_mul_of_pos_right hry.2 h2L
  have hy2 : -1 < (r - y) * 2 ^ L := by
    rw [← hhalf, ← neg_mul]; exact mul_lt_mul_of_pos_right hry.1 h2L
  set f := ⌊y * 2 ^ L⌋
  have hf1 : (f : ℝ) ≤ y * 2 ^ L := Int.floor_le _
  have hf2 : y * 2 ^ L < f + 1 := Int.lt_floor_add_one _
  have hlow : f - 1 ≤ m := by
    have : (f : ℝ) - 2 < m := by nlinarith
    have : f - 2 < m := by exact_mod_cast this
    omega
  have hhigh : m ≤ f + 1 := by
    have : (m : ℝ) < f + 2 := by nlinarith
    have : m < f + 2 := by exact_mod_cast this
    omega
  refine ⟨w m, Finset.mem_image.2 ⟨(y, (m - f + 1).toNat), Finset.mem_product.2 ⟨hy,
    Finset.mem_range.2 (by omega)⟩, ?_⟩, ?_⟩
  · congr 1
    have : ((m - f + 1).toNat : ℤ) = m - f + 1 := Int.toNat_of_nonneg (by omega)
    simp only [this, f]; ring
  · have hwm := hw m ⟨x, ⟨r, hr, hxr⟩, hm⟩
    refine eq_of_psum_eq ?_
    have := hwm.trans hm.symm
    exact (mul_left_inj' h2L.ne').1 this.symm

end TopologyByExample.OpenProblems.Solutions.TbeOp1757
