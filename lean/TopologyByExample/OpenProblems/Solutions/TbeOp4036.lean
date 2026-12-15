/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import Mathlib.Topology.Algebra.Module.Cardinality

/-! # TBE-OP-4036 (Lewis Problem 157, Bellamy): answered negatively

Fernández (Topology Proc. 35 (2010), Example 3.6): two harmonic fans glued at the origin, with
legs converging to the base from opposite ends, form a dendroid that is strictly point
`T`-asymmetric but smooth at no point. We formalise this example (`Xs = L ∪ -L` in `ℝ × ℝ`) and
prove `¬ Lewis157BellamyDendroidStrictPointTAsymmetryImpliesSmooth`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Filter Topology TopologyByExample TopologyByExample.OpenProblems

open TopologyByExample.OpenProblems.PearlTopologyProceedings2
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4036

noncomputable section

/-! ## The index set `S = {0} ∪ {1/(n+1)}` -/

def S : Set ℝ := insert 0 (range fun n : ℕ => 1 / ((n : ℝ) + 1))

lemma S_nonneg {s : ℝ} (hs : s ∈ S) : 0 ≤ s := by
  rcases hs with rfl | ⟨n, rfl⟩
  · rfl
  · positivity

lemma S_countable : Set.Countable S := (countable_range _).insert 0

lemma S_compact : IsCompact S :=
  tendsto_one_div_add_atTop_nhds_zero_nat.isCompact_insert_range

lemma S_inv_mem (n : ℕ) : 1 / ((n : ℝ) + 1) ∈ S := Or.inr ⟨n, rfl⟩

lemma zero_mem_S : (0 : ℝ) ∈ S := Or.inl rfl

