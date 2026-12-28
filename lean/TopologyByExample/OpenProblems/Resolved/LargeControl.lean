/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LargeMass
public import Mathlib.Order.Preorder.Finite
public import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Control by finitely many points

Let T be a bounded operator on the space of continuous real functions on a compact space K which
tends to 0 on bounded sequences with pairwise disjoint supports. Then there are finitely many points
of K such that every function with values in [0, 1] on which |T|ₓ is small for each of these points
x satisfies |T|ₓ(f) ≤ 1/2 for all points x of K.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.LargeIndecomposable

variable {K : Type} [TopologicalSpace K] [CompactSpace K] {T : C(K, ℝ) →L[ℝ] C(K, ℝ)}

theorem absVal_const_le {φ : C(K, ℝ) →L[ℝ] ℝ} {c : ℝ} (hc : 0 ≤ c) :
    absVal φ (ContinuousMap.const K c) ≤ ‖φ‖ * c := by
  refine (absVal_le_norm fun _ => hc).trans (mul_le_mul_of_nonneg_left ?_ (norm_nonneg _))
  exact (ContinuousMap.norm_le _ hc).mpr fun x => by simp [abs_of_nonneg hc]

/-- Comparison of the values on functions one of which is close to the other. -/
theorem absVal_le_of_gap (x : K) {e H f : C(K, ℝ)} {b ε : ℝ} (hb : 0 ≤ b) (he : ∀ y, 0 ≤ e y)
    (hH : ∀ y, 0 ≤ H y) (hef : ∀ y, e y ≤ f y) (hg : absVal (ev T x) (gap b H f) ≤ ε) :
    absVal (ev T x) e ≤ absVal (ev T x) (e ⊓ H) + (ε + ‖T‖ * b) := by
  have h0 (y : K) : 0 ≤ (e ⊓ H) y := le_min (he y) (hH y)
  have h1 (y : K) : e y ≤ (e ⊓ H + (gap b H f + ContinuousMap.const K b)) y := by
    change e y ≤ min (e y) (H y) + (gap b H f y + b)
    have h2 := gap_nonneg b H f y
    rcases le_total (e y) (H y) with h | h
    · rw [min_eq_left h]
      linarith
    · rw [min_eq_right h]
      exact (hef y).trans (le_gap b H f y)
  refine (absVal_mono he h1).trans ?_
  rw [absVal_add h0 fun y => add_nonneg (gap_nonneg b H f y) hb,
    absVal_add (gap_nonneg b H f) fun _ => hb]
  refine add_le_add_right (add_le_add hg ((absVal_const_le hb).trans ?_)) _
  exact mul_le_mul_of_nonneg_right (norm_ev_le T x) hb

