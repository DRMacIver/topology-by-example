/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import Mathlib.Analysis.Normed.Group.AddCircle

/-!
# The endpoint composant of the bucket handle has no fixed-point property

The bucket handle is the inverse limit of the full tent map. Its points `q t`, for `t ≥ 0`, with
`q t j` equal to `2 ^ (-j)` times the distance from `t` to `2 ^ (j + 1) ℤ`, are exactly the points
of the composant of the zero point. A fixed-point-free self-map of the composant is obtained from a
continuous map `F` of the half-line with `t < F t` which repeats its own values, modulo `2 ^ m`,
near every positive multiple of `2 ^ m`: with `r m = (2 ^ (m + 1) - 1) / 6`,
`F t - F |t - c| ∈ 2 ^ m ℤ` whenever `2 ^ m ∣ c` and `|t - c| ≤ r m`. This property makes every
coordinate of `q (F t)` depend locally on a single coordinate of `q t`, so that `q t ↦ q (F t)` is
continuous for the subspace topology.

The map `F` is defined recursively by `F t = 2 ^ (n + 1) + F |t - 2 ^ n|` for
`|t - 2 ^ n| ≤ r n`, and affinely between these intervals.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.TbeOp2931

open Set Filter Topology
open TopologyByExample TopologyByExample.BucketHandle TopologyByExample.SequentialInverseLimit
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.PearlTopologyProceedings2

noncomputable section

/-! ### The map of the half-line -/

/-- The radius of the interval about an odd multiple of `2 ^ n`. -/
def r (n : ℕ) : ℝ := (2 ^ (n + 1) - 1) / 6

lemma r_eq (n : ℕ) : r n = 2 ^ n / 3 - 1 / 6 := by
  unfold r; rw [pow_succ]; ring

lemma r_zero : r 0 = 1 / 6 := by norm_num [r]

lemma r_one : r 1 = 1 / 2 := by norm_num [r]

lemma r_two : r 2 = 7 / 6 := by norm_num [r]

lemma r_add_two (n : ℕ) : r (n + 2) = 2 ^ n + r n := by
  rw [r_eq, r_eq, pow_add]; ring

lemma r_mono : Monotone r := by
  intro a b h
  have : (2 : ℝ) ^ a ≤ 2 ^ b := pow_le_pow_right₀ one_le_two h
  rw [r_eq, r_eq]; linarith

lemma r_pos (n : ℕ) : 0 < r n := by
  have : (1 : ℝ) ≤ 2 ^ n := one_le_pow₀ one_le_two
  rw [r_eq]; linarith

/-- The index of the block containing `t`. -/
def idx (t : ℝ) : ℕ := Nat.log 2 ⌊6 * t - 1⌋₊ - 2

lemma idx_spec {t : ℝ} (ht : 5 / 6 < t) :
    2 ^ (idx t + 2) + 1 ≤ 6 * t ∧ 6 * t < 2 ^ (idx t + 3) + 1 := by
  have h4 : 4 ≤ ⌊6 * t - 1⌋₊ := Nat.le_floor (by norm_num; linarith)
  have hlog : 2 ≤ Nat.log 2 ⌊6 * t - 1⌋₊ :=
    Nat.le_log_of_pow_le one_lt_two (by simpa using h4)
  have h1 := Nat.pow_log_le_self 2 (x := ⌊6 * t - 1⌋₊) (by omega)
  have h2 := Nat.lt_pow_succ_log_self one_lt_two ⌊6 * t - 1⌋₊
  have e1 : idx t + 2 = Nat.log 2 ⌊6 * t - 1⌋₊ := by unfold idx; omega
  have e2 : idx t + 3 = (Nat.log 2 ⌊6 * t - 1⌋₊).succ := by omega
  rw [e1, e2]
  have h0 : 0 ≤ 6 * t - 1 := by linarith
  constructor
  · have := (Nat.le_floor_iff h0).1 h1
    push_cast at this
    linarith
  · have := (Nat.floor_lt h0).1 h2
    push_cast at this
    linarith

lemma idx_eq {t : ℝ} {n : ℕ} (h1 : 2 ^ (n + 2) + 1 ≤ 6 * t) (h2 : 6 * t < 2 ^ (n + 3) + 1) :
    idx t = n := by
  have h0 : 0 ≤ 6 * t - 1 := by
    have : (0 : ℝ) ≤ 2 ^ (n + 2) := by positivity
    linarith
  have : Nat.log 2 ⌊6 * t - 1⌋₊ = n + 2 := by
    apply Nat.log_eq_of_pow_le_of_lt_pow
    · apply Nat.le_floor
      push_cast; linarith
    · rw [Nat.floor_lt h0]
      push_cast
      have e : n + 2 + 1 = n + 3 := rfl
      rw [e]; linarith
  unfold idx; omega

lemma floor_lt_floor {a t : ℝ} (ha : 0 ≤ a) (h : a ≤ t - 1 / 6) : ⌊6 * a⌋₊ < ⌊6 * t⌋₊ := by
  have : ⌊6 * a⌋₊ + 1 ≤ ⌊6 * t⌋₊ := by
    apply Nat.le_floor
    have := Nat.floor_le (show 0 ≤ 6 * a by linarith)
    push_cast; linarith
  omega

lemma dec_block {t : ℝ} {n : ℕ} (h1 : 2 ^ (n + 2) + 1 ≤ 6 * t) (h2 : t ≤ 2 ^ n + r n) :
    |t - 2 ^ n| ≤ t - 1 / 6 := by
  have hp : (1 : ℝ) ≤ 2 ^ n := one_le_pow₀ one_le_two
  have h3 : t ≤ 2 ^ n + (2 ^ n / 3 - 1 / 6) := r_eq n ▸ h2
  rw [pow_add] at h1
  rw [abs_le]; constructor <;> linarith

