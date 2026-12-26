/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.OpenProblems.Resolved.PathEvaluation
import TopologyByExample.OpenProblems.Resolved.PlaneHoles
import Mathlib.Tactic

/-!
# A stable identity and an open map which is not stable

Cook asked in the Houston Problem Book (Problem 17) whether there is a continuum `X` whose
identity is strongly homotopically stable at all points, together with an open map of a continuum
onto `X` which is not. Let `X` be a square without the interiors of disjoint diamonds, such that
every neighbourhood of every point of `X` contains one of the diamonds. The identity of `X` is
stable since the diamonds are arbitrarily small. Any two points `x` and `y` of `X` are joined by a
path of length at most `12 * dist x y`: one goes along a horizontal and a vertical line, with
detours along the boundaries of the diamonds. So the evaluation of paths of bounded speed is an
open map onto `X` which is not stable.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.RigidCarpet

open PlaneHoles PathEvaluation

/-! ### The holes -/

private theorem exists_greedy {α : Type*} {Q : ℕ → Finset α → α → Prop}
    (h : ∀ n s, ∃ y, Q n s y) :
    ∃ f : ℕ → α, ∀ n, ∃ s : Finset α, Q n s (f n) ∧ ∀ y, y ∈ s ↔ ∃ m < n, f m = y := by
  classical
  choose y hy using h
  let S (n : ℕ) : Finset α := Nat.rec ∅ (fun n s ↦ insert (y n s) s) n
  refine ⟨fun n ↦ y n (S n), fun n ↦ ⟨S n, hy _ _, ?_⟩⟩
  induction n with
  | zero => intro z; simp [S]
  | succ n ih =>
    intro z
    change z ∈ insert (y n (S n)) (S n) ↔ _
    rw [Finset.mem_insert, ih]
    constructor
    · rintro (rfl | ⟨m, hm, rfl⟩)
      · exact ⟨n, Nat.lt_succ_self n, rfl⟩
      · exact ⟨m, hm.trans (Nat.lt_succ_self n), rfl⟩
    · rintro ⟨m, hm, rfl⟩
      rcases (Nat.lt_succ_iff.1 hm).lt_or_eq with h | rfl
      · exact Or.inr ⟨m, h, rfl⟩
      · exact Or.inl rfl

private theorem continuous_size (c : ℂ) : Continuous fun z ↦ size (z - c) := by
  unfold size; fun_prop

private theorem size_nonneg (z : ℂ) : 0 ≤ size z := by unfold size; positivity

/-- The open unit square. -/
private def Inner : Set ℂ := {z | (0 < z.re ∧ z.re < 1) ∧ 0 < z.im ∧ z.im < 1}

private theorem isOpen_inner : IsOpen Inner := by
  have : Inner = Complex.re ⁻¹' Ioo 0 1 ∩ Complex.im ⁻¹' Ioo 0 1 := by ext; rfl
  rw [this]
  exact (isOpen_Ioo.preimage Complex.continuous_re).inter
    (isOpen_Ioo.preimage Complex.continuous_im)

/-- Disjoint diamonds which are small and close to every point. -/
private structure Holes where
  c : ℕ → ℂ
  r : ℕ → ℝ
  inner : ∀ i z, size (z - c i) ≤ r i → z ∈ Inner
  disjoint : ∀ i j z, size (z - c i) ≤ r i → size (z - c j) ≤ r j → i = j
  ne_zero : ∀ i, r i ≠ 0
  dense : ∀ U : Set ℂ, IsOpen U → ∀ a ∈ U, (∃ i, 0 < r i ∧ ∀ z, size (z - c i) ≤ r i → z ∈ U) ∨
    ∃ n, ∃ V ⊆ U, IsOpen V ∧ a ∈ V ∧ ∀ z ∈ V ∩ Inner, ∃ i < n, size (z - c i) ≤ r i