/-- A function which nearly contains all terms of a tail of a sequence. -/
theorem SmallOnDisjoint.exists_hull (hT : SmallOnDisjoint T) {f : ℕ → C(K, ℝ)}
    (h0 : ∀ n x, 0 ≤ f n x) (h1 : ∀ n x, f n x ≤ 1) (k : ℕ) {θ : ℝ} (hθ : 0 < θ) :
    ∃ H : C(K, ℝ), (∀ x, 0 ≤ H x) ∧ (∀ x, H x ≤ 1) ∧
      (∃ n, ∀ x, H x ≤ ∑ j ∈ Finset.range n, f (k + j) x) ∧
      ∀ j ≥ k, ∀ x, ∀ e : C(K, ℝ), (∀ y, 0 ≤ e y) → (∀ y, e y ≤ f j y) →
        absVal (ev T x) e ≤ absVal (ev T x) (e ⊓ H) + θ := by
  let G : ℕ → C(K, ℝ) := fun n => Nat.rec (f k) (fun n g => g ⊔ f (k + (n + 1))) n
  have hG (n : ℕ) : G (n + 1) = G n ⊔ f (k + (n + 1)) := rfl
  have hG0 (n : ℕ) (x : K) : 0 ≤ G n x := by
    induction n with
    | zero => exact h0 k x
    | succ n ih => exact ih.trans (le_max_left _ _)
  have hG1 (n : ℕ) (x : K) : G n x ≤ 1 := by
    induction n with
    | zero => exact h1 k x
    | succ n ih => exact max_le ih (h1 _ x)
  have hGm (n : ℕ) (x : K) : G n x ≤ G (n + 1) x := le_max_left _ _
  have hGs (n : ℕ) (x : K) : G n x ≤ ∑ j ∈ Finset.range (n + 1), f (k + j) x := by
    induction n with
    | zero => simp [G]
    | succ n ih =>
      rw [Finset.sum_range_succ]
      refine max_le (ih.trans (le_add_of_nonneg_right (h0 _ x))) (le_add_of_nonneg_left ?_)
      exact Finset.sum_nonneg fun j _ => h0 _ x
  have hfG (n m : ℕ) (hnm : n ≤ m) (x : K) : f (k + n) x ≤ G m x := by
    have h2 : f (k + n) x ≤ G n x := by
      cases n with
      | zero => exact le_rfl
      | succ n => exact le_max_right _ _
    exact h2.trans (monotone_nat_of_le_succ (f := fun n => G n x) (fun n => hGm n x) hnm)
  have hT0 := norm_nonneg T
  have hb : 0 < θ / (8 * (‖T‖ + 1)) := by positivity
  obtain ⟨n, hn⟩ := hT.exists_gap hG0 hG1 hGm hb (half_pos hθ)
  refine ⟨G n, hG0 n, hG1 n, ⟨n + 1, hGs n⟩, fun j hj x e he hej => ?_⟩
  refine (absVal_le_of_gap (T := T) x (f := f j) (mul_pos four_pos hb).le he (hG0 n) hej ?_).trans
    (add_le_add_right (?_ : θ / 2 + _ ≤ _) _)
  · refine (absVal_mono (gap_nonneg _ _ _) fun y => ?_).trans
      (hn (max n (j - k)) (le_max_left _ _) x)
    refine max_le_max_right 0 (sub_le_sub_right (sub_le_sub_right ?_ _) _)
    have := hfG (j - k) (max n (j - k)) (le_max_right _ _) y
    rwa [Nat.add_sub_cancel' hj] at this
  · have : ‖T‖ * (4 * (θ / (8 * (‖T‖ + 1)))) ≤ θ / 2 := by
      rw [show ‖T‖ * (4 * (θ / (8 * (‖T‖ + 1)))) = (‖T‖ * θ) / (2 * (‖T‖ + 1)) by
        field_simp; ring, div_le_div_iff₀ (by positivity) two_pos]
      nlinarith
    linarith

/-- Control by finitely many points. -/
theorem SmallOnDisjoint.exists_control (hT : SmallOnDisjoint T) :
    ∃ Q : Finset K, ∃ δ > 0, ∀ f : C(K, ℝ), (∀ x, 0 ≤ f x) → (∀ x, f x ≤ 1) →
      (∀ x ∈ Q, absVal (ev T x) f ≤ δ) → ∀ x, absVal (ev T x) f ≤ 1 / 2 := by
  classical
  by_contra! H
  obtain ⟨s, hs, hs'⟩ := exists_seq_of_forall_finset_exists
    (P := fun a : C(K, ℝ) × K × ℝ => (∀ x, 0 ≤ a.1 x) ∧ (∀ x, a.1 x ≤ 1) ∧
      1 / 2 < absVal (ev T a.2.1) a.1 ∧ 0 < a.2.2)
    (r := fun a b => absVal (ev T a.2.1) b.1 ≤ b.2.2 ∧ b.2.2 ≤ a.2.2 / 2) fun s hs => by
      obtain ⟨δ, hδ, hδ'⟩ : ∃ δ > 0, ∀ a ∈ s, δ ≤ a.2.2 / 2 := by
        rcases s.eq_empty_or_nonempty with rfl | hne
        · exact ⟨1, one_pos, by simp⟩
        · obtain ⟨a, ha, ha'⟩ := s.exists_min_image (fun a => a.2.2) hne
          exact ⟨a.2.2 / 2, half_pos (hs a ha).2.2.2, fun b hb => by linarith [ha' b hb]⟩
      obtain ⟨f, h0, h1, h2, x, hx⟩ := H (s.image fun a => a.2.1) δ hδ
      exact ⟨(f, x, δ), ⟨h0, h1, hx, hδ⟩, fun a ha =>
        ⟨h2 _ (Finset.mem_image_of_mem (fun a : C(K, ℝ) × K × ℝ => a.2.1) ha), hδ' a ha⟩⟩
  let f : ℕ → C(K, ℝ) := fun n => (s n).1
  let x : ℕ → K := fun n => (s n).2.1
  let δ : ℕ → ℝ := fun n => (s n).2.2
  have h0 (n : ℕ) (y : K) : 0 ≤ f n y := (hs n).1 y
  have h1 (n : ℕ) (y : K) : f n y ≤ 1 := (hs n).2.1 y
  have hx (n : ℕ) : 1 / 2 < absVal (ev T (x n)) (f n) := (hs n).2.2.1
  have hδ (n : ℕ) : 0 < δ n := (hs n).2.2.2
  have hf (i k : ℕ) (h : i < k) : absVal (ev T (x i)) (f k) ≤ δ k := (hs' i k h).1
  have hδ2 (n : ℕ) : δ (n + 1) ≤ δ n / 2 := (hs' n (n + 1) n.lt_succ_self).2
  have hδlim : Tendsto δ atTop (𝓝 0) := by
    have h2 (n : ℕ) : δ n ≤ δ 0 * (1 / 2) ^ n := by
      induction n with
      | zero => simp
      | succ n ih =>
        rw [pow_succ]
        linarith [hδ2 n]
    refine squeeze_zero (fun n => (hδ n).le) h2 ?_
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (r := (1 / 2 : ℝ)) (by norm_num)
      (by norm_num)).const_mul (δ 0)
  have hδs (k n : ℕ) : ∑ j ∈ Finset.range n, δ (k + j) ≤ 2 * δ k - 2 * δ (k + n) := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Finset.sum_range_succ]
      have := hδ2 (k + n)
      rw [← add_assoc]
      linarith
  have hpow (p : ℕ) : (0 : ℝ) < (1 / 2) ^ (p + 4) := by positivity
  choose G hG0 hG1 hG2 hG3 using fun p : ℕ => hT.exists_hull h0 h1 p (hpow p)
  have hGx (i p : ℕ) (hip : i < p) : absVal (ev T (x i)) (G p) ≤ 2 * δ p := by
    obtain ⟨n, hn⟩ := hG2 p
    have h2 := absVal_mono (φ := ev T (x i)) (hG0 p)
      (f' := ∑ j ∈ Finset.range n, f (p + j)) fun y => by
        rw [ContinuousMap.sum_apply]
        exact hn y
    rw [absVal_sum _ fun j y => h0 (p + j) y] at h2
    refine h2.trans ((Finset.sum_le_sum fun j _ => hf i (p + j) (by lia)).trans ?_)
    linarith [hδs p n, hδ (p + n)]
  let I : ℕ → C(K, ℝ) := fun p => Nat.rec (G 0) (fun p g => g ⊓ G (p + 1)) p
  have hI (p : ℕ) : I (p + 1) = I p ⊓ G (p + 1) := rfl
  have hI0 (p : ℕ) (y : K) : 0 ≤ I p y := by
    induction p with
    | zero => exact hG0 0 y
    | succ p ih => exact le_min ih (hG0 _ y)
  have hIG (p : ℕ) (y : K) : I p y ≤ G p y := by
    cases p with
    | zero => exact le_rfl
    | succ p => exact min_le_right _ _
  have hI1 (p : ℕ) (y : K) : I p y ≤ 1 := (hIG p y).trans (hG1 p y)
  have hfI (p j : ℕ) (hj : p ≤ j) (y : K) : absVal (ev T y) (f j) ≤
      absVal (ev T y) (f j ⊓ I p) + (1 / 8 - (1 / 2) ^ (p + 4)) := by
    induction p with
    | zero =>
      refine (hG3 0 j (Nat.zero_le _) y (f j) (h0 j) fun _ => le_rfl).trans (add_le_add_right ?_ _)
      norm_num
    | succ p ih =>
      have h2 := hG3 (p + 1) j hj y (f j ⊓ I p) (fun z => le_min (h0 j z) (hI0 p z))
        fun z => min_le_left _ _
      rw [inf_assoc, ← hI] at h2
      have h3 := ih (by lia)
      have h4 : ((1 / 2 : ℝ)) ^ (p + 1 + 4) = (1 / 2) ^ (p + 4) / 2 := by ring
      linarith
  have hT0 := norm_nonneg T
  have hb : 0 < 1 / (64 * (‖T‖ + 1)) := by positivity
  obtain ⟨p, hp⟩ := hT.exists_gap (F := fun p => ContinuousMap.const K 1 - I p)
    (fun n y => sub_nonneg.mpr (hI1 n y)) (fun n y => sub_le_self _ (hI0 n y))
    (fun n y => sub_le_sub_left (min_le_left _ _ : (I n ⊓ G (n + 1)) y ≤ I n y) _)
    hb (ε := 1 / 16) (by norm_num)
  have h2 : 3 / 8 < absVal (ev T (x p)) (I p) := by
    have h3 := hfI p p le_rfl (x p)
    have h4 := absVal_mono (φ := ev T (x p)) (f := f p ⊓ I p) (f' := I p)
      (fun y => le_min (h0 p y) (hI0 p y)) fun y => min_le_right _ _
    linarith [hx p, hpow p]
  obtain ⟨q, hq, hq'⟩ := ((hδlim.eventually_lt_const (u := 1 / 32) (by norm_num)).and
    (eventually_gt_atTop p)).exists
  have h3 : absVal (ev T (x p)) (I q) ≤ 1 / 16 :=
    (absVal_mono (hI0 q) (hIG q)).trans ((hGx p q hq').trans (by linarith))
  have h4 : absVal (ev T (x p)) (gap (4 * (1 / (64 * (‖T‖ + 1)))) (I q) (I p)) ≤ 1 / 16 := by
    convert hp q hq'.le (x p) using 2
    ext y
    change max (I p y - I q y - _) 0 = max (1 - I q y - (1 - I p y) - _) 0
    congr 2
    ring
  have h5 := absVal_le_of_gap (T := T) (x p) (mul_pos four_pos hb).le (hI0 p) (hI0 q)
    (fun _ => le_rfl) h4
  have h6 := absVal_mono (φ := ev T (x p)) (f := I p ⊓ I q) (f' := I q)
    (fun y => le_min (hI0 p y) (hI0 q y)) fun y => min_le_right _ _
  have h7 : ‖T‖ * (4 * (1 / (64 * (‖T‖ + 1)))) ≤ 1 / 16 := by
    rw [show ‖T‖ * (4 * (1 / (64 * (‖T‖ + 1)))) = ‖T‖ / (16 * (‖T‖ + 1)) by field_simp; ring,
      div_le_div_iff₀ (by positivity) (by norm_num)]
    linarith
  linarith

end TopologyByExample.OpenProblems.Resolved.LargeIndecomposable