lemma dec_gap {t : ℝ} {n : ℕ} (h : 2 ^ n + r n < t) : r n ≤ t - 1 / 6 ∧ r (n + 1) ≤ t - 1 / 6 := by
  have hp : (1 : ℝ) ≤ 2 ^ n := one_le_pow₀ one_le_two
  have h' : r (n + 1) ≤ t - 1 / 6 := by
    rw [r_eq] at h ⊢
    rw [pow_succ]; linarith
  exact ⟨(r_mono n.le_succ).trans h', h'⟩

/-- The self-map of the half-line. -/
def F (t : ℝ) : ℝ :=
  if h1 : t ≤ 1 / 6 then 1 + t
  else if h2 : t ≤ 5 / 6 then 3 * t + 2 / 3
  else if h3 : t ≤ 2 ^ idx t + r (idx t) then 2 ^ (idx t + 1) + F |t - 2 ^ idx t|
  else 2 ^ (idx t + 1) + F (r (idx t)) +
    3 * (t - (2 ^ idx t + r (idx t))) *
      (2 ^ (idx t + 1) + F (r (idx t + 1)) - F (r (idx t)))
termination_by ⌊6 * t⌋₊
decreasing_by
  · exact floor_lt_floor (abs_nonneg _) (dec_block (idx_spec (not_le.1 h2)).1 h3)
  · exact floor_lt_floor (r_pos _).le (dec_gap (not_le.1 h3)).1
  · exact floor_lt_floor (r_pos _).le (dec_gap (not_le.1 h3)).2

lemma F_low {t : ℝ} (h : t ≤ 1 / 6) : F t = 1 + t := by
  rw [F.eq_def, dite_eq_left h]

lemma F_mid {t : ℝ} (h1 : 1 / 6 ≤ t) (h2 : t ≤ 5 / 6) : F t = 3 * t + 2 / 3 := by
  rcases eq_or_lt_of_le h1 with h | h
  · rw [F_low h.ge, ← h]; norm_num
  · rw [F.eq_def, dite_eq_right (not_le.2 h), dite_eq_left h2]

lemma F_block {n : ℕ} {t : ℝ} (ht : |t - 2 ^ n| ≤ r n) : F t = 2 ^ (n + 1) + F |t - 2 ^ n| := by
  have hp : (1 : ℝ) ≤ 2 ^ n := one_le_pow₀ one_le_two
  obtain ⟨hl, hu⟩ := abs_le.1 ht
  rw [r_eq] at hl
  rcases le_or_gt t (5 / 6) with h56 | h56
  · have hn : n = 0 := by
      by_contra hn
      have : (2 : ℝ) ^ 1 ≤ 2 ^ n := pow_le_pow_right₀ one_le_two (Nat.one_le_iff_ne_zero.2 hn)
      linarith
    subst hn
    have ht' : t = 5 / 6 := by
      norm_num at hl; linarith
    subst ht'
    rw [F_mid (by norm_num) le_rfl]
    have : |(5 / 6 : ℝ) - 2 ^ 0| = 1 / 6 := by
      rw [abs_of_nonpos] <;> norm_num
    rw [this, F_low le_rfl]; norm_num
  · have h1 : (2 : ℝ) ^ (n + 2) + 1 ≤ 6 * t := by rw [pow_add]; linarith
    have h2 : 6 * t < 2 ^ (n + 3) + 1 := by
      rw [r_eq] at hu
      rw [pow_add]; linarith
    have hi := idx_eq h1 h2
    have h6 : ¬t ≤ 1 / 6 := by
      intro h; linarith
    rw [F.eq_def, dite_eq_right h6, dite_eq_right (not_le.2 h56), hi, dite_eq_left (by linarith)]

lemma F_block_left (n : ℕ) : F (2 ^ n + r n) = 2 ^ (n + 1) + F (r n) := by
  have e : |(2 : ℝ) ^ n + r n - 2 ^ n| = r n := by
    rw [add_sub_cancel_left, abs_of_pos (r_pos n)]
  rw [F_block e.le, e]

lemma F_block_right (n : ℕ) : F (2 ^ n - r n) = 2 ^ (n + 1) + F (r n) := by
  have e : |(2 : ℝ) ^ n - r n - 2 ^ n| = r n := by
    rw [sub_sub_cancel_left, abs_neg, abs_of_pos (r_pos n)]
  rw [F_block e.le, e]

lemma gap_length (n : ℕ) : (2 : ℝ) ^ (n + 1) - r (n + 1) = 2 ^ n + r n + 1 / 3 := by
  rw [r_eq, r_eq, pow_succ]; ring

lemma F_gap {n : ℕ} {t : ℝ} (h1 : 2 ^ n + r n ≤ t) (h2 : t ≤ 2 ^ (n + 1) - r (n + 1)) :
    F t = 2 ^ (n + 1) + F (r n) +
      3 * (t - (2 ^ n + r n)) * (2 ^ (n + 1) + F (r (n + 1)) - F (r n)) := by
  have hp : (1 : ℝ) ≤ 2 ^ n := one_le_pow₀ one_le_two
  rcases eq_or_lt_of_le h1 with h | h1'
  · rw [← h, F_block_left]; ring
  rcases eq_or_lt_of_le h2 with h | h2'
  · rw [h, F_block_right, ← h, h, gap_length]
    ring
  rw [gap_length] at h2'
  rw [r_eq] at h1' h2'
  have a : (2 : ℝ) ^ (n + 2) + 1 ≤ 6 * t := by rw [pow_add]; linarith
  have b : 6 * t < 2 ^ (n + 3) + 1 := by rw [pow_add]; linarith
  have hi := idx_eq a b
  have h6 : ¬t ≤ 1 / 6 := by
    intro h; linarith
  have h56 : ¬t ≤ 5 / 6 := by
    intro h; linarith
  have h3 : ¬t ≤ 2 ^ n + r n := by
    rw [r_eq]; exact not_le.2 h1'
  rw [F.eq_def, dite_eq_right h6, dite_eq_right h56, hi, dite_eq_right h3]