/-- The gap around `1/(n+1)` in `S`. -/
lemma S_gap (n : ℕ) {s : ℝ} (hs : s ∈ S) (hne : s ≠ 1 / ((n : ℝ) + 1)) :
    1 / (((n : ℝ) + 1) * ((n : ℝ) + 2)) ≤ |s - 1 / ((n : ℝ) + 1)| := by
  have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  rcases hs with rfl | ⟨m, rfl⟩
  · rw [zero_sub, abs_neg, abs_of_pos (by positivity)]
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith
  · have hmn : m ≠ n := by rintro rfl; exact hne rfl
    have hm : (0 : ℝ) ≤ m := Nat.cast_nonneg m
    rcases lt_or_gt_of_ne hmn with h | h
    · have h' : (m : ℝ) + 1 ≤ n := by exact_mod_cast h
      rw [abs_of_pos]
      · rw [div_sub_div _ _ (by positivity) (by positivity),
          div_le_div_iff₀ (by positivity) (by positivity)]
        nlinarith [mul_nonneg (mul_nonneg (sub_nonneg.2 h') (by positivity : (0:ℝ) ≤ n + 2))
          (by positivity : (0:ℝ) ≤ n + 1)]
      · rw [sub_pos, div_lt_div_iff₀ (by positivity) (by positivity)]
        linarith
    · have h' : (n : ℝ) + 1 ≤ m := by exact_mod_cast h
      rw [abs_of_neg]
      · rw [neg_sub, div_sub_div _ _ (by positivity) (by positivity),
          div_le_div_iff₀ (by positivity) (by positivity)]
        nlinarith [mul_nonneg (mul_nonneg (sub_nonneg.2 h') (by positivity : (0:ℝ) ≤ n + 1))
          (by positivity : (0:ℝ) ≤ n + 1)]
      · rw [sub_neg, div_lt_div_iff₀ (by positivity) (by positivity)]
        linarith

/-- For every `t` and `ρ > 0` there is `ε ∈ (0, ρ)` with `|s - t| ≠ ε` for all `s ∈ S`. -/
lemma exists_eps_avoid (t ρ : ℝ) (hρ : 0 < ρ) :
    ∃ ε, 0 < ε ∧ ε < ρ ∧ ∀ s ∈ S, |s - t| ≠ ε := by
  have hc : Set.Countable ((fun s => |s - t|) '' S) := S_countable.image _
  obtain ⟨ε, hε, hεI⟩ := (Set.Countable.dense_compl ℝ hc).exists_between hρ
  refine ⟨ε, hεI.1, hεI.2, fun s hs he => hε ⟨s, hs, he⟩⟩

lemma S_subsingleton {T : Set ℝ} (hT : T ⊆ S) (hc : IsPreconnected T) : T.Subsingleton :=
  S_countable.isTotallyDisconnected T hT hc

/-! ## The space -/

def pt (x t : ℝ) : ℝ × ℝ := (x, (1 + x) * t)

@[simp] lemma pt_fst (x t : ℝ) : (pt x t).1 = x := rfl
@[simp] lemma pt_snd (x t : ℝ) : (pt x t).2 = (1 + x) * t := rfl

def A : ℝ × ℝ := (-1, 0)

lemma pt_neg_one (t : ℝ) : pt (-1) t = A := by
  ext <;> simp [pt, A]

lemma pt_zero_zero : pt 0 0 = 0 := by
  ext <;> simp [pt]

lemma continuous_pt : Continuous (fun q : ℝ × ℝ => pt q.1 q.2) := by
  unfold pt; fun_prop

lemma continuous_pt_left (t : ℝ) : Continuous (fun x : ℝ => pt x t) := by
  unfold pt; fun_prop

def Lc (c : ℝ) : Set (ℝ × ℝ) := (fun q : ℝ × ℝ => pt q.1 q.2) '' (Icc (-1) c ×ˢ S)

def L : Set (ℝ × ℝ) := Lc 0

def Xs : Set (ℝ × ℝ) := L ∪ -L

lemma mem_Lc {c : ℝ} {r : ℝ × ℝ} : r ∈ Lc c ↔ ∃ x ∈ Icc (-1) c, ∃ t ∈ S, pt x t = r := by
  constructor
  · rintro ⟨⟨x, t⟩, ⟨hx, ht⟩, rfl⟩; exact ⟨x, hx, t, ht, rfl⟩
  · rintro ⟨x, hx, t, ht, rfl⟩; exact ⟨(x, t), ⟨hx, ht⟩, rfl⟩

lemma pt_mem_Lc {c x t : ℝ} (hx : x ∈ Icc (-1) c) (ht : t ∈ S) : pt x t ∈ Lc c :=
  mem_Lc.2 ⟨x, hx, t, ht, rfl⟩

lemma Lc_compact (c : ℝ) : IsCompact (Lc c) :=
  (isCompact_Icc.prod S_compact).image continuous_pt

lemma Lc_preconnected (c : ℝ) : IsPreconnected (Lc c) := by
  refine isPreconnected_of_forall A ?_
  intro y hy
  obtain ⟨x, hx, t, ht, rfl⟩ := mem_Lc.1 hy
  refine ⟨(fun x' => pt x' t) '' Icc (-1) x, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨x', hx', rfl⟩; exact pt_mem_Lc ⟨hx'.1, hx'.2.trans hx.2⟩ ht
  · exact ⟨-1, ⟨le_rfl, hx.1⟩, pt_neg_one t⟩
  · exact ⟨x, ⟨hx.1, le_rfl⟩, rfl⟩
  · exact isPreconnected_Icc.image _ (continuous_pt_left t).continuousOn

lemma neg_eq_image (s : Set (ℝ × ℝ)) : -s = Neg.neg '' s := by
  ext r
  constructor
  · intro h; exact ⟨-r, h, neg_neg r⟩
  · rintro ⟨y, hy, rfl⟩; simpa [Set.mem_neg] using hy

lemma preconn_neg {s : Set (ℝ × ℝ)} (h : IsPreconnected s) : IsPreconnected (-s) := by
  rw [neg_eq_image]; exact h.image _ continuous_neg.continuousOn

lemma compact_neg {s : Set (ℝ × ℝ)} (h : IsCompact s) : IsCompact (-s) := by
  rw [neg_eq_image]; exact h.image continuous_neg

lemma closed_neg {s : Set (ℝ × ℝ)} (h : IsClosed s) : IsClosed (-s) := by
  have : -s = Neg.neg ⁻¹' s := rfl
  rw [this]; exact h.preimage continuous_neg

lemma L_bounds {r : ℝ × ℝ} (h : r ∈ L) : -1 ≤ r.1 ∧ r.1 ≤ 0 ∧ 0 ≤ r.2 := by
  obtain ⟨x, hx, t, ht, rfl⟩ := mem_Lc.1 h
  refine ⟨hx.1, hx.2, ?_⟩
  simp only [pt_snd]
  exact mul_nonneg (by linarith [hx.1]) (S_nonneg ht)

lemma negL_bounds {r : ℝ × ℝ} (h : r ∈ -L) : 0 ≤ r.1 ∧ r.1 ≤ 1 ∧ r.2 ≤ 0 := by
  have := L_bounds (Set.mem_neg.1 h)
  simp only [Prod.fst_neg, Prod.snd_neg] at this
  refine ⟨by linarith, by linarith, by linarith⟩

lemma L_inter_negL {r : ℝ × ℝ} (h1 : r ∈ L) (h2 : r ∈ -L) : r = 0 := by
  have a := L_bounds h1
  have b := negL_bounds h2
  ext
  · simp only [Prod.fst_zero]; linarith
  · simp only [Prod.snd_zero]; linarith

lemma zero_mem_L : (0 : ℝ × ℝ) ∈ L := by
  rw [← pt_zero_zero]; exact pt_mem_Lc ⟨by norm_num, le_rfl⟩ zero_mem_S

lemma zero_mem_negL : (0 : ℝ × ℝ) ∈ -L := by
  simpa [Set.mem_neg] using zero_mem_L

lemma A_mem_L : A ∈ L := by
  rw [← pt_neg_one 0]; exact pt_mem_Lc ⟨le_rfl, by norm_num⟩ zero_mem_S

lemma Xs_neg {r : ℝ × ℝ} (h : r ∈ Xs) : -r ∈ Xs := by
  rcases h with h | h
  · right; simpa [Set.mem_neg] using h
  · left; exact h

lemma L_sub_Xs : L ⊆ Xs := subset_union_left

lemma negL_sub_Xs : -L ⊆ Xs := subset_union_right

lemma Xs_compact : IsCompact Xs := (Lc_compact 0).union (compact_neg (Lc_compact 0))

lemma Xs_closed : IsClosed Xs := Xs_compact.isClosed

lemma L_closed : IsClosed L := (Lc_compact 0).isClosed

lemma negL_closed : IsClosed (-L) := closed_neg L_closed

lemma Xs_preconnected : IsPreconnected Xs :=
  IsPreconnected.union 0 zero_mem_L zero_mem_negL
    (Lc_preconnected 0) (preconn_neg (Lc_preconnected 0))

/-! ## Isolated legs -/

def tn (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

def εn (n : ℕ) : ℝ := 1 / (((n : ℝ) + 1) * ((n : ℝ) + 2))

lemma tn_pos (n : ℕ) : 0 < tn n := by unfold tn; positivity

lemma εn_pos (n : ℕ) : 0 < εn n := by unfold εn; positivity

lemma εn_le_tn (n : ℕ) : εn n ≤ tn n := by
  unfold εn tn
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  have : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  nlinarith

lemma tn_mem_S (n : ℕ) : tn n ∈ S := S_inv_mem n

lemma tn_ne_zero (n : ℕ) : tn n ≠ 0 := (tn_pos n).ne'

def leg (t : ℝ) : Set (ℝ × ℝ) := (fun x => pt x t) '' Icc (-1) 0

lemma leg_compact (t : ℝ) : IsCompact (leg t) := isCompact_Icc.image (continuous_pt_left t)

lemma leg_preconnected (t : ℝ) : IsPreconnected (leg t) :=
  isPreconnected_Icc.image _ (continuous_pt_left t).continuousOn

lemma leg_sub_L {t : ℝ} (ht : t ∈ S) : leg t ⊆ L := by
  rintro _ ⟨x, hx, rfl⟩; exact pt_mem_Lc hx ht

lemma mem_leg {t : ℝ} {r : ℝ × ℝ} (h : r ∈ leg t) : r = pt r.1 t ∧ -1 ≤ r.1 ∧ r.1 ≤ 0 := by
  obtain ⟨x, hx, rfl⟩ := h; exact ⟨rfl, hx.1, hx.2⟩

def U (n : ℕ) : Set (ℝ × ℝ) := {r | -1 < r.1 ∧ |r.2 - (1 + r.1) * tn n| < εn n * (1 + r.1)}

lemma U_open (n : ℕ) : IsOpen (U n) := by
  have h1 : IsOpen {r : ℝ × ℝ | -1 < r.1} := isOpen_lt continuous_const continuous_fst
  have h2 : IsOpen {r : ℝ × ℝ | |r.2 - (1 + r.1) * tn n| < εn n * (1 + r.1)} :=
    isOpen_lt (by fun_prop) (by fun_prop)
  exact h1.inter h2

lemma pt_mem_U {n : ℕ} {x : ℝ} (hx : -1 < x) : pt x (tn n) ∈ U n := by
  refine ⟨hx, ?_⟩
  simp only [pt_fst, pt_snd, sub_self, abs_zero]
  exact mul_pos (εn_pos n) (by linarith)

lemma U_inter_Xs {n : ℕ} {r : ℝ × ℝ} (hr : r ∈ Xs) (hU : r ∈ U n) : r ∈ leg (tn n) := by
  rcases hr with hL | hN
  · obtain ⟨x, hx, s, hs, rfl⟩ := mem_Lc.1 hL
    obtain ⟨h1, h2⟩ := hU
    simp only [pt_fst, pt_snd] at h1 h2
    have hst : s = tn n := by
      by_contra hne
      have g := S_gap n hs hne
      have e : |(1 + x) * s - (1 + x) * tn n| = (1 + x) * |s - tn n| := by
        rw [← mul_sub, abs_mul, abs_of_pos (by linarith)]
      rw [e] at h2
      unfold tn εn at *
      nlinarith
    exact ⟨x, hx, by rw [hst]⟩
  · exfalso
    have hb := L_bounds (Set.mem_neg.1 hN)
    simp only [Prod.fst_neg, Prod.snd_neg] at hb
    obtain ⟨h1, h2⟩ := hU
    have := neg_le_abs (r.2 - (1 + r.1) * tn n)
    have := mul_le_mul_of_nonneg_left (εn_le_tn n) (by linarith : (0 : ℝ) ≤ 1 + r.1)
    nlinarith [tn_pos n]

/-! ## Hereditary unicoherence of the fan `L` -/

lemma abs_pt_diff {x s t : ℝ} (hx : -1 ≤ x) :
    |(1 + x) * s - (1 + x) * t| = (1 + x) * |s - t| := by
  rw [← mul_sub, abs_mul, abs_of_nonneg (by linarith)]

/-- Betweenness on a leg: a closed preconnected subset of `L` containing two points of a leg
contains the part of the leg between them. -/
lemma between {C : Set (ℝ × ℝ)} (hC : IsClosed C) (hpc : IsPreconnected C) (hCL : C ⊆ L)
    {t x1 x2 x3 : ℝ} (h1 : -1 ≤ x1) (h12 : x1 < x2) (h23 : x2 < x3)
    (hp1 : pt x1 t ∈ C) (hp3 : pt x3 t ∈ C) : pt x2 t ∈ C := by
  by_contra hm
  have hx2 : -1 < x2 := by linarith
  have hx3 : x3 ≤ 0 := (L_bounds (hCL hp3)).2.1
  obtain ⟨ρ, hρ, hball⟩ := Metric.isOpen_iff.1 hC.isOpen_compl (pt x2 t) hm
  obtain ⟨ε, hε0, hερ, hεS⟩ := exists_eps_avoid t ρ hρ
  set u : Set (ℝ × ℝ) := {r | x2 < r.1 ∧ |r.2 - (1 + r.1) * t| < ε * (1 + r.1)} with hu_def
  set v : Set (ℝ × ℝ) := {r | r.1 < x2} ∪ {r | ε * (1 + r.1) < |r.2 - (1 + r.1) * t|}
    with hv_def
  have hu : IsOpen u := by
    have a1 : IsOpen {r : ℝ × ℝ | x2 < r.1} := isOpen_lt continuous_const continuous_fst
    have a2 : IsOpen {r : ℝ × ℝ | |r.2 - (1 + r.1) * t| < ε * (1 + r.1)} :=
      isOpen_lt (by fun_prop) (by fun_prop)
    exact a1.inter a2
  have hv : IsOpen v := by
    have a1 : IsOpen {r : ℝ × ℝ | r.1 < x2} := isOpen_lt continuous_fst continuous_const
    have a2 : IsOpen {r : ℝ × ℝ | ε * (1 + r.1) < |r.2 - (1 + r.1) * t|} :=
      isOpen_lt (by fun_prop) (by fun_prop)
    exact a1.union a2
  have hcover : C ⊆ u ∪ v := by
    intro r hr
    obtain ⟨x, hx, s, hs, rfl⟩ := mem_Lc.1 (hCL hr)
    have e := abs_pt_diff (s := s) (t := t) hx.1
    rcases lt_trichotomy x x2 with h | h | h
    · right; left; exact h
    · subst h
      rcases lt_or_gt_of_ne (hεS s hs) with h' | h'
      · exfalso
        apply hball _ hr
        rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
        simp only [pt_fst, pt_snd, sub_self, abs_zero]
        rw [e]
        apply max_lt hρ
        have : (1 + x) * |s - t| ≤ 1 * |s - t| :=
          mul_le_mul_of_nonneg_right (by linarith) (abs_nonneg _)
        linarith
      · right; right
        simp only [pt_fst, pt_snd, mem_ofPred_eq]
        rw [e]
        nlinarith
    · rcases lt_or_gt_of_ne (hεS s hs) with h' | h'
      · left
        refine ⟨h, ?_⟩
        simp only [pt_fst, pt_snd]
        rw [e]
        nlinarith
      · right; right
        simp only [pt_fst, pt_snd, mem_ofPred_eq]
        rw [e]
        nlinarith
  have hCu : (C ∩ u).Nonempty := by
    refine ⟨pt x3 t, hp3, h23, ?_⟩
    simp only [pt_fst, pt_snd, sub_self, abs_zero]
    exact mul_pos hε0 (by linarith)
  have hCv : (C ∩ v).Nonempty := ⟨pt x1 t, hp1, Or.inl h12⟩
  obtain ⟨r, -, hru, hrv⟩ := hpc u v hu hv hcover hCu hCv
  rcases hrv with h | h
  · exact absurd hru.1 (not_lt.2 (le_of_lt h))
  · exact absurd hru.2 (not_lt.2 (le_of_lt h))

lemma eq_A_of_fst {r : ℝ × ℝ} (hr : r ∈ L) (h : r.1 = -1) : r = A := by
  obtain ⟨x, hx, t, ht, rfl⟩ := mem_Lc.1 hr
  simp only [pt_fst] at h
  subst h; exact pt_neg_one t

/-- A preconnected subset of `L` meeting two different legs away from the apex contains the
apex. -/
lemma A_mem_of_two_legs {C : Set (ℝ × ℝ)} (hpc : IsPreconnected C) (hCL : C ⊆ L)
    {s t y z : ℝ} (hy : -1 < y) (hz : -1 < z) (hst : s ≠ t)
    (hys : pt y s ∈ C) (hzt : pt z t ∈ C) : A ∈ C := by
  by_contra hA
  have hne : ∀ r ∈ C, 1 + r.1 ≠ 0 := by
    intro r hr h
    exact hA (eq_A_of_fst (hCL hr) (by linarith) ▸ hr)
  have hcont : ContinuousOn (fun r : ℝ × ℝ => r.2 / (1 + r.1)) C :=
    continuous_snd.continuousOn.div (continuous_const.add continuous_fst).continuousOn hne
  have himg := hpc.image _ hcont
  have hsub : (fun r : ℝ × ℝ => r.2 / (1 + r.1)) '' C ⊆ S := by
    rintro _ ⟨r, hr, rfl⟩
    obtain ⟨x, hx, t', ht', rfl⟩ := mem_Lc.1 (hCL hr)
    have h0 : 1 + x ≠ 0 := hne _ hr
    simp only [pt_fst, pt_snd]
    rwa [mul_div_cancel_left₀ _ h0]
  have := S_subsingleton hsub himg ⟨_, hys, rfl⟩ ⟨_, hzt, rfl⟩
  simp only [pt_fst, pt_snd] at this
  rw [mul_div_cancel_left₀ _ (by linarith), mul_div_cancel_left₀ _ (by linarith)] at this
  exact hst this

lemma seg_sub {C : Set (ℝ × ℝ)} (hC : IsClosed C) (hpc : IsPreconnected C) (hCL : C ⊆ L)
    {t a b : ℝ} (ha : -1 ≤ a) (hb : -1 ≤ b) (hpa : pt a t ∈ C) (hpb : pt b t ∈ C) :
    (fun x => pt x t) '' uIcc a b ⊆ C := by
  rintro _ ⟨x, hx, rfl⟩
  rcases le_total a b with hab | hab
  · rw [uIcc_of_le hab] at hx
    rcases eq_or_lt_of_le hx.1 with h | h
    · rw [← h]; exact hpa
    rcases eq_or_lt_of_le hx.2 with h' | h'
    · rw [h']; exact hpb
    exact between hC hpc hCL ha h h' hpa hpb
  · rw [uIcc_of_ge hab] at hx
    rcases eq_or_lt_of_le hx.1 with h | h
    · rw [← h]; exact hpb
    rcases eq_or_lt_of_le hx.2 with h' | h'
    · rw [h']; exact hpa
    exact between hC hpc hCL hb h h' hpb hpa

lemma same_leg_T {C1 C2 : Set (ℝ × ℝ)} (hC1 : IsClosed C1) (hp1 : IsPreconnected C1)
    (hL1 : C1 ⊆ L) (hC2 : IsClosed C2) (hp2 : IsPreconnected C2) (hL2 : C2 ⊆ L)
    {t a b : ℝ} (ha : -1 ≤ a) (hb : -1 ≤ b) (hpa : pt a t ∈ C1 ∩ C2) (hpb : pt b t ∈ C1 ∩ C2) :
    ∃ T ⊆ C1 ∩ C2, pt a t ∈ T ∧ pt b t ∈ T ∧ IsPreconnected T := by
  refine ⟨(fun x => pt x t) '' uIcc a b, ?_, ⟨a, left_mem_uIcc, rfl⟩, ⟨b, right_mem_uIcc, rfl⟩,
    isPreconnected_uIcc.image _ (continuous_pt_left t).continuousOn⟩
  exact subset_inter (seg_sub hC1 hp1 hL1 ha hb hpa.1 hpb.1)
    (seg_sub hC2 hp2 hL2 ha hb hpa.2 hpb.2)

lemma hu_L {C1 C2 : Set (ℝ × ℝ)} (hC1 : IsClosed C1) (hp1 : IsPreconnected C1)
    (hL1 : C1 ⊆ L) (hC2 : IsClosed C2) (hp2 : IsPreconnected C2) (hL2 : C2 ⊆ L) :
    IsPreconnected (C1 ∩ C2) := by
  refine isPreconnected_of_forall_pair ?_
  intro y hy z hz
  obtain ⟨y1, hy1, s, hs, rfl⟩ := mem_Lc.1 (hL1 hy.1)
  obtain ⟨z1, hz1, t, ht, rfl⟩ := mem_Lc.1 (hL1 hz.1)
  by_cases hst : s = t
  · subst hst; exact same_leg_T hC1 hp1 hL1 hC2 hp2 hL2 hy1.1 hz1.1 hy hz
  by_cases hy1' : y1 = -1
  · subst hy1'
    rw [pt_neg_one] at hy ⊢
    rw [← pt_neg_one t] at hy ⊢
    exact same_leg_T hC1 hp1 hL1 hC2 hp2 hL2 le_rfl hz1.1 hy hz
  by_cases hz1' : z1 = -1
  · subst hz1'
    rw [pt_neg_one] at hz ⊢
    rw [← pt_neg_one s] at hz ⊢
    exact same_leg_T hC1 hp1 hL1 hC2 hp2 hL2 hy1.1 le_rfl hy hz
  have hy1'' : -1 < y1 := lt_of_le_of_ne hy1.1 (Ne.symm hy1')
  have hz1'' : -1 < z1 := lt_of_le_of_ne hz1.1 (Ne.symm hz1')
  have hA1 := A_mem_of_two_legs hp1 hL1 hy1'' hz1'' hst hy.1 hz.1
  have hA2 := A_mem_of_two_legs hp2 hL2 hy1'' hz1'' hst hy.2 hz.2
  have hAs : pt (-1) s ∈ C1 ∩ C2 := by rw [pt_neg_one]; exact ⟨hA1, hA2⟩
  have hAt : pt (-1) t ∈ C1 ∩ C2 := by rw [pt_neg_one]; exact ⟨hA1, hA2⟩
  obtain ⟨T1, hT1, hAT1, hyT1, hpT1⟩ :=
    same_leg_T hC1 hp1 hL1 hC2 hp2 hL2 le_rfl hy1.1 hAs hy
  obtain ⟨T2, hT2, hAT2, hzT2, hpT2⟩ :=
    same_leg_T hC1 hp1 hL1 hC2 hp2 hL2 le_rfl hz1.1 hAt hz
  rw [pt_neg_one] at hAT1 hAT2
  exact ⟨T1 ∪ T2, union_subset hT1 hT2, Or.inl hyT1, Or.inr hzT2,
    hpT1.union A hAT1 hAT2 hpT2⟩

/-! ## Hereditary unicoherence of `Xs` -/

lemma neg_sub_L {C : Set (ℝ × ℝ)} (h : C ⊆ -L) : -C ⊆ L := by
  intro r hr
  have := h (Set.mem_neg.1 hr)
  simpa [Set.mem_neg] using this

lemma hu_negL {C1 C2 : Set (ℝ × ℝ)} (hC1 : IsClosed C1) (hp1 : IsPreconnected C1)
    (hL1 : C1 ⊆ -L) (hC2 : IsClosed C2) (hp2 : IsPreconnected C2) (hL2 : C2 ⊆ -L) :
    IsPreconnected (C1 ∩ C2) := by
  have := hu_L (closed_neg hC1) (preconn_neg hp1) (neg_sub_L hL1) (closed_neg hC2)
    (preconn_neg hp2) (neg_sub_L hL2)
  have e : C1 ∩ C2 = -(-C1 ∩ -C2) := by ext r; simp
  rw [e]; exact preconn_neg this

lemma split_of_zero_not_mem {C : Set (ℝ × ℝ)} (hpc : IsPreconnected C) (hCX : C ⊆ Xs)
    (h0 : (0 : ℝ × ℝ) ∉ C) : C ⊆ L ∨ C ⊆ -L := by
  set u : Set (ℝ × ℝ) := {r | r.1 < 0} ∪ {r | 0 < r.2} with hu_def
  set v : Set (ℝ × ℝ) := {r | 0 < r.1} ∪ {r | r.2 < 0} with hv_def
  have hu : IsOpen u :=
    (isOpen_lt continuous_fst continuous_const).union (isOpen_lt continuous_const continuous_snd)
  have hv : IsOpen v :=
    (isOpen_lt continuous_const continuous_fst).union (isOpen_lt continuous_snd continuous_const)
  have key : ∀ r ∈ C, (r ∈ L → r ∈ u ∧ r ∉ v) ∧ (r ∈ -L → r ∈ v ∧ r ∉ u) := by
    intro r hr
    have hr0 : ¬ (r.1 = 0 ∧ r.2 = 0) := by
      rintro ⟨a, b⟩; exact h0 (by rwa [show r = 0 from Prod.ext a b] at hr)
    refine ⟨fun hL => ?_, fun hN => ?_⟩
    · obtain ⟨-, a, b⟩ := L_bounds hL
      refine ⟨?_, ?_⟩
      · by_contra hh
        simp only [hu_def, mem_union, mem_ofPred_eq, not_or, not_lt] at hh
        exact hr0 ⟨le_antisymm a hh.1, le_antisymm hh.2 b⟩
      · rintro (h | h)
        · exact absurd h (not_lt.2 a)
        · exact absurd h (not_lt.2 b)
    · obtain ⟨a, -, b⟩ := negL_bounds hN
      refine ⟨?_, ?_⟩
      · by_contra hh
        simp only [hv_def, mem_union, mem_ofPred_eq, not_or, not_lt] at hh
        exact hr0 ⟨le_antisymm hh.1 a, le_antisymm b hh.2⟩
      · rintro (h | h)
        · exact absurd h (not_lt.2 a)
        · exact absurd h (not_lt.2 b)
  have hcover : C ⊆ u ∪ v := by
    intro r hr
    rcases hCX hr with h | h
    · exact Or.inl ((key r hr).1 h).1
    · exact Or.inr ((key r hr).2 h).1
  have hdisj : C ∩ (u ∩ v) = ∅ := by
    ext r
    simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
    intro hr hru hrv
    rcases hCX hr with h | h
    · exact ((key r hr).1 h).2 hrv
    · exact ((key r hr).2 h).2 hru
  rcases (isPreconnected_iff_subset_of_disjoint.1 hpc) u v hu hv hcover hdisj with h | h
  · left
    intro r hr
    rcases hCX hr with h' | h'
    · exact h'
    · exact absurd (h hr) ((key r hr).2 h').2
  · right
    intro r hr
    rcases hCX hr with h' | h'
    · exact absurd (h hr) ((key r hr).1 h').2
    · exact h'

def ρL (r : ℝ × ℝ) : ℝ × ℝ := (min r.1 0, max r.2 0)

lemma continuous_ρL : Continuous ρL := by
  unfold ρL; fun_prop

lemma ρL_L {r : ℝ × ℝ} (h : r ∈ L) : ρL r = r := by
  obtain ⟨-, a, b⟩ := L_bounds h
  ext
  · simp [ρL, a]
  · simp [ρL, b]

lemma ρL_negL {r : ℝ × ℝ} (h : r ∈ -L) : ρL r = 0 := by
  obtain ⟨a, -, b⟩ := negL_bounds h
  ext
  · simp [ρL, a]
  · simp [ρL, b]

lemma inter_L_preconn {C : Set (ℝ × ℝ)} (hpc : IsPreconnected C) (hCX : C ⊆ Xs) :
    IsPreconnected (C ∩ L) := by
  by_cases h0 : (0 : ℝ × ℝ) ∈ C
  · have e : C ∩ L = ρL '' C := by
      ext r
      constructor
      · rintro ⟨hr, hL⟩; exact ⟨r, hr, ρL_L hL⟩
      · rintro ⟨r', hr', rfl⟩
        rcases hCX hr' with h | h
        · rw [ρL_L h]; exact ⟨hr', h⟩
        · rw [ρL_negL h]; exact ⟨h0, zero_mem_L⟩
    rw [e]; exact hpc.image _ continuous_ρL.continuousOn
  · rcases split_of_zero_not_mem hpc hCX h0 with h | h
    · rw [inter_eq_left.2 h]; exact hpc
    · have e : C ∩ L = ∅ := by
        ext r
        simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
        intro hr hL
        have := L_inter_negL hL (h hr)
        subst this; exact h0 hr
      rw [e]; exact isPreconnected_empty

lemma neg_sub_Xs {C : Set (ℝ × ℝ)} (h : C ⊆ Xs) : -C ⊆ Xs := by
  intro r hr
  have := Xs_neg (h (Set.mem_neg.1 hr))
  simpa using this

lemma inter_negL_preconn {C : Set (ℝ × ℝ)} (hpc : IsPreconnected C) (hCX : C ⊆ Xs) :
    IsPreconnected (C ∩ -L) := by
  have := inter_L_preconn (preconn_neg hpc) (neg_sub_Xs hCX)
  have e : C ∩ -L = -(-C ∩ L) := by ext r; simp [Set.mem_neg]
  rw [e]; exact preconn_neg this

lemma hu_Xs {C1 C2 : Set (ℝ × ℝ)} (hC1 : IsClosed C1) (hp1 : IsPreconnected C1)
    (hX1 : C1 ⊆ Xs) (hC2 : IsClosed C2) (hp2 : IsPreconnected C2) (hX2 : C2 ⊆ Xs) :
    IsPreconnected (C1 ∩ C2) := by
  have hL : IsPreconnected (C1 ∩ C2 ∩ L) := by
    have := hu_L (hC1.inter L_closed) (inter_L_preconn hp1 hX1) inter_subset_right
      (hC2.inter L_closed) (inter_L_preconn hp2 hX2) inter_subset_right
    have e : C1 ∩ C2 ∩ L = (C1 ∩ L) ∩ (C2 ∩ L) := by ext; simp only [mem_inter_iff]; tauto
    rwa [e]
  have hN : IsPreconnected (C1 ∩ C2 ∩ -L) := by
    have := hu_negL (hC1.inter negL_closed) (inter_negL_preconn hp1 hX1) inter_subset_right
      (hC2.inter negL_closed) (inter_negL_preconn hp2 hX2) inter_subset_right
    have e : C1 ∩ C2 ∩ -L = (C1 ∩ -L) ∩ (C2 ∩ -L) := by
      ext; simp only [mem_inter_iff]; tauto
    rwa [e]
  by_cases h0 : (0 : ℝ × ℝ) ∈ C1 ∧ (0 : ℝ × ℝ) ∈ C2
  · have e : C1 ∩ C2 = (C1 ∩ C2 ∩ L) ∪ (C1 ∩ C2 ∩ -L) := by
      rw [← inter_union_distrib_left]
      exact (inter_eq_left.2 (fun r (hr : r ∈ C1 ∩ C2) => hX1 hr.1)).symm
    rw [e]
    exact hL.union 0 ⟨h0, zero_mem_L⟩ ⟨h0, zero_mem_negL⟩ hN
  · have aux : ∀ D : Set (ℝ × ℝ), (C1 ∩ C2 ⊆ D) → C1 ∩ C2 = C1 ∩ C2 ∩ D := fun D h =>
      (inter_eq_left.2 h).symm
    rw [not_and_or] at h0
    rcases h0 with h | h
    · rcases split_of_zero_not_mem hp1 hX1 h with h' | h'
      · rw [aux L (fun r hr => h' hr.1)]; exact hL
      · rw [aux (-L) (fun r hr => h' hr.1)]; exact hN
    · rcases split_of_zero_not_mem hp2 hX2 h with h' | h'
      · rw [aux L (fun r hr => h' hr.2)]; exact hL
      · rw [aux (-L) (fun r hr => h' hr.2)]; exact hN

/-! ## The dendroid `X` -/

abbrev X : Type := ↥Xs

lemma A_mem_Xs : A ∈ Xs := Or.inl A_mem_L

lemma zero_mem_Xs : (0 : ℝ × ℝ) ∈ Xs := Or.inl zero_mem_L

instance : CompactSpace X := isCompact_iff_compactSpace.mp Xs_compact

instance : ConnectedSpace X :=
  isConnected_iff_connectedSpace.mp ⟨⟨0, zero_mem_Xs⟩, Xs_preconnected⟩

instance : Nontrivial X := by
  refine ⟨⟨⟨A, A_mem_Xs⟩, ⟨0, zero_mem_Xs⟩, fun h => ?_⟩⟩
  have := congrArg (fun z : X => (z : ℝ × ℝ).1) h
  simp [A] at this

lemma val_image_preconn {C : Set X} :
    IsPreconnected (((↑) : X → ℝ × ℝ) '' C) ↔ IsPreconnected C :=
  Topology.IsInducing.subtypeVal.isPreconnected_image

lemma val_image_sub (C : Set X) : ((↑) : X → ℝ × ℝ) '' C ⊆ Xs := by
  rintro _ ⟨z, -, rfl⟩; exact z.property

lemma hu_X : ∀ C1 C2 : Set X, IsCompact C1 ∧ IsConnected C1 → IsCompact C2 ∧ IsConnected C2 →
    IsPreconnected (C1 ∩ C2) := by
  intro C1 C2 h1 h2
  rw [← val_image_preconn, image_inter Subtype.val_injective]
  exact hu_Xs (h1.1.image continuous_subtypeVal).isClosed
    (val_image_preconn.2 h1.2.isPreconnected) (val_image_sub C1)
    (h2.1.image continuous_subtypeVal).isClosed
    (val_image_preconn.2 h2.2.isPreconnected) (val_image_sub C2)

lemma L_starConvex : StarConvex ℝ A L := by
  intro y hy a b ha hb hab
  obtain ⟨x, hx, t, ht, rfl⟩ := mem_Lc.1 hy
  obtain rfl : a = 1 - b := by linarith
  have e : (1 - b) • A + b • pt x t = pt (-(1 - b) + b * x) t := by
    ext
    · simp [A, pt, smul_eq_mul]
    · simp [A, pt, smul_eq_mul]; ring
  rw [e]
  refine pt_mem_Lc ⟨?_, ?_⟩ ht
  · nlinarith [hx.1]
  · nlinarith [hx.2]

lemma negL_starConvex : StarConvex ℝ (-A) (-L) := L_starConvex.neg

instance : InjectivelyPathConnectedSpace X := by
  let a : X := ⟨A, A_mem_Xs⟩
  let o : X := ⟨0, zero_mem_Xs⟩
  let b : X := ⟨-A, Or.inr (by simpa using A_mem_L)⟩
  have hao : ArcJoined a o :=
    arcJoined_of_segment_subset ((L_starConvex.segment_subset zero_mem_L).trans L_sub_Xs)
  have hob : ArcJoined o b := by
    apply arcJoined_of_segment_subset
    rw [segment_symm]
    exact (negL_starConvex.segment_subset zero_mem_negL).trans negL_sub_Xs
  have h : ∀ z : X, ArcJoined a z := by
    intro z
    rcases z.property with hz | hz
    · exact arcJoined_of_segment_subset ((L_starConvex.segment_subset hz).trans L_sub_Xs)
    · have hbz : ArcJoined b z :=
        arcJoined_of_segment_subset ((negL_starConvex.segment_subset hz).trans negL_sub_Xs)
      exact hao.trans (hob.trans hbz)
  exact ⟨fun x y hxy => ((h x).symm.trans (h y)) hxy⟩

lemma isContinuum_X : IsContinuum X := ⟨inferInstance, inferInstance, inferInstance, inferInstance⟩

lemma isDendroid_X : IsDendroid X :=
  ⟨⟨isContinuum_X, inferInstance⟩, inferInstance, ⟨isContinuum_X, hu_X⟩⟩

/-! ## Strict point `T`-asymmetry -/

lemma not_mem_T {z w : X} (K : Set (ℝ × ℝ)) (hKc : IsCompact K) (hKp : IsPreconnected K)
    (hKX : K ⊆ Xs) (V : Set (ℝ × ℝ)) (hV : IsOpen V) (hzV : (z : ℝ × ℝ) ∈ V)
    (hVK : V ∩ Xs ⊆ K) (hw : (w : ℝ × ℝ) ∉ K) : z ∉ JonesT ({w} : Set X) := by
  intro hz
  simp only [JonesT, mem_ofPred_eq] at hz
  set K' : Set X := ((↑) : X → ℝ × ℝ) ⁻¹' K with hK'
  have hK'img : ((↑) : X → ℝ × ℝ) '' K' = K := by
    rw [hK', Subtype.image_preimage_coe]; exact inter_eq_right.2 hKX
  have hzK' : z ∈ K' := hVK ⟨hzV, z.property⟩
  have hcomp : IsCompact K' := (hKc.isClosed.preimage continuous_subtypeVal).isCompact
  have hconn : IsConnected K' := ⟨⟨z, hzK'⟩, val_image_preconn.1 (hK'img ▸ hKp)⟩
  have hint : z ∈ interior K' :=
    mem_interior.2 ⟨((↑) : X → ℝ × ℝ) ⁻¹' V, fun y hy => hVK ⟨hy, y.property⟩,
      hV.preimage continuous_subtypeVal, hzV⟩
  obtain ⟨y, hyK, hyw⟩ := hz K' hcomp hconn hint
  rw [mem_singleton_iff] at hyw
  subst hyw
  exact hw hyK

lemma Lc_sub_L {c : ℝ} (hc : c ≤ 0) : Lc c ⊆ L := by
  intro r hr
  obtain ⟨x, hx, t, ht, rfl⟩ := mem_Lc.1 hr
  exact pt_mem_Lc ⟨hx.1, hx.2.trans hc⟩ ht

lemma Lc_fst_le {c : ℝ} {r : ℝ × ℝ} (h : r ∈ Lc c) : r.1 ≤ c := by
  obtain ⟨x, hx, t, ht, rfl⟩ := mem_Lc.1 h; exact hx.2

lemma not_mem_T_left {z w : X} {c : ℝ} (hc : c ≤ 0) (hz : (z : ℝ × ℝ).1 < c)
    (hw : c < (w : ℝ × ℝ).1) : z ∉ JonesT ({w} : Set X) := by
  refine not_mem_T (Lc c) (Lc_compact c) (Lc_preconnected c) ((Lc_sub_L hc).trans L_sub_Xs)
    {r | r.1 < c} (isOpen_lt continuous_fst continuous_const) hz ?_ ?_
  · rintro r ⟨hrV, hrX⟩
    rcases hrX with hL | hN
    · obtain ⟨x, hx, t, ht, rfl⟩ := mem_Lc.1 hL
      exact pt_mem_Lc ⟨hx.1, le_of_lt hrV⟩ ht
    · exact absurd (negL_bounds hN).1 (not_le.2 (lt_of_lt_of_le hrV hc))
  · intro h; exact absurd (Lc_fst_le h) (not_le.2 hw)

lemma not_mem_T_right {z w : X} {d : ℝ} (hd : 0 ≤ d) (hz : d < (z : ℝ × ℝ).1)
    (hw : (w : ℝ × ℝ).1 < d) : z ∉ JonesT ({w} : Set X) := by
  have hsub : -Lc (-d) ⊆ Xs := by
    intro r hr
    exact negL_sub_Xs (Set.mem_neg.2 (Lc_sub_L (by linarith) (Set.mem_neg.1 hr)))
  refine not_mem_T (-Lc (-d)) (compact_neg (Lc_compact _)) (preconn_neg (Lc_preconnected _)) hsub
    {r | d < r.1} (isOpen_lt continuous_const continuous_fst) hz ?_ ?_
  · rintro r ⟨hrV, hrX⟩
    rcases hrX with hL | hN
    · exact absurd (L_bounds hL).2.1 (not_le.2 (lt_of_le_of_lt hd hrV))
    · obtain ⟨x, hx, t, ht, he⟩ := mem_Lc.1 (Set.mem_neg.1 hN)
      have hx' : x = -r.1 := by
        have := congrArg Prod.fst he; simpa using this
      apply Set.mem_neg.2
      rw [← he]
      refine pt_mem_Lc ⟨hx.1, ?_⟩ ht
      simp only [mem_ofPred_eq] at hrV
      linarith
  · intro h
    have := Lc_fst_le (Set.mem_neg.1 h)
    simp only [Prod.fst_neg] at this
    linarith

lemma lt_case (p q : X) (h : (p : ℝ × ℝ).1 < (q : ℝ × ℝ).1) :
    p ∉ JonesT ({q} : Set X) ∨ q ∉ JonesT ({p} : Set X) := by
  by_cases hp0 : (p : ℝ × ℝ).1 < 0
  · left
    have h1 : (p : ℝ × ℝ).1 < min (q : ℝ × ℝ).1 0 := lt_min h hp0
    refine not_mem_T_left (c := ((p : ℝ × ℝ).1 + min (q : ℝ × ℝ).1 0) / 2) ?_ ?_ ?_
    · have := min_le_right (q : ℝ × ℝ).1 0; linarith
    · linarith
    · have := min_le_left (q : ℝ × ℝ).1 0; linarith
  · right
    rw [not_lt] at hp0
    exact not_mem_T_right (d := ((p : ℝ × ℝ).1 + (q : ℝ × ℝ).1) / 2) (by linarith)
      (by linarith) (by linarith)

lemma S_eq_tn {s : ℝ} (hs : s ∈ S) (h0 : s ≠ 0) : ∃ n, s = tn n := by
  rcases hs with rfl | ⟨n, rfl⟩
  · exact absurd rfl h0
  · exact ⟨n, rfl⟩

lemma offbase_L {z w : X} (hzL : (z : ℝ × ℝ) ∈ L) (hx : (z : ℝ × ℝ).1 = (w : ℝ × ℝ).1)
    (hzw : z ≠ w) (h2 : (z : ℝ × ℝ).2 ≠ 0) : z ∉ JonesT ({w} : Set X) := by
  obtain ⟨x, hx', s, hs, hzpt⟩ := mem_Lc.1 hzL
  have hs0 : s ≠ 0 := by
    rintro rfl; apply h2; rw [← hzpt]; simp
  have hx1 : x ≠ -1 := by
    rintro rfl; apply h2; rw [← hzpt]; simp
  obtain ⟨n, rfl⟩ := S_eq_tn hs hs0
  refine not_mem_T (leg (tn n)) (leg_compact _) (leg_preconnected _)
    ((leg_sub_L (tn_mem_S n)).trans L_sub_Xs) (U n) (U_open n) ?_ ?_ ?_
  · rw [← hzpt]; exact pt_mem_U (lt_of_le_of_ne hx'.1 (Ne.symm hx1))
  · rintro r ⟨hrU, hrX⟩; exact U_inter_Xs hrX hrU
  · intro hw
    apply hzw
    apply Subtype.ext
    rw [(mem_leg hw).1, ← hx, ← hzpt]
    simp

lemma offbase (z w : X) (hx : (z : ℝ × ℝ).1 = (w : ℝ × ℝ).1)
    (hzw : z ≠ w) (h2 : (z : ℝ × ℝ).2 ≠ 0) : z ∉ JonesT ({w} : Set X) := by
  rcases z.property with hzL | hzN
  · exact offbase_L hzL hx hzw h2
  · -- reflect through the origin
    obtain ⟨x, hx', s, hs, hzpt⟩ := mem_Lc.1 (Set.mem_neg.1 hzN)
    have hs0 : s ≠ 0 := by
      rintro rfl; apply h2
      have := congrArg Prod.snd hzpt; simp at this; linarith
    have hx1 : x ≠ -1 := by
      rintro rfl; apply h2
      have := congrArg Prod.snd hzpt; simp at this; linarith
    obtain ⟨n, rfl⟩ := S_eq_tn hs hs0
    have hsub : -leg (tn n) ⊆ Xs := by
      intro r hr
      exact negL_sub_Xs (Set.mem_neg.2 (leg_sub_L (tn_mem_S n) (Set.mem_neg.1 hr)))
    refine not_mem_T (-leg (tn n)) (compact_neg (leg_compact _))
      (preconn_neg (leg_preconnected _)) hsub (Neg.neg ⁻¹' U n)
      ((U_open n).preimage continuous_neg) ?_ ?_ ?_
    · change -(z : ℝ × ℝ) ∈ U n
      rw [← hzpt]; exact pt_mem_U (lt_of_le_of_ne hx'.1 (Ne.symm hx1))
    · rintro r ⟨hrU, hrX⟩
      exact Set.mem_neg.2 (U_inter_Xs (Xs_neg hrX) hrU)
    · intro hw
      apply hzw
      have h1 := (mem_leg (Set.mem_neg.1 hw)).1
      apply Subtype.ext
      apply neg_injective
      rw [h1, ← hzpt]
      simp only [Prod.fst_neg]
      congr 1
      have := congrArg Prod.fst hzpt
      simp at this
      linarith

lemma spta : ∀ p q : X, p ≠ q → p ∈ JonesT ({q} : Set X) → q ∉ JonesT ({p} : Set X) := by
  intro p q hpq hp hq
  rcases lt_trichotomy (p : ℝ × ℝ).1 (q : ℝ × ℝ).1 with h | h | h
  · rcases lt_case p q h with h' | h'
    · exact h' hp
    · exact h' hq
  · have h2 : (p : ℝ × ℝ).2 ≠ (q : ℝ × ℝ).2 := by
      intro h2; exact hpq (Subtype.ext (Prod.ext h h2))
    by_cases hp2 : (p : ℝ × ℝ).2 = 0
    · have hq2 : (q : ℝ × ℝ).2 ≠ 0 := by rw [← hp2]; exact Ne.symm h2
      exact offbase q p h.symm (Ne.symm hpq) hq2 hq
    · exact offbase p q h hpq hp2 hp
  · rcases lt_case q p h with h' | h'
    · exact h' hq
    · exact h' hp

/-! ## Directed intersections of continua -/

lemma preconn_sInter {Y : Type*} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    (𝒞 : Set (Set Y)) (hne : 𝒞.Nonempty) (hdir : ∀ C1 ∈ 𝒞, ∀ C2 ∈ 𝒞, C1 ∩ C2 ∈ 𝒞)
    (hcl : ∀ C ∈ 𝒞, IsClosed C) (hpc : ∀ C ∈ 𝒞, IsPreconnected C) :
    IsPreconnected (⋂₀ 𝒞) := by
  rw [isPreconnected_iff_subset_of_disjoint_closed]
  intro u v hu hv hI hIuv
  set I := ⋂₀ 𝒞 with hI_def
  have hIc : IsClosed I := isClosed_sInter hcl
  have hd : Disjoint (I ∩ u) (I ∩ v) := by
    rw [Set.disjoint_iff]
    rintro x ⟨⟨hxI, hxu⟩, ⟨-, hxv⟩⟩
    have : x ∈ I ∩ (u ∩ v) := ⟨hxI, hxu, hxv⟩
    rw [hIuv] at this; exact this
  obtain ⟨U, V, hU, hV, hFU, hFV, hUV⟩ := normal_separation (hIc.inter hu) (hIc.inter hv) hd
  have hex : ∃ C ∈ 𝒞, C ⊆ U ∪ V := by
    by_contra hcon
    have hcon' : ∀ C : 𝒞, ((C : Set Y) \ (U ∪ V)).Nonempty := by
      intro C
      obtain ⟨a, ha, ha'⟩ := Set.not_subset.1 (fun h => hcon ⟨C, C.property, h⟩)
      exact ⟨a, ha, ha'⟩
    have : Nonempty 𝒞 := ⟨⟨hne.some, hne.some_mem⟩⟩
    obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      (fun C : 𝒞 => (C : Set Y) \ (U ∪ V))
      (by
        intro C1 C2
        refine ⟨⟨C1 ∩ C2, hdir _ C1.property _ C2.property⟩, ?_, ?_⟩
        · exact sdiff_subset_sdiff_left inter_subset_left
        · exact sdiff_subset_sdiff_left inter_subset_right)
      hcon'
      (fun C => ((hcl _ C.property).sdiff (hU.union hV)).isCompact)
      (fun C => (hcl _ C.property).sdiff (hU.union hV))
    rw [mem_iInter] at hx
    have hxI : x ∈ I := mem_sInter.2 fun C hC => (hx ⟨C, hC⟩).1
    have hxn : x ∉ U ∪ V := (hx ⟨hne.some, hne.some_mem⟩).2
    rcases hI hxI with h | h
    · exact hxn (Or.inl (hFU ⟨hxI, h⟩))
    · exact hxn (Or.inr (hFV ⟨hxI, h⟩))
  obtain ⟨C, hC, hCUV⟩ := hex
  have hIC : I ⊆ C := sInter_subset_of_mem hC
  rcases (isPreconnected_iff_subset_of_disjoint.1 (hpc C hC)) U V hU hV hCUV
      (by rw [hUV.inter_eq, inter_empty]) with h | h
  · left
    intro x hx
    rcases hI hx with h' | h'
    · exact h'
    · exact absurd (hFV ⟨hx, h'⟩) (Set.disjoint_left.1 hUV (h (hIC hx)))
  · right
    intro x hx
    rcases hI hx with h' | h'
    · exact absurd (hFU ⟨hx, h'⟩) (Set.disjoint_right.1 hUV (h (hIC hx)))
    · exact h'

/-! ## Minimal continua through two points -/

def 𝒞 (p y : X) : Set (Set X) := {C | IsCompact C ∧ IsConnected C ∧ p ∈ C ∧ y ∈ C}

lemma 𝒞_inter {p y : X} {C1 C2 : Set X} (h1 : C1 ∈ 𝒞 p y) (h2 : C2 ∈ 𝒞 p y) :
    C1 ∩ C2 ∈ 𝒞 p y :=
  ⟨h1.1.inter_right h2.1.isClosed,
    ⟨⟨p, h1.2.2.1, h2.2.2.1⟩, hu_X C1 C2 ⟨h1.1, h1.2.1⟩ ⟨h2.1, h2.2.1⟩⟩,
    ⟨h1.2.2.1, h2.2.2.1⟩, ⟨h1.2.2.2, h2.2.2.2⟩⟩

lemma univ_mem_𝒞 (p y : X) : (univ : Set X) ∈ 𝒞 p y :=
  ⟨isCompact_univ, isConnected_univ, trivial, trivial⟩

lemma M_closed (p y : X) : IsClosed (⋂₀ 𝒞 p y) := isClosed_sInter fun _ hC => hC.1.isClosed

lemma M_mem (p y : X) : p ∈ ⋂₀ 𝒞 p y ∧ y ∈ ⋂₀ 𝒞 p y :=
  ⟨mem_sInter.2 fun _ hC => hC.2.2.1, mem_sInter.2 fun _ hC => hC.2.2.2⟩

lemma M_connected (p y : X) : IsConnected (⋂₀ 𝒞 p y) :=
  ⟨⟨p, (M_mem p y).1⟩, preconn_sInter _ ⟨_, univ_mem_𝒞 p y⟩ (fun _ h1 _ h2 => 𝒞_inter h1 h2)
    (fun _ hC => hC.1.isClosed) (fun _ hC => hC.2.1.isPreconnected)⟩

def Mh (p y : X) : SubcontinuumHyperspace X :=
  ⟨⟨⋂₀ 𝒞 p y, M_closed p y, ⟨p, (M_mem p y).1⟩⟩, M_connected p y⟩

lemma Mh_spec (p y : X) : p ∈ (Mh p y).val.val ∧ y ∈ (Mh p y).val.val ∧
    ∀ C : Set X, IsCompact C → IsConnected C → p ∈ C → y ∈ C → (Mh p y).val.val ⊆ C :=
  ⟨(M_mem p y).1, (M_mem p y).2, fun _ h1 h2 h3 h4 => sInter_subset_of_mem ⟨h1, h2, h3, h4⟩⟩

/-! ## Non-smoothness -/

lemma not_smooth_at (p a c : X) (s : ℕ → X)
    (hcut : ∀ n, ∀ C : Set X, IsCompact C → IsConnected C → p ∈ C → s n ∈ C → c ∈ C)
    (C0 : Set X) (h0 : IsCompact C0 ∧ IsConnected C0 ∧ p ∈ C0 ∧ a ∈ C0) (hc0 : c ∉ C0) :
    ¬ (∀ (K : ℕ → SubcontinuumHyperspace X) (L' : SubcontinuumHyperspace X),
      (∀ n, p ∈ (K n).val.val ∧ s n ∈ (K n).val.val ∧
        ∀ C : Set X, IsCompact C → IsConnected C → p ∈ C → s n ∈ C → (K n).val.val ⊆ C) →
      (p ∈ L'.val.val ∧ a ∈ L'.val.val ∧
        ∀ C : Set X, IsCompact C → IsConnected C → p ∈ C → a ∈ C → L'.val.val ⊆ C) →
      Tendsto K atTop (𝓝 L')) := by
  intro h
  have ht := h (fun n => Mh p (s n)) (Mh p a) (fun n => Mh_spec p (s n)) (Mh_spec p a)
  set W : Set (VietorisHyperspace X) := {F | F.val ⊆ {c}ᶜ} with hW
  have hWo : IsOpen W :=
    TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨{c}ᶜ, isOpen_compl_singleton, rfl⟩)
  have hUo : IsOpen (Subtype.val ⁻¹' W : Set (SubcontinuumHyperspace X)) :=
    hWo.preimage continuous_subtypeVal
  have hmem : Mh p a ∈ (Subtype.val ⁻¹' W : Set (SubcontinuumHyperspace X)) := by
    intro x hx hxc
    rw [mem_singleton_iff] at hxc
    subst hxc
    exact hc0 ((Mh_spec p a).2.2 C0 h0.1 h0.2.1 h0.2.2.1 h0.2.2.2 hx)
  obtain ⟨n, hn⟩ := (ht.eventually (hUo.mem_nhds hmem)).exists
  have hc : c ∈ (Mh p (s n)).val.val :=
    mem_sInter.2 fun C hC => hcut n C hC.1 hC.2.1 hC.2.2.1 hC.2.2.2
  exact hn hc rfl

lemma cut {C : Set (ℝ × ℝ)} (hpc : IsPreconnected C) (hCX : C ⊆ Xs) {r0 : ℝ × ℝ}
    (hr0 : r0 ∈ C) (hr0N : r0 ∈ -L) (n : ℕ) (hq : pt 0 (tn n) ∈ C) : A ∈ C := by
  by_contra hA
  have hv : IsOpen (leg (tn n))ᶜ := (leg_compact _).isClosed.isOpen_compl
  have hcover : C ⊆ U n ∪ (leg (tn n))ᶜ := by
    intro r hr
    by_cases hl : r ∈ leg (tn n)
    · left
      obtain ⟨e, h1, -⟩ := mem_leg hl
      have hr1 : r.1 ≠ -1 := by
        intro h; rw [e, h, pt_neg_one] at hr; exact hA hr
      rw [e]; exact pt_mem_U (lt_of_le_of_ne h1 (Ne.symm hr1))
    · right; exact hl
  have hCu : (C ∩ U n).Nonempty := ⟨_, hq, pt_mem_U (by norm_num)⟩
  have hCv : (C ∩ (leg (tn n))ᶜ).Nonempty := by
    refine ⟨r0, hr0, fun hl => ?_⟩
    have h0 := L_inter_negL (leg_sub_L (tn_mem_S n) hl) hr0N
    subst h0
    obtain ⟨e, -, -⟩ := mem_leg hl
    have := congrArg Prod.snd e
    simp at this
    exact tn_ne_zero n this.symm
  obtain ⟨r, hr, hru, hrv⟩ := hpc _ _ (U_open n) hv hcover hCu hCv
  exact hrv (U_inter_Xs (hCX hr) hru)

lemma cut_X_right (p : X) (hp : (p : ℝ × ℝ) ∈ -L) (n : ℕ) (hs : pt 0 (tn n) ∈ Xs)
    (C : Set X) (hC : IsConnected C) (hpC : p ∈ C) (hsC : (⟨pt 0 (tn n), hs⟩ : X) ∈ C) :
    (⟨A, A_mem_Xs⟩ : X) ∈ C := by
  have := cut (val_image_preconn.2 hC.isPreconnected) (val_image_sub C) ⟨p, hpC, rfl⟩ hp n
    ⟨_, hsC, rfl⟩
  obtain ⟨z, hz, hzA⟩ := this
  have : z = ⟨A, A_mem_Xs⟩ := Subtype.ext hzA
  rwa [← this]

lemma negA_mem_Xs : -A ∈ Xs := Or.inr (by rw [Set.mem_neg, neg_neg]; exact A_mem_L)

lemma cut_X_left (p : X) (hp : (p : ℝ × ℝ) ∈ L) (n : ℕ) (hs : -pt 0 (tn n) ∈ Xs)
    (C : Set X) (hC : IsConnected C) (hpC : p ∈ C) (hsC : (⟨-pt 0 (tn n), hs⟩ : X) ∈ C) :
    (⟨-A, negA_mem_Xs⟩ : X) ∈ C := by
  set D : Set (ℝ × ℝ) := ((↑) : X → ℝ × ℝ) '' C
  have hD : IsPreconnected D := val_image_preconn.2 hC.isPreconnected
  have := cut (preconn_neg hD) (neg_sub_Xs (val_image_sub C))
    (r0 := -(p : ℝ × ℝ)) (by rw [Set.mem_neg, neg_neg]; exact ⟨p, hpC, rfl⟩)
    (by rw [Set.mem_neg, neg_neg]; exact hp) n
    (by rw [Set.mem_neg]; exact ⟨_, hsC, rfl⟩)
  rw [Set.mem_neg] at this
  obtain ⟨z, hz, hzA⟩ := this
  have : z = ⟨-A, negA_mem_Xs⟩ := Subtype.ext hzA
  rwa [← this]

lemma tendsto_pt : Tendsto (fun n : ℕ => pt 0 (tn n)) atTop (𝓝 0) := by
  have h1 : Continuous (fun t : ℝ => pt 0 t) := by unfold pt; fun_prop
  have h2 := (h1.tendsto 0).comp tendsto_one_div_add_atTop_nhds_zero_nat
  rw [pt_zero_zero] at h2
  exact h2

lemma pt_tn_mem_L (n : ℕ) : pt 0 (tn n) ∈ L := pt_mem_Lc ⟨by norm_num, le_rfl⟩ (tn_mem_S n)

lemma preimage_C0 {K : Set (ℝ × ℝ)} (hK : IsCompact K) (hKp : IsPreconnected K) (hKX : K ⊆ Xs)
    (p : X) (hp : (p : ℝ × ℝ) ∈ K) :
    IsCompact (((↑) : X → ℝ × ℝ) ⁻¹' K) ∧ IsConnected (((↑) : X → ℝ × ℝ) ⁻¹' K) := by
  have hK'img : ((↑) : X → ℝ × ℝ) '' (((↑) : X → ℝ × ℝ) ⁻¹' K) = K := by
    rw [Subtype.image_preimage_coe]; exact inter_eq_right.2 hKX
  exact ⟨(hK.isClosed.preimage continuous_subtypeVal).isCompact,
    ⟨⟨p, hp⟩, val_image_preconn.1 (by rw [hK'img]; exact hKp)⟩⟩

/-- Verified resolution of TBE-OP-4036. -/
public theorem disproved : ¬ Lewis157BellamyDendroidStrictPointTAsymmetryImpliesSmooth := by
  intro h
  obtain ⟨-, p, hp⟩ := h X isDendroid_X spta
  rcases p.property with hpL | hpN
  · -- `p` in the left fan: legs of the right fan converge to the origin through `B = -A`
    have hsX : ∀ n, -pt 0 (tn n) ∈ Xs := fun n =>
      Or.inr (by rw [Set.mem_neg, neg_neg]; exact pt_tn_mem_L n)
    let s : ℕ → X := fun n => ⟨-pt 0 (tn n), hsX n⟩
    let a : X := ⟨0, zero_mem_Xs⟩
    have hs : Tendsto s atTop (𝓝 a) := by
      apply tendsto_subtype_rng.2
      have := (continuous_neg.tendsto (0 : ℝ × ℝ)).comp tendsto_pt
      rw [neg_zero] at this
      exact this
    obtain ⟨hc1, hc2⟩ := preimage_C0 (Lc_compact 0) (Lc_preconnected 0) L_sub_Xs p hpL
    refine not_smooth_at p a ⟨-A, negA_mem_Xs⟩ s
      (fun n C _ hC hpC hsC => cut_X_left p hpL n (hsX n) C hC hpC hsC)
      _ ⟨hc1, hc2, hpL, zero_mem_L⟩ ?_ (hp s a hs)
    intro hA
    have := (L_bounds hA).2.1
    simp [A] at this
    linarith
  · -- `p` in the right fan: legs of the left fan converge to the origin through `A`
    have hsX : ∀ n, pt 0 (tn n) ∈ Xs := fun n => Or.inl (pt_tn_mem_L n)
    let s : ℕ → X := fun n => ⟨pt 0 (tn n), hsX n⟩
    let a : X := ⟨0, zero_mem_Xs⟩
    have hs : Tendsto s atTop (𝓝 a) := tendsto_subtype_rng.2 tendsto_pt
    obtain ⟨hc1, hc2⟩ :=
      preimage_C0 (compact_neg (Lc_compact 0)) (preconn_neg (Lc_preconnected 0)) negL_sub_Xs p hpN
    refine not_smooth_at p a ⟨A, A_mem_Xs⟩ s
      (fun n C _ hC hpC hsC => cut_X_right p hpN n (hsX n) C hC hpC hsC)
      _ ⟨hc1, hc2, hpN, zero_mem_negL⟩ ?_ (hp s a hs)
    intro hA
    have := (negL_bounds hA).1
    simp [A] at this
    linarith

end

end TopologyByExample.OpenProblems.Solutions.TbeOp4036
