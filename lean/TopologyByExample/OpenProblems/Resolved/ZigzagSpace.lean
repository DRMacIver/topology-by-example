/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Tactic

/-!
# A continuum of zigzags between two points

The space consists of the segment from `(0,0,0)` to `(1,0,0)` and of pieces `L n`. The piece `L n`
is the image of a planar graph `G n` under the map `P n`, which collapses the two vertical sides of
the strip `[0,1] × [0,2n]` to points. The graph contains the curve `u = 1/2 - cos (π r) / 4`,
which oscillates `n` times between `u = 1/4` and `u = 3/4`, horizontal spokes from the left side to
the curve at all even heights, and a horizontal segment from the end of the curve to the right
side.

We show that the space is compact and that every point is joined to `(0,0,0)` in the space by a
Lipschitz path with constant `8`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.ZigzagSpace

/-- The width of the strip at a given place. -/
def w (u : ℝ) : ℝ := u * (1 - u)

/-- The oscillating function. -/
noncomputable def tri (r : ℝ) : ℝ := 1 / 2 - Real.cos (Real.pi * r) / 4

/-- The map of the strip which collapses its vertical sides. -/
noncomputable def P (n : ℕ) (u r : ℝ) : ℝ × ℝ × ℝ :=
  (u, w u / (n + 1), w u * r / (n + 1) ^ 2)

/-- The planar graph. -/
def G (n : ℕ) (u r : ℝ) : Prop :=
  0 ≤ r ∧ r ≤ 2 * n ∧ (u = tri r ∨ (0 ≤ u ∧ u ≤ 1 / 4 ∧ ∃ i : ℕ, r = 2 * i) ∨
    (1 / 4 ≤ u ∧ u ≤ 1 ∧ r = 2 * n))

/-- The pieces of the space. -/
def L (n : ℕ) : Set (ℝ × ℝ × ℝ) := {x | ∃ u r, G n u r ∧ x = P n u r}

/-- The space. -/
def Z : Set (ℝ × ℝ × ℝ) := {x | ∃ u ∈ Icc (0 : ℝ) 1, x = (u, 0, 0)} ∪ ⋃ n, L n

end TopologyByExample.OpenProblems.Resolved.ZigzagSpace

end

namespace TopologyByExample.OpenProblems.Resolved.ZigzagSpace

public theorem tri_mem (r : ℝ) : tri r ∈ Icc (1 / 4 : ℝ) (3 / 4) := by
  constructor <;> unfold tri <;> linarith [Real.cos_le_one (Real.pi * r),
    Real.neg_one_le_cos (Real.pi * r)]

public theorem continuous_tri : Continuous tri := by unfold tri; fun_prop

public theorem tri_even (i : ℕ) : tri (2 * i) = 1 / 4 := by
  have h : Real.cos (Real.pi * (2 * i)) = 1 := by
    rw [show Real.pi * (2 * i) = i * (2 * Real.pi) by ring]; exact Real.cos_nat_mul_two_pi i
  unfold tri; rw [h]; norm_num

private theorem tri_lipschitz (r s : ℝ) : |tri r - tri s| ≤ |r - s| := by
  have h1 : |Real.cos (Real.pi * r) - Real.cos (Real.pi * s)| ≤ |Real.pi * r - Real.pi * s| :=
    Real.abs_cos_sub_cos_le _ _
  rw [← mul_sub, abs_mul, abs_of_pos Real.pi_pos] at h1
  have h2 : |tri r - tri s| = |Real.cos (Real.pi * r) - Real.cos (Real.pi * s)| / 4 := by
    unfold tri
    rw [show 1 / 2 - Real.cos (Real.pi * r) / 4 - (1 / 2 - Real.cos (Real.pi * s) / 4) =
      -((Real.cos (Real.pi * r) - Real.cos (Real.pi * s)) / 4) by ring, abs_neg, abs_div]
    norm_num
  rw [h2]
  nlinarith [Real.pi_le_four, abs_nonneg (r - s)]

public theorem G.mem {n : ℕ} {u r : ℝ} (h : G n u r) : u ∈ Icc (0 : ℝ) 1 := by
  rcases h.2.2 with h | h | h
  · rw [h]; exact ⟨by linarith [(tri_mem r).1], by linarith [(tri_mem r).2]⟩
  · exact ⟨h.1, by linarith [h.2.1]⟩
  · exact ⟨by linarith [h.1], h.2.1⟩