private theorem nonempty_holes : Nonempty Holes := by
  obtain ⟨B, hBc, -, hB⟩ := exists_countable_basis ℂ
  obtain ⟨b, hb, -⟩ := hB.exists_subset_of_mem_open (mem_univ (0 : ℂ)) isOpen_univ
  obtain ⟨U, rfl⟩ := hBc.exists_eq_range ⟨b, hb⟩
  have hU (n) : IsOpen (U n) := hB.isOpen ⟨n, rfl⟩
  let Q (n : ℕ) (s : Finset (ℂ × ℝ)) (y : ℂ × ℝ) : Prop :=
    (∀ z, size (z - y.1) ≤ y.2 → z ∈ Inner ∧ ∀ p ∈ s, ¬ size (z - p.1) ≤ p.2) ∧ y.2 ≠ 0 ∧
      ((0 < y.2 ∧ ∀ z, size (z - y.1) ≤ y.2 → z ∈ U n) ∨
        ∀ z ∈ U n ∩ Inner, ∃ p ∈ s, size (z - p.1) ≤ p.2)
  have hQ (n s) : ∃ y, Q n s y := by
    by_cases h : ∀ z ∈ U n ∩ Inner, ∃ p ∈ s, size (z - p.1) ≤ p.2
    · exact ⟨(0, -1), fun z hz ↦ absurd (size_nonneg (z - 0)) (by
        change size (z - 0) ≤ -1 at hz; linarith), by norm_num, Or.inr h⟩
    · push Not at h
      obtain ⟨z, hz, hzs⟩ := h
      have hO : IsOpen ((U n ∩ Inner) ∩ ⋂ p ∈ s, {w : ℂ | p.2 < size (w - p.1)}) :=
        ((hU n).inter isOpen_inner).inter (isOpen_biInter_finset fun p _ ↦
          isOpen_lt continuous_const (continuous_size p.1))
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hO z ⟨hz, mem_iInter₂.2 hzs⟩
      have key (w : ℂ) (hw : size (w - z) ≤ ε / 2) := hball (show w ∈ Metric.ball z ε by
        rw [Metric.mem_ball, dist_eq_norm]
        exact ((Complex.norm_le_abs_re_add_abs_im _).trans hw).trans_lt (half_lt_self hε))
      exact ⟨(z, ε / 2), fun w hw ↦ ⟨(key w hw).1.2, fun p hp ↦
        not_le.2 (mem_iInter₂.1 (key w hw).2 p hp)⟩, (half_pos hε).ne',
        Or.inl ⟨half_pos hε, fun w hw ↦ (key w hw).1.1⟩⟩
  obtain ⟨f, hf⟩ := exists_greedy hQ
  have hlt (i j : ℕ) (hij : i < j) (z : ℂ) (hi : size (z - (f i).1) ≤ (f i).2)
      (hj : size (z - (f j).1) ≤ (f j).2) : False := by
    obtain ⟨s, hs, hs'⟩ := hf j
    exact (hs.1 z hj).2 (f i) ((hs' _).2 ⟨i, hij, rfl⟩) hi
  refine ⟨⟨fun i ↦ (f i).1, fun i ↦ (f i).2, fun i z hz ↦ ?_, fun i j z hi hj ↦ ?_, fun i ↦ ?_,
    fun V hV a ha ↦ ?_⟩⟩
  · obtain ⟨s, hs, -⟩ := hf i
    exact (hs.1 z hz).1
  · rcases lt_trichotomy i j with h | h | h
    · exact (hlt i j h z hi hj).elim
    · exact h
    · exact (hlt j i h z hj hi).elim
  · obtain ⟨s, hs, -⟩ := hf i
    exact hs.2.1
  · obtain ⟨_, ⟨n, rfl⟩, han, hnV⟩ := hB.exists_subset_of_mem_open ha hV
    obtain ⟨s, hs, hs'⟩ := hf n
    rcases hs.2.2 with h | h
    · exact Or.inl ⟨n, h.1, fun z hz ↦ hnV (h.2 z hz)⟩
    · refine Or.inr ⟨n, U n, hnV, hU n, han, fun z hz ↦ ?_⟩
      obtain ⟨p, hp, hpz⟩ := h z hz
      obtain ⟨m, hm, rfl⟩ := (hs' p).1 hp
      exact ⟨m, hm, hpz⟩

/-! ### Detours -/

/-- Functions with disjoint supports which do not increase distances can be put together. -/
private theorem exists_glue (w : ℕ → ℝ → ℝ) (hw : ∀ i s t, |w i s - w i t| ≤ |s - t|)
    (hd : ∀ i j t, w i t ≠ 0 → w j t ≠ 0 → i = j) :
    ∃ W : ℝ → ℝ, (∀ s t, |W s - W t| ≤ 2 * |s - t|) ∧
      ∀ t, (∃ i, w i t ≠ 0 ∧ W t = w i t) ∨ ((∀ i, w i t = 0) ∧ W t = 0) := by
  have h (t : ℝ) : ∃ y, (∃ i, w i t ≠ 0 ∧ y = w i t) ∨ ((∀ i, w i t = 0) ∧ y = 0) := by
    by_cases h : ∃ i, w i t ≠ 0
    · obtain ⟨i, hi⟩ := h; exact ⟨_, Or.inl ⟨i, hi, rfl⟩⟩
    · push Not at h; exact ⟨0, Or.inr ⟨h, rfl⟩⟩
  choose W hW using h
  refine ⟨W, fun s t ↦ ?_, hW⟩
  have h0 := abs_nonneg (s - t)
  rcases hW s with ⟨i, hi, hi'⟩ | ⟨hs, hs'⟩ <;> rcases hW t with ⟨j, hj, hj'⟩ | ⟨ht, ht'⟩
  · rw [hi', hj']
    by_cases hij : i = j
    · subst hij; linarith [hw i s t]
    · have h1 : w i t = 0 := by by_contra h; exact hij (hd i j t h hj)
      have h2 : w j s = 0 := by by_contra h; exact hij (hd i j s hi h)
      have h3 := hw i s t
      have h4 := hw j s t
      rw [h1, sub_zero] at h3
      rw [h2, zero_sub] at h4
      calc |w i s - w j t| ≤ |w i s| + |-w j t| := by rw [sub_eq_add_neg]; exact abs_add_le _ _
        _ ≤ _ := by linarith
  · rw [hi', ht', ← ht i]; linarith [hw i s t]
  · rw [hs', hj', ← hs j]; linarith [hw j s t]
  · rw [hs', ht', sub_self, abs_zero]; linarith

/-- A line with detours around disjoint diamonds. -/
private theorem exists_line {a b r : ℕ → ℝ}
    (hd : ∀ i j s t, |s - a i| + |t - b i| ≤ r i → |s - a j| + |t - b j| ≤ r j → i = j) (y : ℝ) :
    ∃ h : ℝ → ℝ, (∀ s t, |h s - h t| ≤ 2 * |s - t|) ∧
      (∀ t, (h t = y ∧ ∀ i, ¬ |t - a i| + |y - b i| < r i) ∨
        ∃ i, 0 < r i ∧ |t - a i| + |h t - b i| = r i) ∧
      ∀ t, (∀ i, ¬ |t - a i| + |y - b i| < r i) → h t = y := by
  classical
  let m (i : ℕ) (t : ℝ) : ℝ := max 0 (r i - |y - b i| - |t - a i|)
  let w (i : ℕ) (t : ℝ) : ℝ := if b i ≤ y then m i t else -m i t
  have hm (i : ℕ) (s t : ℝ) : |m i s - m i t| ≤ |s - t| := by
    have h0 := abs_max_sub_max_le_abs (r i - |y - b i| - |s - a i|) (r i - |y - b i| - |t - a i|) 0
    simp only [m, max_comm (0 : ℝ)]
    refine h0.trans ?_
    rw [sub_sub_sub_cancel_left, abs_sub_comm s t]
    have := abs_abs_sub_abs_le (t - a i) (s - a i)
    rwa [sub_sub_sub_cancel_right] at this
  have hwm (i t) : w i t ≠ 0 ↔ |t - a i| + |y - b i| < r i := by
    have h1 : w i t ≠ 0 ↔ m i t ≠ 0 := by
      simp only [w]; split_ifs <;> simp
    rw [h1]
    simp only [m]
    constructor
    · intro h
      by_contra h2
      exact h (max_eq_left (by linarith))
    · intro h
      rw [max_eq_right (by linarith)]
      linarith
  obtain ⟨W, hW, hW'⟩ := exists_glue w (fun i s t ↦ by
    simp only [w]; split_ifs
    · exact hm i s t
    · rw [neg_sub_neg, abs_sub_comm]; exact hm i s t) fun i j t hi hj ↦
      hd i j t y ((hwm i t).1 hi).le ((hwm j t).1 hj).le
  refine ⟨fun t ↦ y + W t, fun s t ↦ by simpa using hW s t, fun t ↦ ?_, fun t ht ↦ ?_⟩
  · rcases hW' t with ⟨i, hi, hi'⟩ | ⟨h0, h0'⟩
    · have h1 := (hwm i t).1 hi
      refine Or.inr ⟨i, by linarith [abs_nonneg (t - a i), abs_nonneg (y - b i)], ?_⟩
      have h2 : m i t = r i - |y - b i| - |t - a i| := max_eq_right (by linarith)
      simp only [hi', w]
      split_ifs with h
      · have h3 := abs_of_nonneg (sub_nonneg.2 h)
        rw [h3] at h1
        rw [h2, h3, show y + (r i - (y - b i) - |t - a i|) - b i = r i - |t - a i| by ring,
          abs_of_nonneg (by linarith : 0 ≤ r i - |t - a i|)]
        ring
      · have h3 : y - b i ≤ 0 := by linarith
        rw [abs_of_nonpos h3] at h1
        rw [h2, abs_of_nonpos h3,
          show y + -(r i - -(y - b i) - |t - a i|) - b i = -(r i - |t - a i|) by ring, abs_neg,
          abs_of_nonneg (by linarith : 0 ≤ r i - |t - a i|)]
        ring
    · refine Or.inl ⟨by simp [h0'], fun i hi ↦ (hwm i t).2 hi (h0 i)⟩
  · rcases hW' t with ⟨i, hi, -⟩ | ⟨-, h0'⟩
    · exact absurd ((hwm i t).1 hi) (ht i)
    · simp [h0']

/-! ### The carpet -/

namespace Holes

variable (H : Holes)

/-- The closed square without the interiors of the diamonds. -/
private def X : Set ℂ :=
  {z | (z.re ∈ Icc (0 : ℝ) 1 ∧ z.im ∈ Icc (0 : ℝ) 1) ∧ ∀ i, ¬ size (z - H.c i) < H.r i}

variable {H}

private theorem mem_of_boundary {z : ℂ} {i : ℕ} (h : size (z - H.c i) = H.r i) : z ∈ H.X := by
  have h1 := H.inner i z h.le
  refine ⟨⟨⟨h1.1.1.le, h1.1.2.le⟩, h1.2.1.le, h1.2.2.le⟩, fun j hj ↦ ?_⟩
  obtain rfl := H.disjoint i j z h.le hj.le
  exact hj.ne h

private theorem isCompact_X : IsCompact H.X := by
  refine (isCompact_Icc.reProdIm isCompact_Icc).of_isClosed_subset ?_
    (show H.X ⊆ Icc (0 : ℝ) 1 ×ℂ Icc (0 : ℝ) 1 from fun z hz ↦ Complex.mem_reProdIm.2 hz.1)
  have : H.X = Icc (0 : ℝ) 1 ×ℂ Icc (0 : ℝ) 1 ∩ ⋂ i, {z | H.r i ≤ size (z - H.c i)} := by
    ext z
    simp only [X, mem_inter_iff, mem_iInter, mem_ofPred_eq, not_lt, Complex.mem_reProdIm]
  rw [this]
  exact (isCompact_Icc.reProdIm isCompact_Icc).isClosed.inter
    (isClosed_iInter fun i ↦ isClosed_le continuous_const (continuous_size _))

/-- Every neighbourhood of a point of the carpet contains one of the diamonds. -/
private theorem exists_small {a : ℂ} (ha : a ∈ H.X) {ε : ℝ} (hε : 0 < ε) :
    ∃ i, 0 < H.r i ∧ ∀ z, size (z - H.c i) ≤ H.r i → z ∈ Metric.ball a ε := by
  rcases H.dense _ Metric.isOpen_ball a (Metric.mem_ball_self hε) with h | ⟨n, V, -, hV, haV, hn⟩
  · exact h
  exfalso
  have hK (i : ℕ) : IsClosed {z | size (z - H.c i) ≤ H.r i} :=
    isClosed_le (continuous_size _) continuous_const
  -- the point `a` is a limit of inner points
  have hcl : a ∈ closure (V ∩ Inner) := by
    let g (t : ℝ) : ℂ := a + (t : ℂ) * (⟨1 / 2, 1 / 2⟩ - a)
    have hg : Continuous g := by fun_prop
    have hg0 : g 0 = a := by simp [g]
    have h1 : Tendsto g (𝓝[>] 0) (𝓝 a) := by
      have := (hg.tendsto 0).mono_left (nhdsWithin_le_nhds (s := Ioi 0))
      rwa [hg0] at this
    refine mem_closure_of_tendsto h1 ?_
    filter_upwards [h1.eventually (hV.mem_nhds haV), Ioo_mem_nhdsGT (zero_lt_one' ℝ)]
      with t ht ht'
    have h2 := ha.1.1; have h3 := ha.1.2; have h4 := ht'.1; have h5 := ht'.2
    refine ⟨ht, ?_⟩
    have e1 : (g t).re = (1 - t) * a.re + t / 2 := by simp [g]; ring
    have e2 : (g t).im = (1 - t) * a.im + t / 2 := by simp [g]; ring
    change (0 < (g t).re ∧ _) ∧ 0 < (g t).im ∧ _
    rw [e1, e2]
    have h6 : 0 ≤ (1 - t) * a.re := mul_nonneg (by linarith) h2.1
    have h7 : (1 - t) * a.re ≤ 1 - t := mul_le_of_le_one_right (by linarith) h2.2
    have h8 : 0 ≤ (1 - t) * a.im := mul_nonneg (by linarith) h3.1
    have h9 : (1 - t) * a.im ≤ 1 - t := mul_le_of_le_one_right (by linarith) h3.2
    exact ⟨⟨by linarith, by linarith⟩, by linarith, by linarith⟩
  have hun : IsClosed (⋃ i ∈ Finset.range n, {z | size (z - H.c i) ≤ H.r i}) :=
    isClosed_biUnion_finset fun i _ ↦ hK i
  have hau := closure_minimal (fun z hz ↦ by
    obtain ⟨i, hi, hz⟩ := hn z hz
    exact mem_iUnion₂.2 ⟨i, Finset.mem_range.2 hi, hz⟩) hun hcl
  obtain ⟨i, -, hai⟩ := mem_iUnion₂.1 hau
  have hai' : size (a - H.c i) = H.r i := le_antisymm hai (not_lt.1 (ha.2 i))
  have hr : 0 < H.r i := lt_of_le_of_ne ((size_nonneg _).trans hai) (H.ne_zero i).symm
  -- move away from the centre
  let g (t : ℝ) : ℂ := H.c i + ((1 + t : ℝ) : ℂ) * (a - H.c i)
  have hg : Continuous g := by fun_prop
  have hg0 : g 0 = a := by simp [g]
  have hO : IsOpen ((V ∩ Inner) ∩ ⋂ j ∈ (Finset.range n).erase i,
      {z | size (z - H.c j) ≤ H.r j}ᶜ) :=
    (hV.inter isOpen_inner).inter (isOpen_biInter_finset fun j _ ↦ (hK j).isOpen_compl)
  have haO : a ∈ ((V ∩ Inner) ∩ ⋂ j ∈ (Finset.range n).erase i,
      {z | size (z - H.c j) ≤ H.r j}ᶜ) :=
    ⟨⟨haV, H.inner i a hai⟩, mem_iInter₂.2 fun j hj hj' ↦
      (Finset.mem_erase.1 hj).1 (H.disjoint j i a hj' hai)⟩
  have h1 : ∀ᶠ t in 𝓝[>] (0 : ℝ), g t ∈ (V ∩ Inner) ∩ ⋂ j ∈ (Finset.range n).erase i,
      {z | size (z - H.c j) ≤ H.r j}ᶜ :=
    nhdsWithin_le_nhds (hg.continuousAt (hO.mem_nhds (by rw [hg0]; exact haO)))
  obtain ⟨t, ht, ht0⟩ := (h1.and self_mem_nhdsWithin).exists
  obtain ⟨j, hj, hj'⟩ := hn _ ht.1
  obtain rfl : j = i := by
    by_contra hji
    exact mem_iInter₂.1 ht.2 j (Finset.mem_erase.2 ⟨hji, Finset.mem_range.2 hj⟩) hj'
  have h2 : size (g t - H.c j) = (1 + t) * H.r j := by
    have ht0' : (0 : ℝ) < t := ht0
    rw [← hai']
    simp only [g, add_sub_cancel_left]
    unfold size
    rw [Complex.re_ofReal_mul, Complex.im_ofReal_mul, abs_mul, abs_mul, ← mul_add,
      abs_of_pos (by linarith : (0 : ℝ) < 1 + t)]
  rw [h2] at hj'
  nlinarith [show (0 : ℝ) < t from ht0]

/-! ### Fast paths -/

private theorem exists_move {p q L : ℝ} (h : |q - p| ≤ L) :
    ∃ a : ℝ → ℝ, LipschitzWith 1 a ∧ a 0 = p ∧ a L = q ∧ ∀ s, a s ∈ uIcc p q := by
  have hid : LipschitzWith 1 (id : ℝ → ℝ) := LipschitzWith.id
  have hadd : LipschitzWith 1 fun s : ℝ ↦ p + s := LipschitzWith.of_dist_le_mul fun s t ↦ by simp
  have hsub : LipschitzWith 1 fun s : ℝ ↦ p - s := LipschitzWith.of_dist_le_mul fun s t ↦ by
    rw [dist_sub_left]; simp
  rcases le_total p q with hpq | hpq
  · rw [abs_of_nonneg (sub_nonneg.2 hpq)] at h
    refine ⟨fun s ↦ max (min (p + s) q) p, (hadd.min_const q).max_const p, ?_, ?_, fun s ↦ ?_⟩
    · simp [hpq]
    · change max (min (p + L) q) p = q
      rw [min_eq_right (by linarith), max_eq_left hpq]
    · rw [uIcc_of_le hpq]; exact ⟨le_max_right _ _, max_le (min_le_right _ _) hpq⟩
  · rw [abs_of_nonpos (sub_nonpos.2 hpq)] at h
    refine ⟨fun s ↦ min (max (p - s) q) p, (hsub.max_const q).min_const p, ?_, ?_, fun s ↦ ?_⟩
    · simp [hpq]
    · change min (max (p - L) q) p = q
      rw [max_eq_right (by linarith), min_eq_left hpq]
    · rw [uIcc_of_ge hpq]; exact ⟨le_min (le_max_right _ _) hpq, min_le_right _ _⟩

/-- Two points are joined by a path of speed at most one in the time `L`. -/
private def Joined (H : Holes) (x y : H.X) (L : ℝ) : Prop :=
  0 ≤ L ∧ ∃ c : ℝ → H.X, LipschitzWith 1 c ∧ c 0 = x ∧ c L = y

private theorem Joined.trans {x y z : H.X} {L M : ℝ} (h1 : Joined H x y L) (h2 : Joined H y z M) :
    Joined H x z (L + M) := by
  obtain ⟨hL, c, hc, hc0, hcL⟩ := h1
  obtain ⟨hM, d, hd, hd0, hdM⟩ := h2
  have hle {c : ℝ → H.X} (hc : LipschitzWith 1 c) (s t : ℝ) : dist (c s) (c t) ≤ |s - t| := by
    simpa [Real.dist_eq] using hc.dist_le_mul s t
  classical
  let e (s : ℝ) : H.X := if s ≤ L then c s else d (s - L)
  have hmix {s t : ℝ} (hs : s ≤ L) (ht : ¬ t ≤ L) : dist (e s) (e t) ≤ |s - t| := by
    simp only [e, ite_eq_left hs, ite_eq_right ht]
    refine (dist_triangle _ (c L) _).trans ?_
    have h3 := hle hc s L
    have h4 := hle hd 0 (t - L)
    rw [hd0, ← hcL] at h4
    rw [abs_of_nonpos (by linarith)] at h3 h4 ⊢
    linarith
  refine ⟨by linarith, e, LipschitzWith.of_dist_le_mul fun s t ↦ ?_, ?_, ?_⟩
  · rw [NNReal.coe_one, one_mul, Real.dist_eq]
    by_cases hs : s ≤ L <;> by_cases ht : t ≤ L
    · simp only [e, ite_eq_left hs, ite_eq_left ht]; exact hle hc s t
    · exact hmix hs ht
    · rw [dist_comm, abs_sub_comm]; exact hmix ht hs
    · simp only [e, ite_eq_right hs, ite_eq_right ht]
      have := hle hd (s - L) (t - L)
      rwa [sub_sub_sub_cancel_right] at this
  · simp only [e, ite_eq_left hL]; exact hc0
  · rcases hM.eq_or_lt with rfl | hM
    · simp only [e, add_zero, ite_eq_left le_rfl]; rw [hcL, ← hdM, hd0]
    · simp only [e]
      rw [ite_eq_right (by linarith), add_sub_cancel_left, hdM]

/-- Points on a curve of speed at most three are joined by a path. -/
private theorem joined_of_curve {γ : ℝ → ℂ} (hγ : ∀ t ∈ Icc (0 : ℝ) 1, γ t ∈ H.X)
    (hγ' : ∀ s t, dist (γ s) (γ t) ≤ 3 * |s - t|) {p q L : ℝ} (hp : p ∈ Icc (0 : ℝ) 1)
    (hq : q ∈ Icc (0 : ℝ) 1) (hL : |q - p| ≤ L) {x y : H.X} (hx : γ p = x) (hy : γ q = y) :
    Joined H x y (3 * L) := by
  obtain ⟨a, ha, ha0, haL, ham⟩ := exists_move hL
  refine ⟨by linarith [abs_nonneg (q - p)], fun s ↦ ⟨γ (a (s / 3)), hγ _
    (uIcc_subset_Icc hp hq (ham _))⟩, LipschitzWith.of_dist_le_mul fun s t ↦ ?_, ?_, ?_⟩
  · refine (hγ' _ _).trans ?_
    have h1 : |a (s / 3) - a (t / 3)| ≤ |s / 3 - t / 3| := by
      simpa [Real.dist_eq] using ha.dist_le_mul (s / 3) (t / 3)
    rw [← sub_div, abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 3)] at h1
    rw [NNReal.coe_one, one_mul, Real.dist_eq]
    linarith
  · exact Subtype.ext (by simp only [zero_div, ha0, hx])
  · exact Subtype.ext (by simp only [mul_div_cancel_left₀ L (three_ne_zero' ℝ), haL, hy])

private theorem dist_le_size (z w : ℂ) : dist z w ≤ |z.re - w.re| + |z.im - w.im| := by
  rw [dist_eq_norm]; exact Complex.norm_le_abs_re_add_abs_im _

private theorem fastPaths : FastPaths H.X := by
  refine ⟨12, by norm_num, fun x y ↦ ?_⟩
  suffices h : Joined H x y (12 * dist x y) from h.2
  have hre : |y.val.re - x.val.re| ≤ dist x y := by
    rw [dist_comm]; simpa [Subtype.dist_eq, dist_eq_norm] using Complex.abs_re_le_norm (y - x : ℂ)
  have him : |y.val.im - x.val.im| ≤ dist x y := by
    rw [dist_comm]; simpa [Subtype.dist_eq, dist_eq_norm] using Complex.abs_im_le_norm (y - x : ℂ)
  -- along a horizontal line
  obtain ⟨h, h1, h2, h3⟩ := exists_line (a := fun i ↦ (H.c i).re) (b := fun i ↦ (H.c i).im)
    (r := H.r) (fun i j s t hi hj ↦ H.disjoint i j ⟨s, t⟩ hi hj) x.val.im
  have hX (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1) : (⟨t, h t⟩ : ℂ) ∈ H.X := by
    rcases h2 t with ⟨h4, h5⟩ | ⟨i, -, hi⟩
    · rw [h4]; exact ⟨⟨ht, x.property.1.2⟩, h5⟩
    · exact mem_of_boundary (i := i) hi
  have hx0 : h x.val.re = x.val.im := h3 _ x.property.2
  let m : H.X := ⟨⟨y.val.re, h y.val.re⟩, hX _ y.property.1.1⟩
  have j1 : Joined H x m (3 * dist x y) := by
    refine joined_of_curve (γ := fun t ↦ ⟨t, h t⟩) hX (fun s t ↦ (dist_le_size _ _).trans ?_)
      x.property.1.1 y.property.1.1 hre (Complex.ext rfl hx0) rfl
    linarith [h1 s t]
  -- along a vertical line
  obtain ⟨k, k1, k2, k3⟩ := exists_line (a := fun i ↦ (H.c i).im) (b := fun i ↦ (H.c i).re)
    (r := H.r) (fun i j s t hi hj ↦ H.disjoint i j ⟨t, s⟩ (by rw [add_comm] at hi; exact hi)
      (by rw [add_comm] at hj; exact hj)) y.val.re
  have kX (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1) : (⟨k t, t⟩ : ℂ) ∈ H.X := by
    rcases k2 t with ⟨h4, h5⟩ | ⟨i, -, hi⟩
    · rw [h4]
      exact ⟨⟨y.property.1.1, ht⟩, fun i hi ↦ h5 i (by rw [add_comm]; exact hi)⟩
    · exact mem_of_boundary (i := i) (by rw [add_comm] at hi; exact hi)
  have hk {z : H.X} (hz : z.val.re = y.val.re) : k z.val.im = z.val.re := by
    rw [k3 _ fun i hi ↦ z.property.2 i (by rw [← hz, add_comm] at hi; exact hi), hz]
  have hm : |y.val.im - m.val.im| ≤ 3 * dist x y := by
    have h4 := h1 x.val.re y.val.re
    rw [hx0, abs_sub_comm x.val.re] at h4
    have h5 := abs_sub_le y.val.im x.val.im (h y.val.re)
    change |y.val.im - h y.val.re| ≤ _
    linarith
  have j2 : Joined H m y (3 * (3 * dist x y)) := by
    refine joined_of_curve (γ := fun t ↦ ⟨k t, t⟩) kX (fun s t ↦ (dist_le_size _ _).trans ?_)
      m.property.1.2 y.property.1.2 hm (Complex.ext (hk rfl) rfl) (Complex.ext (hk rfl) rfl)
    linarith [k1 s t]
  convert! j1.trans j2 using 1
  ring

end Holes

/-- There is a metric continuum whose identity is strongly homotopically stable at all points and
which is the image of a metric continuum under an open map which is not strongly homotopically
stable at some point. -/
public theorem op4672 : HoustonAndNadlerContinua.CookStronglyHomotopicallyStableOpenMap := by
  obtain ⟨H⟩ := nonempty_holes
  have hc : CompactSpace H.X := isCompact_iff_compactSpace.1 H.isCompact_X
  have hcorner {z : ℂ} (h1 : z.re ∈ Icc (0 : ℝ) 1) (h2 : z.im = 0) : z ∈ H.X :=
    ⟨⟨h1, by rw [h2]; exact ⟨le_rfl, zero_le_one⟩⟩, fun i hi ↦
      absurd (H.inner i z hi.le).2.1 (by rw [h2]; exact lt_irrefl _)⟩
  let x₀ : H.X := ⟨0, hcorner ⟨le_rfl, zero_le_one⟩ rfl⟩
  have hnt : Nontrivial H.X :=
    ⟨x₀, ⟨1, hcorner ⟨zero_le_one, le_rfl⟩ rfl⟩, fun h ↦ zero_ne_one (congrArg Subtype.val h)⟩
  have hF : FastPaths H.X := H.fastPaths
  have hcon : ConnectedSpace H.X := by
    obtain ⟨C, -, hC⟩ := hF
    refine { toNonempty := ⟨x₀⟩, isPreconnected_univ := isPreconnected_of_forall x₀ ?_ }
    intro y _
    obtain ⟨c, hc, h0, h1⟩ := hC x₀ y
    exact ⟨range c, subset_univ _, ⟨0, h0⟩, ⟨_, h1⟩, isPreconnected_range hc.continuous⟩
  refine ⟨H.X, inferInstance, ⟨⟨hnt, hc, hcon, inferInstance⟩, inferInstance⟩,
    isStronglyHomotopicallyStableAt fun a ha ε hε ↦ ?_, exists_open_map H.X hF⟩
  obtain ⟨i, hi, hi'⟩ := Holes.exists_small ha hε
  have h0 : size (H.c i - H.c i) = 0 := by simp [size]
  exact ⟨H.c i, hi' _ (h0.trans_le hi.le), H.r i, hi, fun h ↦ h.2 i (h0.trans_lt hi),
    fun z hz ↦ ⟨Holes.mem_of_boundary hz, hi' z hz.le⟩⟩

end TopologyByExample.OpenProblems.Resolved.RigidCarpet