lemma F_gt (t : ℝ) (ht : 0 ≤ t) : t < F t := by
  induction h : ⌊6 * t⌋₊ using Nat.strong_induction_on generalizing t with
  | _ k ih =>
    subst h
    have IH : ∀ a : ℝ, 0 ≤ a → a ≤ t - 1 / 6 → a < F a := fun a ha h ↦
      ih _ (floor_lt_floor ha h) a ha rfl
    rcases le_or_gt t (1 / 6) with h6 | h6
    · rw [F_low h6]; linarith
    rcases le_or_gt t (5 / 6) with h56 | h56
    · rw [F_mid h6.le h56]; linarith
    obtain ⟨a, b⟩ := idx_spec h56
    generalize idx t = n at a b
    have hp : (1 : ℝ) ≤ 2 ^ n := one_le_pow₀ one_le_two
    rcases le_or_gt t (2 ^ n + r n) with h3 | h3
    · have hb : |t - 2 ^ n| ≤ r n := by
        rw [abs_le, r_eq]
        rw [r_eq] at h3
        rw [pow_add] at a
        constructor <;> linarith
      rw [F_block hb]
      have := IH _ (abs_nonneg _) (dec_block a h3)
      have := abs_nonneg (t - 2 ^ n)
      have : r n < 2 ^ n := by rw [r_eq]; linarith
      rw [pow_succ]; linarith
    · have h4 : t ≤ 2 ^ (n + 1) - r (n + 1) := by
        have b' : 6 * t < 2 ^ n * 8 + 1 := by
          rw [pow_add] at b; norm_num at b; exact b
        rw [gap_length, r_eq]
        rw [r_eq] at h3
        rcases le_or_gt t (2 ^ n + (2 ^ n / 3 - 1 / 6) + 1 / 3) with h | h
        · exact h
        -- otherwise `t` lies in the next block, against the upper bound on the index
        exfalso
        linarith
      rw [F_gap h3.le h4]
      have d := dec_gap h3
      have A := IH _ (r_pos n).le d.1
      have B := IH _ (r_pos (n + 1)).le d.2
      set u := 3 * (t - (2 ^ n + r n)) with hu
      have hu0 : 0 ≤ u := by rw [hu]; linarith
      have hu1 : u ≤ 1 := by rw [gap_length] at h4; rw [hu]; linarith
      have ht' : t = (1 - u) * (2 ^ n + r n) + u * (2 ^ (n + 1) - r (n + 1)) := by
        rw [gap_length, hu]; ring
      have L : 2 ^ n + r n < 2 ^ (n + 1) + F (r n) := by
        have := r_pos n
        rw [pow_succ]; linarith
      have R : 2 ^ (n + 1) - r (n + 1) < 2 ^ (n + 1) + 2 ^ (n + 1) + F (r (n + 1)) := by
        have := r_pos (n + 1)
        have : (0 : ℝ) < 2 ^ (n + 1) := by positivity
        linarith
      have key : (1 - u) * (2 ^ n + r n) + u * (2 ^ (n + 1) - r (n + 1)) <
          (1 - u) * (2 ^ (n + 1) + F (r n)) +
            u * (2 ^ (n + 1) + 2 ^ (n + 1) + F (r (n + 1))) := by
        rcases eq_or_lt_of_le hu0 with h0 | h0
        · rw [← h0]; simpa using L
        exact add_lt_add_of_le_of_lt (mul_le_mul_of_nonneg_left L.le (by linarith))
          (mul_lt_mul_of_pos_left R h0)
      rw [← ht'] at key
      linarith

lemma continuousOn_F_two : ContinuousOn F (Icc 0 (r 2)) := by
  have e : Icc 0 (r 2) = Icc 0 (1 / 6) ∪ Icc (1 / 6) (5 / 6) ∪ Icc (5 / 6) (7 / 6) := by
    rw [r_two, Icc_union_Icc_eq_Icc (by norm_num) (by norm_num),
      Icc_union_Icc_eq_Icc (by norm_num) (by norm_num)]
  rw [e]
  refine (ContinuousOn.union_of_isClosed ?_ ?_ isClosed_Icc isClosed_Icc).union_of_isClosed ?_
    (isClosed_Icc.union isClosed_Icc) isClosed_Icc
  · exact (continuous_const.add continuous_id).continuousOn.congr fun t ht ↦ F_low ht.2
  · exact ((continuous_const.mul continuous_id).add continuous_const).continuousOn.congr
      fun t ht ↦ F_mid ht.1 ht.2
  · have c : Continuous fun t : ℝ ↦ 2 + (1 + |t - 1|) := by fun_prop
    refine c.continuousOn.congr fun t ht ↦ ?_
    have h1 : |t - 1| ≤ 1 / 6 := by
      rw [abs_le]; constructor <;> linarith [ht.1, ht.2]
    have h2 : |t - 2 ^ 0| ≤ r 0 := by rwa [pow_zero, r_zero]
    rw [F_block h2, pow_zero, F_low h1]; norm_num

lemma continuousOn_F_r (n : ℕ) : ContinuousOn F (Icc 0 (r n)) := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    rcases le_or_gt n 2 with h | h
    · exact continuousOn_F_two.mono (Icc_subset_Icc_right (r_mono h))
    obtain ⟨k, rfl⟩ : ∃ k, n = k + 3 := ⟨n - 3, by omega⟩
    have e1 : r (k + 2) = 2 ^ k + r k := r_add_two k
    have e2 : r (k + 3) = 2 ^ (k + 1) + r (k + 1) := r_add_two (k + 1)
    have l1 : 0 ≤ r (k + 2) := (r_pos _).le
    have l2 : r (k + 2) ≤ 2 ^ (k + 1) - r (k + 1) := by
      rw [gap_length, e1]; linarith
    have l3 : 2 ^ (k + 1) - r (k + 1) ≤ r (k + 3) := by
      rw [e2]; linarith [r_pos (k + 1)]
    have e : Icc 0 (r (k + 3)) = Icc 0 (r (k + 2)) ∪ Icc (r (k + 2)) (2 ^ (k + 1) - r (k + 1)) ∪
        Icc (2 ^ (k + 1) - r (k + 1)) (r (k + 3)) := by
      rw [Icc_union_Icc_eq_Icc l1 l2, Icc_union_Icc_eq_Icc (l1.trans l2) l3]
    rw [e]
    refine (ContinuousOn.union_of_isClosed ?_ ?_ isClosed_Icc isClosed_Icc).union_of_isClosed ?_
      (isClosed_Icc.union isClosed_Icc) isClosed_Icc
    · exact ih _ (by omega)
    · have c : Continuous fun t : ℝ ↦ 2 ^ (k + 1) + F (r k) +
          3 * (t - (2 ^ k + r k)) * (2 ^ (k + 1) + F (r (k + 1)) - F (r k)) := by fun_prop
      refine c.continuousOn.congr fun t ht ↦ ?_
      exact F_gap (e1 ▸ ht.1) ht.2
    · have hb : ∀ t ∈ Icc (2 ^ (k + 1) - r (k + 1)) (r (k + 3)),
          |t - 2 ^ (k + 1)| ≤ r (k + 1) := by
        intro t ht
        rw [abs_le]; constructor <;> linarith [ht.1, ht.2]
      have c : Continuous fun t : ℝ ↦ |t - 2 ^ (k + 1)| := by fun_prop
      have := (ih (k + 1) (by omega)).comp c.continuousOn fun t ht ↦ ⟨abs_nonneg _, hb t ht⟩
      refine (continuousOn_const.add this).congr (f := fun t ↦
        2 ^ (k + 1 + 1) + F |t - 2 ^ (k + 1)|) fun t ht ↦ ?_
      exact F_block (hb t ht)

lemma exists_lt_r (t : ℝ) : ∃ n, t < r n := by
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt (3 * t + 1) (one_lt_two (α := ℝ))
  exact ⟨n, by rw [r_eq]; linarith⟩

lemma continuousOn_F : ContinuousOn F (Ici 0) := by
  intro t ht
  obtain ⟨n, hn⟩ := exists_lt_r t
  refine (continuousOn_F_r n t ⟨ht, hn.le⟩).mono_of_mem_nhdsWithin ?_
  exact mem_of_superset (inter_mem_nhdsWithin (Ici 0) (Iio_mem_nhds hn))
    fun x hx ↦ ⟨hx.1, le_of_lt hx.2⟩

/-- Every positive integer lies in one of the blocks. -/
lemma exists_block (c : ℕ) (hc : 0 < c) : ∃ n, |(c : ℝ) - 2 ^ n| ≤ r n := by
  obtain ⟨L, hL⟩ : ∃ L, L = Nat.log 2 (6 * c) := ⟨_, rfl⟩
  have hL2 : 2 ≤ L := hL ▸ Nat.le_log_of_pow_le one_lt_two (by omega)
  have h1 : 2 ^ L ≤ 6 * c := hL ▸ Nat.pow_log_le_self 2 (by omega)
  have h2 : 6 * c < 2 ^ (L + 1) := hL ▸ Nat.lt_pow_succ_log_self one_lt_two _
  obtain ⟨n, rfl⟩ : ∃ n, L = n + 2 := ⟨L - 2, by omega⟩
  have h3 : 6 * c ≠ 2 ^ (n + 2) := by
    intro h
    have : 3 ∣ 2 ^ (n + 2) := h ▸ ⟨2 * c, by ring⟩
    exact absurd (Nat.prime_three.dvd_of_dvd_pow this) (by decide)
  have e1 : 2 ^ (n + 2) = 4 * 2 ^ n := by rw [pow_add]; ring
  have e2 : 2 ^ (n + 2 + 1) = 8 * 2 ^ n := by rw [pow_add, pow_add]; ring
  have a : 4 * 2 ^ n + 1 ≤ 6 * c := by omega
  have b : 6 * c + 1 ≤ 8 * 2 ^ n := by omega
  have a' : (4 : ℝ) * 2 ^ n + 1 ≤ 6 * c := by exact_mod_cast a
  have b' : (6 : ℝ) * c + 1 ≤ 8 * 2 ^ n := by exact_mod_cast b
  refine ⟨n, ?_⟩
  rw [abs_le, r_eq]
  constructor <;> linarith

/-- A nonzero multiple of `2 ^ m` in the `n`-th block, other than its centre, is far enough
inside the block. -/
lemma nested {e m n : ℕ} (he : 0 < e) (hm : 2 ^ m ∣ e) (h : (e : ℝ) ≤ r n) :
    m < n ∧ (e : ℝ) + r m ≤ r n := by
  have h6 : 6 * e + 1 ≤ 2 ^ (n + 1) := by
    have : (6 : ℝ) * e + 1 ≤ 2 ^ (n + 1) := by unfold r at h; linarith
    exact_mod_cast this
  have hme : 2 ^ m ≤ e := Nat.le_of_dvd he hm
  have hmn : m < n := by
    by_contra hc
    have : 2 ^ n ≤ 2 ^ m := Nat.pow_le_pow_right two_pos (not_lt.1 hc)
    rw [pow_succ] at h6; omega
  refine ⟨hmn, ?_⟩
  obtain ⟨k, rfl⟩ := hm
  obtain ⟨d, rfl⟩ : ∃ d, n = m + d := ⟨n - m, by omega⟩
  have h7 : 2 ^ m * (6 * k) < 2 ^ m * 2 ^ (d + 1) := by
    have e1 : 2 ^ m * 2 ^ (d + 1) = 2 ^ (m + d + 1) := by rw [← pow_add, add_assoc]
    have e2 : 2 ^ m * (6 * k) = 6 * (2 ^ m * k) := by ring
    omega
  have h8 : 6 * k < 2 ^ (d + 1) := Nat.lt_of_mul_lt_mul_left h7
  have h9 : 3 * k ≠ 2 ^ d := by
    intro h
    have : 3 ∣ 2 ^ d := h ▸ ⟨k, rfl⟩
    exact absurd (Nat.prime_three.dvd_of_dvd_pow this) (by decide)
  have h10 : 3 * k + 1 ≤ 2 ^ d := by
    rw [pow_succ] at h8; omega
  have h11 : (3 : ℝ) * k + 1 ≤ 2 ^ d := by exact_mod_cast h10
  have h12 := mul_le_mul_of_nonneg_left h11 (show (0 : ℝ) ≤ 2 ^ m by positivity)
  rw [r_eq, r_eq, pow_add]
  push_cast
  linarith

/-- The map repeats its values modulo `2 ^ m` near multiples of `2 ^ m`. -/
lemma F_congr (c m : ℕ) (hc : 0 < c) (hm : 2 ^ m ∣ c) (t : ℝ) (ht : |t - c| ≤ r m) :
    ∃ z : ℤ, F t - F |t - c| = z * 2 ^ m := by
  induction c using Nat.strong_induction_on generalizing t with
  | _ c ih =>
    obtain ⟨n, hn⟩ := exists_block c hc
    have hrn : r n < 2 ^ n := by
      have : (0 : ℝ) < 2 ^ n := by positivity
      rw [r_eq]; linarith
    by_cases hcn : c = 2 ^ n
    · have hmn : m ≤ n := (Nat.pow_dvd_pow_iff_le_right one_lt_two).1 (hcn ▸ hm)
      have e : (c : ℝ) = 2 ^ n := by exact_mod_cast hcn
      rw [e] at ht ⊢
      refine ⟨2 ^ (n + 1 - m), ?_⟩
      rw [F_block (ht.trans (r_mono hmn))]
      push_cast
      rw [← pow_add, Nat.sub_add_cancel (by omega)]
      ring
    obtain ⟨e, he⟩ : ∃ e : ℕ, e = Int.natAbs ((c : ℤ) - 2 ^ n) := ⟨_, rfl⟩
    have he0 : 0 < e := by
      have : (c : ℤ) ≠ 2 ^ n := by exact_mod_cast hcn
      omega
    have heR : (e : ℝ) = |(c : ℝ) - 2 ^ n| := by
      rw [he, Nat.cast_natAbs]; push_cast; rfl
    have her : (e : ℝ) ≤ r n := heR ▸ hn
    have hem : 2 ^ m ∣ e := by
      have hmn : m ≤ n := by
        by_contra h
        have h1 : 2 ^ n ∣ c := (pow_dvd_pow 2 (by omega)).trans hm
        obtain ⟨k, hk⟩ := h1
        have hb := (abs_le.1 hn)
        have hp : (0 : ℝ) < 2 ^ n := by positivity
        have hk' : (c : ℝ) = 2 ^ n * k := by exact_mod_cast hk
        have k0 : 0 < k := by
          rcases Nat.eq_zero_or_pos k with h | h
          · rw [h, mul_zero] at hk; omega
          · exact h
        have k2 : k < 2 := by
          have : (2 : ℝ) ^ n * k < 2 ^ n * 2 := by linarith [hb.2]
          exact_mod_cast lt_of_mul_lt_mul_left this hp.le
        have : k = 1 := by omega
        rw [this, mul_one] at hk
        exact hcn hk
      have h1 : (2 : ℤ) ^ m ∣ (c : ℤ) := by exact_mod_cast hm
      have h2 : (2 : ℤ) ^ m ∣ 2 ^ n := pow_dvd_pow 2 hmn
      have h3 := dvd_sub h1 h2
      rw [he]
      simpa [Int.natAbs_pow] using Int.natAbs_dvd_natAbs.2 h3
    obtain ⟨hmn, hsum⟩ := nested he0 hem her
    have htn : |t - 2 ^ n| ≤ r n := by
      calc |t - 2 ^ n| ≤ |t - c| + |(c : ℝ) - 2 ^ n| := abs_sub_le _ _ _
        _ ≤ r m + e := add_le_add ht heR.ge
        _ ≤ r n := by linarith
    have hme : (2 : ℝ) ^ m ≤ e := by exact_mod_cast Nat.le_of_dvd he0 hem
    have hrm : r m < 2 ^ m := by
      have : (0 : ℝ) < 2 ^ m := by positivity
      rw [r_eq]; linarith
    have hside : |(|t - 2 ^ n|) - e| = |t - c| := by
      obtain ⟨l, u⟩ := abs_le.1 ht
      rcases le_total ((2 : ℝ) ^ n) c with h | h
      · have e1 : (e : ℝ) = c - 2 ^ n := by rw [heR, abs_of_nonneg (by linarith)]
        rw [abs_of_nonneg (show 0 ≤ t - 2 ^ n by linarith), e1]
        congr 1; ring
      · have e1 : (e : ℝ) = 2 ^ n - c := by
          rw [heR, abs_of_nonpos (by linarith)]; ring
        rw [abs_of_nonpos (show t - 2 ^ n ≤ 0 by linarith), e1, ← abs_neg (t - c)]
        congr 1; ring
    have hec : e < c := by
      have : (e : ℝ) < c := by
        have := (abs_le.1 hn).1
        have : r n * 2 < 2 ^ n := by
          rw [r_eq]; rw [r_eq] at hrn; linarith
        linarith
      exact_mod_cast this
    obtain ⟨z, hz⟩ := ih e hec he0 hem |t - 2 ^ n| (hside ▸ ht)
    rw [hside] at hz
    refine ⟨2 ^ (n + 1 - m) + z, ?_⟩
    rw [F_block htn]
    push_cast
    rw [add_mul, ← pow_add, Nat.sub_add_cancel (by omega)]
    linear_combination hz

/-! ### The parametrisation of the composant -/

/-- The distance from `t` to the multiples of `2 ^ (j + 1)`. -/
def d (j : ℕ) (t : ℝ) : ℝ := ‖(t : AddCircle ((2 : ℝ) ^ (j + 1)))‖

lemma d_nonneg (j : ℕ) (t : ℝ) : 0 ≤ d j t := norm_nonneg _

lemma d_le (j : ℕ) (t : ℝ) : d j t ≤ 2 ^ j := by
  have h := AddCircle.norm_le_half_period ((2 : ℝ) ^ (j + 1)) (x := (t : AddCircle _))
    (by positivity)
  rw [abs_of_pos (by positivity), pow_succ] at h
  unfold d
  rw [pow_succ]; linarith

lemma d_continuous (j : ℕ) : Continuous (d j) :=
  continuous_norm.comp (AddCircle.continuous_mk' _)

lemma d_eq_self {j : ℕ} {t : ℝ} (h0 : 0 ≤ t) (h : t ≤ 2 ^ j) : d j t = t := by
  have := (AddCircle.norm_coe_eq_abs_iff ((2 : ℝ) ^ (j + 1)) (x := t) (by positivity)).2 (by
    rw [abs_of_nonneg h0, abs_of_pos (by positivity), pow_succ]; linarith)
  rw [d, this, abs_of_nonneg h0]

lemma d_eq_abs (j : ℕ) (t : ℝ) :
    d j t = |t - round (((2 : ℝ) ^ (j + 1))⁻¹ * t) * 2 ^ (j + 1)| :=
  AddCircle.norm_eq _

lemma d_periodic (j m : ℕ) (hm : j + 1 ≤ m) (t : ℝ) (z : ℤ) : d j (t + z * 2 ^ m) = d j t := by
  have h : ((z * 2 ^ m : ℝ) : AddCircle ((2 : ℝ) ^ (j + 1))) = 0 := by
    rw [AddCircle.coe_eq_zero_iff]
    refine ⟨z * 2 ^ (m - (j + 1)), ?_⟩
    rw [zsmul_eq_mul]
    push_cast
    rw [mul_assoc, ← pow_add, Nat.sub_add_cancel hm]
  unfold d
  rw [AddCircle.coe_add, h, add_zero]

lemma d_fold {j : ℕ} {x : ℝ} (h0 : 0 ≤ x) (h : x ≤ 2 ^ (j + 1)) :
    d j x = min x (2 ^ (j + 1) - x) := by
  have hp : (0 : ℝ) < 2 ^ (j + 1) := by positivity
  unfold d
  rcases eq_or_lt_of_le h with h' | h'
  · rw [h', AddCircle.coe_period, norm_zero, sub_self, min_eq_right hp.le]
  rw [AddCircle.norm_eq' _ hp, abs_sub_round_eq_min]
  have hf : Int.fract ((((2 : ℝ) ^ (j + 1))⁻¹) * x) = (((2 : ℝ) ^ (j + 1))⁻¹) * x := by
    rw [Int.fract_eq_self]
    refine ⟨mul_nonneg (inv_nonneg.2 hp.le) h0, ?_⟩
    rw [inv_mul_eq_div, div_lt_one hp]; exact h'
  rw [hf, mul_min_of_nonneg _ _ hp.le]
  congr 1
  · field_simp
  · field_simp

lemma d_step (j : ℕ) (t : ℝ) : d j t = min (d (j + 1) t) (2 ^ (j + 1) - d (j + 1) t) := by
  rw [← d_fold (d_nonneg _ _) (d_le _ _)]
  obtain ⟨z, hz⟩ : ∃ z : ℤ, z = round (((2 : ℝ) ^ (j + 1 + 1))⁻¹ * t) := ⟨_, rfl⟩
  have h1 : d j (t - z * 2 ^ (j + 1 + 1)) = d j t := by
    have := d_periodic j (j + 1 + 1) (by omega) t (-z)
    push_cast at this
    rw [neg_mul, ← sub_eq_add_neg] at this
    exact this
  rw [← h1, d_eq_abs (j + 1), ← hz]
  rcases abs_cases (t - z * 2 ^ (j + 1 + 1)) with ⟨h, _⟩ | ⟨h, _⟩
  · rw [h]
  · rw [h]
    unfold d
    rw [AddCircle.coe_neg, norm_neg]

/-- The `j`-th coordinate of the point with parameter `t`. -/
def w (j : ℕ) (t : ℝ) : unitInterval :=
  ⟨d j t / 2 ^ j, div_nonneg (d_nonneg _ _) (by positivity),
    (div_le_one (by positivity)).2 (d_le _ _)⟩

lemma w_continuous (j : ℕ) : Continuous (w j) :=
  ((d_continuous j).div_const _).subtype_mk _

lemma tent_w (j : ℕ) (t : ℝ) : tent (w (j + 1) t) = w j t := by
  apply Subtype.ext
  change min (2 * (d (j + 1) t / 2 ^ (j + 1))) (2 - 2 * (d (j + 1) t / 2 ^ (j + 1))) =
    d j t / 2 ^ j
  rw [d_step j t, ← min_div_div_right (by positivity)]
  congr 1
  · rw [pow_succ]; field_simp
  · rw [pow_succ]; field_simp

/-- The point of the bucket handle with parameter `t`. -/
def q (t : ℝ) : BucketHandle.Space := ⟨fun j ↦ w j t, fun j ↦ tent_w j t⟩

lemma q_continuous : Continuous q :=
  (continuous_pi fun j ↦ w_continuous j).subtype_mk _

lemma w_eq {j : ℕ} {t : ℝ} (h0 : 0 ≤ t) (h : t ≤ 2 ^ j) : (w j t : ℝ) = t / 2 ^ j := by
  change d j t / 2 ^ j = t / 2 ^ j
  rw [d_eq_self h0 h]

lemma q_injOn {t u : ℝ} (ht : 0 ≤ t) (hu : 0 ≤ u) (h : q t = q u) : t = u := by
  obtain ⟨j, hj⟩ := pow_unbounded_of_one_lt (max t u) (one_lt_two (α := ℝ))
  have := congrArg (fun x : BucketHandle.Space ↦ (x.val j : ℝ)) h
  change (w j t : ℝ) = (w j u : ℝ) at this
  rw [w_eq ht ((le_max_left _ _).trans hj.le), w_eq hu ((le_max_right _ _).trans hj.le)] at this
  exact (div_left_inj₀ (by positivity)).1 this

lemma eq_of_le {x y : BucketHandle.Space} {i n : ℕ} (hin : i ≤ n) (h : x.val n = y.val n) :
    x.val i = y.val i := by
  induction n, hin using Nat.le_induction with
  | base => exact h
  | succ n _ ih =>
    apply ih
    rw [← x.property n, ← y.property n, h]

lemma q_zero {p : BucketHandle.Space} (hp : ∀ n : ℕ, p.val n = 0) : q 0 = p := by
  apply Subtype.ext
  funext n
  rw [hp n]
  apply Subtype.ext
  change d n 0 / 2 ^ n = 0
  rw [d_eq_self le_rfl (by positivity), zero_div]

lemma q_mem {p : BucketHandle.Space} (hp : ∀ n : ℕ, p.val n = 0) {t : ℝ} (ht : 0 ≤ t) :
    q t ∈ ComposantOf p := by
  refine ⟨q '' Icc 0 t, isCompact_Icc.image q_continuous,
    (isConnected_Icc ht).image _ q_continuous.continuousOn, ?_,
    ⟨0, ⟨le_rfl, ht⟩, q_zero hp⟩, ⟨t, ⟨ht, le_rfl⟩, rfl⟩⟩
  intro h
  obtain ⟨j, hj⟩ := pow_unbounded_of_one_lt (2 * t) (one_lt_two (α := ℝ))
  obtain ⟨x, hx⟩ := BucketHandle.surjective_projection j 1
  obtain ⟨s, hs, rfl⟩ : x ∈ q '' Icc 0 t := h ▸ mem_univ x
  have h1 : (w j s : ℝ) = 1 := congrArg Subtype.val hx
  rw [w_eq hs.1 (by linarith [hs.2])] at h1
  rw [div_eq_one_iff_eq (by positivity)] at h1
  have : (0 : ℝ) < 2 ^ j := by positivity
  linarith [hs.2]

lemma exists_param {p : BucketHandle.Space} (hp : ∀ n : ℕ, p.val n = 0) {y : BucketHandle.Space}
    (hy : y ∈ ComposantOf p) : ∃ t : ℝ, 0 ≤ t ∧ q t = y := by
  obtain ⟨K, hK, hKc, hne, hpK, hyK⟩ := hy
  let A : ℕ → Set unitInterval := fun j ↦ (fun x : BucketHandle.Space ↦ x.val j) '' K
  have hA : ∀ j, IsPreconnected (A j) := fun j ↦
    hKc.isPreconnected.image _
      ((continuous_apply j).comp continuous_subtypeVal).continuousOn
  have h0 : ∀ j, (0 : unitInterval) ∈ A j := fun j ↦ ⟨p, hpK, hp j⟩
  have hstep : ∀ j, tent '' A (j + 1) = A j := by
    intro j
    simp only [A, image_image]
    exact image_congr fun x _ ↦ x.property j
  have hN : ∃ N, ∀ j, N ≤ j → BucketHandle.midpoint ∉ A j := by
    by_contra h
    push Not at h
    have hall : ∀ i, A i = univ := by
      intro i
      obtain ⟨j, hij, hm⟩ := h (i + 1)
      obtain ⟨k, rfl⟩ : ∃ k, j = k + 1 := ⟨j - 1, by omega⟩
      have hk : A k = univ := by
        rw [← hstep k]
        exact tent_image_eq_univ_of_left (hA _) (h0 _) hm
      have down : ∀ a b, a ≤ b → A b = univ → A a = univ := by
        intro a b hab
        induction b, hab using Nat.le_induction with
        | base => exact id
        | succ b _ ih =>
          intro hb
          apply ih
          rw [← hstep b, hb, image_univ]
          exact surjective_tent.range_eq
      exact down i k (by omega) hk
    apply hne
    apply eq_univ_of_forall
    intro x
    have hx : ∀ n, ∃ k ∈ K, k.val n = x.val n := fun n ↦
      show x.val n ∈ A n from hall n ▸ mem_univ _
    choose k hkK hk using hx
    have hlim : Tendsto k atTop (𝓝 x) := by
      rw [tendsto_subtype_rng, tendsto_pi_nhds]
      intro i
      refine tendsto_const_nhds.congr' ?_
      filter_upwards [eventually_ge_atTop i] with n hn
      exact (eq_of_le hn (hk n)).symm
    exact hK.isClosed.mem_of_tendsto hlim (Eventually.of_forall hkK)
  obtain ⟨N, hN⟩ := hN
  have hlt : ∀ j, N ≤ j → (y.val j : ℝ) < 1 / 2 := by
    intro j hj
    by_contra h
    exact hN j hj ((hA j).Icc_subset (h0 j) ⟨y, hyK, rfl⟩ ⟨bot_le, not_lt.1 h⟩)
  have hdouble : ∀ k, (y.val (N + k) : ℝ) * 2 ^ (N + k) = y.val N * 2 ^ N := by
    intro k
    induction k with
    | zero => rfl
    | succ k ih =>
      have h1 := congrArg Subtype.val (y.property (N + k))
      change (tent (y.val (N + k + 1)) : ℝ) = y.val (N + k) at h1
      rw [tent_of_le_half _ (hlt _ (by omega)).le] at h1
      rw [← ih, ← h1, ← add_assoc, pow_succ]
      ring
  obtain ⟨t, ht⟩ : ∃ t : ℝ, t = y.val N * 2 ^ N := ⟨_, rfl⟩
  have ht0 : 0 ≤ t := ht ▸ mul_nonneg (y.val N).property.1 (by positivity)
  refine ⟨t, ht0, ?_⟩
  apply Subtype.ext
  funext j
  refine eq_of_le (x := q t) (y := y) (Nat.le_add_left j N) ?_
  apply Subtype.ext
  change (w (N + j) t : ℝ) = y.val (N + j)
  have htb : t ≤ 2 ^ (N + j) := by
    have h1 : (y.val N : ℝ) * 2 ^ N ≤ 1 * 2 ^ N :=
      mul_le_mul_of_nonneg_right (y.val N).property.2 (by positivity)
    have h2 : (2 : ℝ) ^ N ≤ 2 ^ (N + j) := pow_le_pow_right₀ one_le_two (Nat.le_add_right _ _)
    linarith
  rw [w_eq ht0 htb, div_eq_iff (by positivity), hdouble, ht]

/-! ### The fixed-point-free map -/

/-- Each coordinate of `q (F t)` depends locally on one coordinate of `q t`. -/
lemma w_F (j m : ℕ) (hjm : j + 1 ≤ m) (t : ℝ) (ht : 0 ≤ t)
    (h : d (m - 1) t < r m) : w j (F t) = w j (F (d (m - 1) t)) := by
  have hm : m - 1 + 1 = m := by omega
  obtain ⟨k, hk⟩ : ∃ k : ℤ, k = round (((2 : ℝ) ^ m)⁻¹ * t) := ⟨_, rfl⟩
  have hs : d (m - 1) t = |t - k * 2 ^ m| := by rw [d_eq_abs, hm, ← hk]
  have hk0 : 0 ≤ k := by
    rw [hk, round_eq]
    apply Int.floor_nonneg.2
    have : 0 ≤ ((2 : ℝ) ^ m)⁻¹ * t := mul_nonneg (by positivity) ht
    linarith
  obtain ⟨a, rfl⟩ := Int.eq_ofNat_of_zero_le hk0
  push_cast at hs
  rcases Nat.eq_zero_or_pos a with ha | ha
  · rw [ha] at hs
    rw [hs, Nat.cast_zero, zero_mul, sub_zero, abs_of_nonneg ht]
  have hc : ((a * 2 ^ m : ℕ) : ℝ) = a * 2 ^ m := by push_cast; ring
  obtain ⟨z, hz⟩ := F_congr (a * 2 ^ m) m (Nat.mul_pos ha (by positivity))
    (dvd_mul_left _ _) t (by rw [hc, ← hs]; exact h.le)
  rw [hc, ← hs] at hz
  apply Subtype.ext
  change d j (F t) / 2 ^ j = d j (F (d (m - 1) t)) / 2 ^ j
  have e : F t = F (d (m - 1) t) + z * 2 ^ m := by linarith
  rw [e, d_periodic j m hjm]

theorem disproved : ¬ Lewis40MankaBucketHandleEndpointComposantFpp := by
  intro H
  have hp : ∀ n : ℕ, (q 0).val n = 0 := by
    intro n
    apply Subtype.ext
    change d n 0 / 2 ^ n = 0
    rw [d_eq_self le_rfl (by positivity), zero_div]
  have hpar : ∀ y : ↥(ComposantOf (q 0)), ∃ t : ℝ, 0 ≤ t ∧ q t = y.val := fun y ↦
    exists_param hp y.property
  choose τ hτ0 hτ using hpar
  have hF0 : ∀ t, 0 ≤ t → 0 ≤ F t := fun t ht ↦ ht.trans (F_gt t ht).le
  let f : ↥(ComposantOf (q 0)) → ↥(ComposantOf (q 0)) := fun y ↦
    ⟨q (F (τ y)), q_mem hp (hF0 _ (hτ0 y))⟩
  have hf : Continuous f := by
    refine Continuous.subtype_mk ?_ _
    refine Continuous.subtype_mk ?_ _
    refine continuous_pi fun j ↦ ?_
    rw [continuous_iff_continuousAt]
    intro y₀
    obtain ⟨n, hn⟩ := exists_lt_r (τ y₀)
    obtain ⟨m, hjm, hm⟩ : ∃ m, j + 1 ≤ m ∧ τ y₀ < r m :=
      ⟨max (j + 1) n, le_max_left _ _, hn.trans_le (r_mono (le_max_right _ _))⟩
    let s : ↥(ComposantOf (q 0)) → ℝ := fun y ↦ 2 ^ (m - 1) * (y.val.val (m - 1) : ℝ)
    have hs : Continuous s :=
      continuous_const.mul (continuous_subtypeVal.comp
        ((continuous_apply (m - 1)).comp (continuous_subtypeVal.comp continuous_subtypeVal)))
    have hsd : ∀ y, s y = d (m - 1) (τ y) := by
      intro y
      have h1 : (y.val.val (m - 1) : ℝ) = d (m - 1) (τ y) / 2 ^ (m - 1) := by
        rw [← hτ y]; rfl
      simp only [s, h1]
      field_simp
    have hg : Continuous fun y ↦ w j (F (s y)) :=
      (w_continuous j).comp (continuousOn_F.comp_continuous hs fun y ↦ by
        rw [hsd]; exact d_nonneg _ _)
    have hs0 : s y₀ < r m := by
      rw [hsd, d_eq_self (hτ0 y₀)]
      · exact hm
      have e : (2 : ℝ) ^ m = 2 ^ (m - 1) * 2 := by
        rw [← pow_succ, Nat.sub_add_cancel (by omega)]
      have : (0 : ℝ) < 2 ^ (m - 1) := by positivity
      rw [r_eq, e] at hm
      linarith
    refine hg.continuousAt.congr ?_
    filter_upwards [(isOpen_lt hs continuous_const).mem_nhds hs0] with y hy
    rw [hsd] at hy ⊢
    exact (w_F j m hjm (τ y) (hτ0 y) hy).symm
  obtain ⟨y, hy⟩ := H (q 0) hp f hf
  have h1 : q (F (τ y)) = q (τ y) := (congrArg Subtype.val hy).trans (hτ y).symm
  exact (F_gt _ (hτ0 y)).ne' (q_injOn (hF0 _ (hτ0 y)) (hτ0 y) h1)

end

end TopologyByExample.OpenProblems.Resolved.TbeOp2931