private theorem w_mem {u : ℝ} (h : u ∈ Icc (0 : ℝ) 1) : w u ∈ Icc (0 : ℝ) (1 / 4) :=
  ⟨mul_nonneg h.1 (by linarith [h.2]), by unfold w; nlinarith [sq_nonneg (u - 1 / 2)]⟩

private theorem w_lipschitz {u v : ℝ} (hu : u ∈ Icc (0 : ℝ) 1) (hv : v ∈ Icc (0 : ℝ) 1) :
    |w u - w v| ≤ |u - v| := by
  have h1 : w u - w v = (u - v) * (1 - u - v) := by unfold w; ring
  have h2 : |1 - u - v| ≤ 1 :=
    abs_le.2 ⟨by linarith [hu.2, hv.2], by linarith [hu.1, hv.1]⟩
  rw [h1, abs_mul]
  exact mul_le_of_le_one_right (abs_nonneg _) h2

public theorem continuous_P (n : ℕ) : Continuous fun p : ℝ × ℝ ↦ P n p.1 p.2 := by
  unfold P w
  exact continuous_fst.prodMk (Continuous.prodMk (Continuous.div_const (by fun_prop) _)
    (Continuous.div_const (by fun_prop) _))

private theorem two_mul_le (n : ℕ) : 2 * (n : ℝ) ≤ (n + 1) ^ 2 := by nlinarith [sq_nonneg (n : ℝ)]

private theorem dist_P {n : ℕ} {u v r s : ℝ} (hu : u ∈ Icc (0 : ℝ) 1) (hv : v ∈ Icc (0 : ℝ) 1)
    (hr : 0 ≤ r) (hr' : r ≤ 2 * n) :
    dist (P n u r) (P n v s) ≤ |u - v| + |r - s| := by
  have hn : (1 : ℝ) ≤ n + 1 := by linarith [n.cast_nonneg (α := ℝ)]
  have hn2 : (1 : ℝ) ≤ (n + 1) ^ 2 := one_le_pow₀ hn
  have h1 := w_lipschitz hu hv
  have h2 := w_mem hv
  have h3 := abs_nonneg (r - s)
  refine max_le ?_ (max_le ?_ ?_)
  · rw [Real.dist_eq]; exact le_add_of_nonneg_right h3
  · rw [Real.dist_eq]
    change |w u / (n + 1) - w v / (n + 1)| ≤ _
    rw [← sub_div, abs_div, abs_of_pos (by linarith : (0 : ℝ) < n + 1)]
    exact (div_le_self (abs_nonneg _) hn).trans (h1.trans (le_add_of_nonneg_right h3))
  · rw [Real.dist_eq]
    change |w u * r / (n + 1) ^ 2 - w v * s / (n + 1) ^ 2| ≤ _
    rw [← sub_div, abs_div, abs_of_pos (by linarith : (0 : ℝ) < (n + 1) ^ 2),
      div_le_iff₀ (by linarith)]
    have h4 : w u * r - w v * s = (w u - w v) * r + w v * (r - s) := by ring
    have h5 : |(w u - w v) * r| ≤ |u - v| * (n + 1) ^ 2 := by
      rw [abs_mul, abs_of_nonneg hr]
      exact mul_le_mul h1 (hr'.trans (two_mul_le n)) hr (abs_nonneg _)
    have h6 : |w v * (r - s)| ≤ |r - s| * (n + 1) ^ 2 := by
      rw [abs_mul, abs_of_nonneg h2.1, mul_comm]
      exact mul_le_mul_of_nonneg_left (by linarith [h2.2]) h3
    rw [h4, add_mul]
    exact (abs_add_le _ _).trans (add_le_add h5 h6)

private theorem isCompact_L (n : ℕ) : IsCompact (L n) := by
  let K : Set (ℝ × ℝ) := (fun r ↦ (tri r, r)) '' Icc 0 (2 * n) ∪
    (⋃ i ∈ Finset.range (n + 1), Icc 0 (1 / 4) ×ˢ {2 * (i : ℝ)}) ∪ Icc (1 / 4) 1 ×ˢ {2 * (n : ℝ)}
  have hK : IsCompact K := by
    refine ((isCompact_Icc.image (continuous_tri.prodMk continuous_id)).union
      (Finset.isCompact_biUnion _ fun i _ ↦ isCompact_Icc.prod isCompact_singleton)).union
      (isCompact_Icc.prod isCompact_singleton)
  convert! hK.image (continuous_P n) using 1
  ext x
  constructor
  · rintro ⟨u, r, ⟨h0, h1, h⟩, rfl⟩
    refine ⟨(u, r), ?_, rfl⟩
    rcases h with rfl | ⟨h2, h3, i, rfl⟩ | ⟨h2, h3, rfl⟩
    · exact Or.inl (Or.inl ⟨r, ⟨h0, h1⟩, rfl⟩)
    · refine Or.inl (Or.inr (mem_biUnion (x := i) ?_ ⟨⟨h2, h3⟩, rfl⟩))
      have : (i : ℝ) ≤ n := by linarith
      exact Finset.mem_coe.2 (Finset.mem_range.2 (Nat.lt_succ_of_le (by exact_mod_cast this)))
    · exact Or.inr ⟨⟨h2, h3⟩, rfl⟩
  · rintro ⟨⟨u, r⟩, h, rfl⟩
    refine ⟨u, r, ?_, rfl⟩
    rcases h with (⟨r', hr, h⟩ | h) | ⟨⟨h1, h2⟩, h⟩
    · obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 h
      exact ⟨hr.1, hr.2, Or.inl rfl⟩
    · simp only [mem_iUnion] at h
      obtain ⟨i, hi, ⟨h1, h2⟩, h⟩ := h
      obtain rfl : r = 2 * i := h
      have : (i : ℝ) ≤ n := by exact_mod_cast Nat.lt_succ_iff.1 (Finset.mem_range.1 hi)
      exact ⟨by positivity, by linarith, Or.inr (Or.inl ⟨h1, h2, i, rfl⟩)⟩
    · obtain rfl : r = 2 * n := h
      exact ⟨by positivity, le_rfl, Or.inr (Or.inr ⟨h1, h2, rfl⟩)⟩

public theorem isCompact_Z : IsCompact Z := by
  let box (N : ℕ) : Set (ℝ × ℝ × ℝ) :=
    Icc 0 1 ×ˢ Icc 0 (1 / ((N : ℝ) + 1)) ×ˢ Icc 0 (1 / ((N : ℝ) + 1))
  have hbox (N) : IsCompact (box N) := isCompact_Icc.prod (isCompact_Icc.prod isCompact_Icc)
  have h1 : Z = ⋂ N : ℕ, ((⋃ n ∈ Finset.range N, L n) ∪ box N) := by
    ext x
    rw [mem_iInter]
    constructor
    · rintro (⟨u, hu, rfl⟩ | hx) N
      · have : (0 : ℝ) ≤ 1 / (N + 1) := by positivity
        exact Or.inr ⟨hu, ⟨le_rfl, this⟩, le_rfl, this⟩
      · obtain ⟨n, hn⟩ := mem_iUnion.1 hx
        by_cases h : n < N
        · exact Or.inl (mem_biUnion (Finset.mem_coe.2 (Finset.mem_range.2 h)) hn)
        · obtain ⟨u, r, hG, rfl⟩ := hn
          have h2 := w_mem hG.mem
          have h3 : (N : ℝ) ≤ n := by exact_mod_cast not_lt.1 h
          have h4 : (0 : ℝ) < n + 1 := by positivity
          have h5 : (1 : ℝ) / (n + 1) ≤ 1 / (N + 1) :=
            one_div_le_one_div_of_le (by positivity) (by linarith)
          refine Or.inr ⟨hG.mem, ⟨div_nonneg h2.1 h4.le, ?_⟩,
            div_nonneg (mul_nonneg h2.1 hG.1) (by positivity), ?_⟩
          · exact (div_le_div_of_nonneg_right (by linarith [h2.2]) h4.le).trans h5
          · refine le_trans ?_ h5
            change w u * r / (n + 1) ^ 2 ≤ _
            rw [div_le_div_iff₀ (by positivity) h4]
            have h6 : w u * r ≤ n + 1 := by
              have := mul_le_mul h2.2 hG.2.1 hG.1 (by norm_num)
              linarith [n.cast_nonneg (α := ℝ)]
            nlinarith
    · intro h
      by_cases h2 : x.2 = 0
      · rcases h 0 with h3 | h3
        · simp at h3
        · exact Or.inl ⟨x.1, h3.1, Prod.ext rfl h2⟩
      · refine Or.inr ?_
        obtain ⟨N, hN⟩ : ∃ N : ℕ, x ∉ box N := by
          by_contra! hall
          refine h2 (Prod.ext ?_ ?_)
          · refine le_antisymm (le_of_forall_pos_le_add fun ε hε ↦ ?_) (hall 0).2.1.1
            obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
            exact ((hall N).2.1.2.trans hN.le).trans (by simp)
          · refine le_antisymm (le_of_forall_pos_le_add fun ε hε ↦ ?_) (hall 0).2.2.1
            obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
            exact ((hall N).2.2.2.trans hN.le).trans (by simp)
        obtain ⟨n, -, hn⟩ := mem_iUnion₂.1 ((h N).resolve_right hN)
        exact mem_iUnion.2 ⟨n, hn⟩
  have h2 : IsClosed Z := by
    rw [h1]
    exact isClosed_iInter fun N ↦ ((Finset.isCompact_biUnion _ fun n _ ↦ isCompact_L n).union
      (hbox N)).isClosed
  refine (hbox 0).of_isClosed_subset h2 fun x hx ↦ ?_
  rw [h1, mem_iInter] at hx
  exact (hx 0).resolve_left (by simp)

/-- Two points are joined in the space by a Lipschitz path. -/
@[expose] public def Linked (C : ℝ) (x y : ℝ × ℝ × ℝ) : Prop :=
  ∃ f : ℝ → ℝ × ℝ × ℝ, (∀ t ∈ Icc (0 : ℝ) 1, f t ∈ Z) ∧ f 0 = x ∧ f 1 = y ∧
    ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, dist (f s) (f t) ≤ C * |s - t|

public theorem Linked.symm {C : ℝ} {x y : ℝ × ℝ × ℝ} (h : Linked C x y) : Linked C y x := by
  obtain ⟨f, h1, h2, h3, h4⟩ := h
  refine ⟨fun t ↦ f (1 - t), fun t ht ↦ h1 _ ⟨by linarith [ht.2], by linarith [ht.1]⟩,
    by simp [h3], by simp [h2], fun s hs t ht ↦ ?_⟩
  have := h4 (1 - s) ⟨by linarith [hs.2], by linarith [hs.1]⟩ (1 - t)
    ⟨by linarith [ht.2], by linarith [ht.1]⟩
  rwa [show 1 - s - (1 - t) = t - s by ring, abs_sub_comm] at this

/-- The concatenation of two paths passes through the common end point at time `1/2`. -/
public theorem Linked.concat {C : ℝ} {x y z : ℝ × ℝ × ℝ} (h : Linked C x y) (h' : Linked C y z) :
    ∃ f : ℝ → ℝ × ℝ × ℝ, (∀ t ∈ Icc (0 : ℝ) 1, f t ∈ Z) ∧ f 0 = x ∧ f 1 = z ∧ f (1 / 2) = y ∧
      ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, dist (f s) (f t) ≤ 2 * C * |s - t| := by
  obtain ⟨f, h1, h2, h3, h4⟩ := h
  obtain ⟨g, k1, k2, k3, k4⟩ := h'
  let p (t : ℝ) : ℝ × ℝ × ℝ := if t ≤ 1 / 2 then f (2 * t) else g (2 * t - 1)
  have hp1 {t : ℝ} (ht : t ≤ 1 / 2) : p t = f (2 * t) := ite_eq_left ht
  have hp2 {t : ℝ} (ht : 1 / 2 ≤ t) : p t = g (2 * t - 1) := by
    rcases ht.eq_or_lt with rfl | ht
    · rw [hp1 le_rfl]; norm_num; rw [h3, k2]
    · exact ite_eq_right (not_le.2 ht)
  have key {s t : ℝ} (hs : 0 ≤ s) (hst : s ≤ t) (ht : t ≤ 1) :
      dist (p s) (p t) ≤ 2 * C * (t - s) := by
    have A {s t : ℝ} (hs : 0 ≤ s) (hst : s ≤ t) (ht : t ≤ 1 / 2) :
        dist (p s) (p t) ≤ 2 * C * (t - s) := by
      rw [hp1 ht, hp1 (hst.trans ht)]
      refine (h4 _ ⟨by linarith, by linarith⟩ _ ⟨by linarith, by linarith⟩).trans_eq ?_
      rw [abs_sub_comm, abs_of_nonneg (by linarith)]; ring
    have B {s t : ℝ} (hs : 1 / 2 ≤ s) (hst : s ≤ t) (ht : t ≤ 1) :
        dist (p s) (p t) ≤ 2 * C * (t - s) := by
      rw [hp2 hs, hp2 (hs.trans hst)]
      refine (k4 _ ⟨by linarith, by linarith⟩ _ ⟨by linarith, by linarith⟩).trans_eq ?_
      rw [abs_sub_comm, abs_of_nonneg (by linarith)]; ring
    rcases le_total t (1 / 2) with h | h
    · exact A hs hst h
    rcases le_total (1 / 2) s with h' | h'
    · exact B h' hst ht
    · refine (dist_triangle _ (p (1 / 2)) _).trans ?_
      linarith [A hs h' le_rfl, B le_rfl h ht]
  refine ⟨p, fun t ht ↦ ?_, ?_, ?_, ?_, fun s hs t ht ↦ ?_⟩
  · rcases le_total t (1 / 2) with h | h
    · rw [hp1 h]; exact h1 _ ⟨by linarith [ht.1], by linarith⟩
    · rw [hp2 h]; exact k1 _ ⟨by linarith, by linarith [ht.2]⟩
  · rw [hp1 (by norm_num), mul_zero, h2]
  · rw [hp2 (by norm_num)]; norm_num; exact k3
  · rw [hp1 le_rfl]; norm_num; exact h3
  · rcases le_total s t with h | h
    · rw [abs_sub_comm, abs_of_nonneg (by linarith)]; exact key hs.1 h ht.2
    · rw [dist_comm, abs_of_nonneg (by linarith)]; exact key ht.1 h hs.2

private theorem linked_horizontal {n : ℕ} {u r : ℝ} (hu : u ∈ Icc (0 : ℝ) 1)
    (h : ∀ v, 0 ≤ v → v ≤ u → P n v r ∈ Z) (hr : 0 ≤ r) (hr' : r ≤ 2 * n) :
    Linked 4 0 (P n u r) := by
  refine ⟨fun t ↦ P n (t * u) r, fun t ht ↦ h _ (mul_nonneg ht.1 hu.1)
    (mul_le_of_le_one_left hu.1 ht.2), ?_, by simp, fun s hs t ht ↦ ?_⟩
  · simp [P, w]
  · refine (dist_P ⟨mul_nonneg hs.1 hu.1, mul_le_one₀' hs.2 hu.1 hu.2⟩
      ⟨mul_nonneg ht.1 hu.1, mul_le_one₀' ht.2 hu.1 hu.2⟩ hr hr').trans ?_
    rw [sub_self, abs_zero, add_zero, ← sub_mul, abs_mul, abs_of_nonneg hu.1]
    nlinarith [abs_nonneg (s - t), hu.2, hu.1]
where
  mul_le_one₀' {a b : ℝ} (h1 : a ≤ 1) (h2 : 0 ≤ b) (h3 : b ≤ 1) : a * b ≤ 1 :=
    (mul_le_of_le_one_left h2 h1).trans h3

/-- Every point is joined to the left end point by a Lipschitz path. -/
public theorem linked_zero {x : ℝ × ℝ × ℝ} (hx : x ∈ Z) : Linked 8 0 x := by
  have mono {y} (h : Linked 4 0 y) : Linked 8 0 y := by
    obtain ⟨f, h1, h2, h3, h4⟩ := h
    exact ⟨f, h1, h2, h3, fun s hs t ht ↦
      (h4 s hs t ht).trans (by nlinarith [abs_nonneg (s - t)])⟩
  have mem {n u r} (h : G n u r) : P n u r ∈ Z := Or.inr (mem_iUnion.2 ⟨n, u, r, h, rfl⟩)
  rcases hx with ⟨u, hu, rfl⟩ | hx
  · refine ⟨fun t ↦ (t * u, 0, 0), fun t ht ↦ Or.inl ⟨t * u, ⟨mul_nonneg ht.1 hu.1,
      (mul_le_of_le_one_left hu.1 ht.2).trans hu.2⟩, rfl⟩, by simp, by simp, fun s hs t ht ↦ ?_⟩
    refine max_le ?_ (max_le ?_ ?_)
    · change dist (s * u) (t * u) ≤ _
      rw [Real.dist_eq, ← sub_mul, abs_mul, abs_of_nonneg hu.1]
      nlinarith [abs_nonneg (s - t), hu.2, hu.1]
    · simp
    · simp
  · obtain ⟨n, u, r, ⟨h0, h1, h⟩, rfl⟩ := mem_iUnion.1 hx
    have hsp (i : ℕ) (hi : 2 * (i : ℝ) ≤ 2 * n) {v : ℝ} (hv : 0 ≤ v) (hv' : v ≤ 1 / 4) :
        P n v (2 * i) ∈ Z := mem ⟨by positivity, hi, Or.inr (Or.inl ⟨hv, hv', i, rfl⟩)⟩
    rcases h with rfl | ⟨h2, h3, i, rfl⟩ | ⟨h2, h3, rfl⟩
    · obtain ⟨i, hi⟩ : ∃ i : ℕ, i = ⌊r / 2⌋₊ := ⟨_, rfl⟩
      have h2 : (i : ℝ) ≤ r / 2 := hi ▸ Nat.floor_le (by positivity)
      have h3 : r / 2 < i + 1 := hi ▸ Nat.lt_floor_add_one _
      have h4 := linked_horizontal (n := n) (u := 1 / 4) (r := 2 * i) ⟨by norm_num, by norm_num⟩
        (fun v hv hv' ↦ hsp i (by linarith) hv hv') (by positivity) (by linarith)
      have h5 : Linked 4 (P n (1 / 4) (2 * i)) (P n (tri r) r) := by
        let ρ (t : ℝ) : ℝ := 2 * i + t * (r - 2 * i)
        have hρ {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) : 0 ≤ ρ t ∧ ρ t ≤ 2 * n := by
          have h5 : 0 ≤ t * (r - 2 * i) := mul_nonneg ht.1 (by linarith)
          have h6 : t * (r - 2 * i) ≤ r - 2 * i := mul_le_of_le_one_left (by linarith) ht.2
          exact ⟨by positivity, by simp only [ρ]; linarith⟩
        refine ⟨fun t ↦ P n (tri (ρ t)) (ρ t), fun t ht ↦ mem ⟨(hρ ht).1, (hρ ht).2, Or.inl rfl⟩,
          ?_, ?_, fun s hs t ht ↦ ?_⟩
        · simp only [ρ, zero_mul, add_zero, tri_even]
        · simp only [ρ, one_mul, add_sub_cancel]
        · have hm (t) : tri t ∈ Icc (0 : ℝ) 1 :=
            ⟨by linarith [(tri_mem t).1], by linarith [(tri_mem t).2]⟩
          refine (dist_P (hm _) (hm _) (hρ hs).1 (hρ hs).2).trans ?_
          have h5 : ρ s - ρ t = (s - t) * (r - 2 * i) := by simp only [ρ]; ring
          have h6 : |ρ s - ρ t| ≤ 2 * |s - t| := by
            rw [h5, abs_mul, abs_of_nonneg (by linarith : 0 ≤ r - 2 * i), mul_comm]
            exact mul_le_mul_of_nonneg_right (by linarith) (abs_nonneg _)
          linarith [tri_lipschitz (ρ s) (ρ t)]
      obtain ⟨f, k1, k2, k3, -, k4⟩ := h4.concat h5
      exact ⟨f, k1, k2, k3, fun s hs t ht ↦ (k4 s hs t ht).trans_eq (by ring)⟩
    · exact mono (linked_horizontal ⟨h2, by linarith⟩
        (fun v hv hv' ↦ hsp i h1 hv (hv'.trans h3)) h0 h1)
    · refine mono (linked_horizontal ⟨by linarith, h3⟩ (fun v hv hv' ↦ ?_) h0 h1)
      by_cases h : v ≤ 1 / 4
      · exact hsp n le_rfl hv h
      · exact mem ⟨h0, h1, Or.inr (Or.inr ⟨(not_le.1 h).le, hv'.trans h3, rfl⟩)⟩

end TopologyByExample.OpenProblems.Resolved.ZigzagSpace
