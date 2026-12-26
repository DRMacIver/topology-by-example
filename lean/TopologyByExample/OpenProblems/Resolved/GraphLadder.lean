/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.Resolved.Opit2Ch18To37
import TopologyByExample.OpenProblems.Resolved.GraphInterior
import Mathlib.Tactic

/-!
# A homeomorphism which is not induced on finite graphs

The double `sin (1/x)` continuum has a homeomorphism `h` which fixes the limit segment and moves
the points of one of the two rays slowly towards the segment, so that every forward orbit in the
open ray accumulates at each point of half of the segment. A map to a finite graph which
semiconjugates `h` to a map of the graph is constant on that half. So `h` is not induced by self
maps of finite graphs on any inverse sequence. This answers a question of J. Toledo in the
negative.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter Function
open TopologyByExample.OpenProblems.Solutions.TbeOp1205

namespace TopologyByExample.OpenProblems.Resolved.GraphLadder

/-- The displacement along the ray. -/
private noncomputable def g (x : ℝ) : ℝ := x / (1 + x ^ 2 * (1 - x))

section G

variable {x y : ℝ}

private theorem den_pos (_h0 : 0 ≤ x) (h1 : x ≤ 1) : 0 < 1 + x ^ 2 * (1 - x) := by
  have := mul_nonneg (sq_nonneg x) (by linarith : 0 ≤ 1 - x)
  linarith

private theorem g_pos (h0 : 0 < x) (h1 : x ≤ 1) : 0 < g x := div_pos h0 (den_pos h0.le h1)

private theorem g_le (h0 : 0 ≤ x) (h1 : x ≤ 1) : g x ≤ x :=
  div_le_self h0 (by have := mul_nonneg (sq_nonneg x) (by linarith : 0 ≤ 1 - x); linarith)

private theorem g_zero : g 0 = 0 := by simp [g]

private theorem g_one : g 1 = 1 := by simp [g]

private theorem g_inj (hx0 : 0 ≤ x) (hx1 : x ≤ 1) (hy0 : 0 ≤ y) (hy1 : y ≤ 1) (h : g x = g y) :
    x = y := by
  unfold g at h
  rw [div_eq_div_iff (den_pos hx0 hx1).ne' (den_pos hy0 hy1).ne'] at h
  have h1 : (x - y) * (1 - x * y + x * y * (x + y)) = 0 := by linear_combination h
  rcases mul_eq_zero.1 h1 with h2 | h2
  · linarith
  · have hxy : 0 ≤ x * y := mul_nonneg hx0 hy0
    have h3 : x * y ≤ 1 := (mul_le_of_le_one_left hy0 hx1).trans hy1
    have h4 : 0 ≤ x * y * (x + y) := mul_nonneg hxy (by linarith)
    have h5 : x * y = 1 := by linarith
    rw [h5] at h2
    have h6 : x + y = 0 := by linarith
    have : x = 0 := by linarith
    rw [this, zero_mul] at h5
    exact absurd h5 zero_ne_one

private theorem continuousOn_g : ContinuousOn g (Icc 0 1) :=
  ContinuousOn.div (by fun_prop) (by fun_prop) fun _ hx ↦ (den_pos hx.1 hx.2).ne'

private theorem inv_g (h0 : 0 < x) : 1 / g x = 1 / x + (x - x ^ 2) := by
  unfold g
  rw [one_div_div]
  field_simp

private theorem abs_u_sub (x y : ℝ) : |u x - u y| ≤ Real.pi * |1 / x - 1 / y| := by
  have h := Real.abs_cos_sub_cos_le (2 * Real.pi / x) (2 * Real.pi / y)
  have h1 : 2 * Real.pi / x - 2 * Real.pi / y = 2 * Real.pi * (1 / x - 1 / y) := by ring
  rw [h1, abs_mul, abs_of_pos Real.two_pi_pos] at h
  have h2 : u x - u y = (Real.cos (2 * Real.pi / x) - Real.cos (2 * Real.pi / y)) / 2 := by
    unfold u; ring
  rw [h2, abs_div, abs_two, div_le_iff₀ two_pos]
  linarith

private theorem abs_u_g (h0 : 0 < x) (h1 : x ≤ 1) : |u (g x) - u x| ≤ Real.pi * x := by
  refine (abs_u_sub _ _).trans (mul_le_mul_of_nonneg_left ?_ Real.pi_pos.le)
  rw [inv_g h0, add_sub_cancel_left, abs_of_nonneg (by nlinarith)]
  nlinarith

end G

/-- The change of height. -/
private noncomputable def δ (x : ℝ) : ℝ := u (g x) - u x

private theorem continuousOn_δ : ContinuousOn δ (Icc 0 1) := by
  intro x hx
  rcases hx.1.eq_or_lt with rfl | h0
  · have h1 : δ 0 = 0 := by simp [δ, g_zero]
    rw [ContinuousWithinAt, h1]
    refine squeeze_zero_norm' (a := fun x ↦ Real.pi * x) ?_ ?_
    · filter_upwards [self_mem_nhdsWithin] with y hy
      rcases hy.1.eq_or_lt with rfl | hy0
      · simp [h1]
      · exact abs_u_g hy0 hy.2
    · have : Tendsto (fun x : ℝ ↦ Real.pi * x) (𝓝 0) (𝓝 (Real.pi * 0)) :=
        (continuous_const.mul continuous_id).tendsto 0
      rw [mul_zero] at this
      exact this.mono_left nhdsWithin_le_nhds
  · refine ContinuousWithinAt.sub ?_ (continuousAt_u h0.ne').continuousWithinAt
    exact (continuousAt_u (g_pos h0 hx.2).ne').comp_continuousWithinAt (continuousOn_g x hx)

private abbrev X : Type := doubleSine

/-- The nonnegative part of the abscissa. -/
private noncomputable def pr (p : X) : ℝ := max p.val.1 0

private theorem pr_mem (p : X) : pr p ∈ Icc (0 : ℝ) 1 :=
  ⟨le_max_right _ _, max_le p.property.1.2 zero_le_one⟩

private theorem pr_of_nonpos {p : X} (h : p.val.1 ≤ 0) : pr p = 0 := max_eq_right h

private theorem pr_of_pos {p : X} (h : 0 < p.val.1) : pr p = p.val.1 := max_eq_left h.le

private noncomputable def move (p : X) : ℝ × ℝ := (p.val.1 - pr p + g (pr p), p.val.2 + δ (pr p))

private theorem move_of_nonpos {p : X} (h : p.val.1 ≤ 0) : move p = p.val := by
  simp [move, pr_of_nonpos h, g_zero, δ]

private theorem move_of_pos {p : X} (h : 0 < p.val.1) :
    move p = (g p.val.1, u (g p.val.1)) := by
  simp [move, pr_of_pos h, δ, p.property.2.2.1 h]

private theorem ray_mem {x : ℝ} (h0 : 0 < x) (h1 : x ≤ 1) : (x, u x) ∈ doubleSine :=
  ⟨⟨by linarith, h1⟩, ⟨by linarith [u_nonneg x], u_le_one x⟩, fun _ ↦ rfl,
    fun h ↦ absurd h h0.not_gt⟩

private theorem move_mem (p : X) : move p ∈ doubleSine := by
  rcases le_or_gt p.val.1 0 with h | h
  · rw [move_of_nonpos h]; exact p.property
  · rw [move_of_pos h]
    exact ray_mem (g_pos h p.property.1.2) ((g_le h.le p.property.1.2).trans p.property.1.2)

private noncomputable def H (p : X) : X := ⟨move p, move_mem p⟩

private theorem continuous_H : Continuous H := by
  have hpr : Continuous pr := by unfold pr; fun_prop
  have h1 : Continuous fun p ↦ g (pr p) := continuousOn_g.comp_continuous hpr pr_mem
  have h2 : Continuous fun p ↦ δ (pr p) := continuousOn_δ.comp_continuous hpr pr_mem
  exact Continuous.subtype_mk (by unfold move; fun_prop) _

private theorem H_injective : Injective H := by
  intro p q hpq
  have h : move p = move q := congrArg Subtype.val hpq
  rcases le_or_gt p.val.1 0 with hp | hp <;> rcases le_or_gt q.val.1 0 with hq | hq
  · rw [move_of_nonpos hp, move_of_nonpos hq] at h; exact Subtype.ext h
  · rw [move_of_nonpos hp, move_of_pos hq] at h
    exact absurd (congrArg Prod.fst h) (hp.trans_lt (g_pos hq q.property.1.2)).ne
  · rw [move_of_pos hp, move_of_nonpos hq] at h
    exact absurd (congrArg Prod.fst h) (hq.trans_lt (g_pos hp p.property.1.2)).ne'
  · rw [move_of_pos hp, move_of_pos hq] at h
    have h1 := g_inj hp.le p.property.1.2 hq.le q.property.1.2 (congrArg Prod.fst h)
    refine Subtype.ext (Prod.ext h1 ?_)
    rw [p.property.2.2.1 hp, q.property.2.2.1 hq, h1]

private theorem H_surjective : Surjective H := by
  intro q
  rcases le_or_gt q.val.1 0 with hq | hq
  · exact ⟨q, Subtype.ext (move_of_nonpos hq)⟩
  · obtain ⟨x, hx, hxq⟩ := intermediate_value_Icc zero_le_one continuousOn_g
      (⟨by rw [g_zero]; exact hq.le, by rw [g_one]; exact q.property.1.2⟩ :
        q.val.1 ∈ Icc (g 0) (g 1))
    have hx0 : 0 < x := lt_of_le_of_ne hx.1 fun h ↦ by
      rw [← h, g_zero] at hxq; exact hq.ne hxq
    refine ⟨⟨(x, u x), ray_mem hx0 hx.2⟩, Subtype.ext ?_⟩
    change move _ = _
    rw [move_of_pos hx0]
    exact Prod.ext hxq (by rw [q.property.2.2.1 hq, ← hxq])

private theorem compactSpace_X : CompactSpace X := isCompact_iff_compactSpace.1 isCompact_doubleSine

/-- The homeomorphism. -/
private noncomputable def h : X ≃ₜ X :=
  have := compactSpace_X
  Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective H ⟨H_injective, H_surjective⟩)
    continuous_H

private theorem h_apply (p : X) : h p = H p := rfl

/-- The points of the upper half of the limit segment. -/
private def lim (c : ℝ) (h0 : 0 ≤ c) (h1 : c ≤ 1) : X :=
  ⟨(0, c), ⟨by norm_num, by norm_num⟩, ⟨by simp only; linarith, h1⟩, fun h ↦ absurd h (lt_irrefl _),
    fun h ↦ absurd h (lt_irrefl _)⟩

/-- The orbit of a point under `g`. -/
private noncomputable def orb (x : ℝ) (n : ℕ) : ℝ := g^[n] x

section Orbit

variable {x : ℝ}

private theorem orb_succ (n : ℕ) : orb x (n + 1) = g (orb x n) := iterate_succ_apply' _ _ _

private theorem orb_mem (h0 : 0 < x) (h1 : x < 1) (n : ℕ) : 0 < orb x n ∧ orb x n < 1 := by
  induction n with
  | zero => exact ⟨h0, h1⟩
  | succ n ih =>
    rw [orb_succ]
    exact ⟨g_pos ih.1 ih.2.le, (g_le ih.1.le ih.2.le).trans_lt ih.2⟩

private theorem orb_antitone (h0 : 0 < x) (h1 : x < 1) : Antitone (orb x) :=
  antitone_nat_of_succ_le fun n ↦ by
    rw [orb_succ]; exact g_le (orb_mem h0 h1 n).1.le (orb_mem h0 h1 n).2.le

private theorem orb_tendsto (h0 : 0 < x) (h1 : x < 1) : Tendsto (orb x) atTop (𝓝 0) := by
  have hbdd : BddBelow (range (orb x)) := ⟨0, by
    rintro _ ⟨n, rfl⟩; exact (orb_mem h0 h1 n).1.le⟩
  have ht := tendsto_atTop_ciInf (orb_antitone h0 h1) hbdd
  set L := ⨅ n, orb x n
  have hL0 : 0 ≤ L := le_ciInf fun n ↦ (orb_mem h0 h1 n).1.le
  have hL1 : L < 1 := (ciInf_le hbdd 0).trans_lt h1
  have hg : g L = L := by
    refine tendsto_nhds_unique ?_ ((tendsto_add_atTop_iff_nat 1).2 ht)
    simp only [orb_succ]
    refine (continuousOn_g L ⟨hL0, hL1.le⟩).tendsto.comp (tendsto_nhdsWithin_iff.2 ⟨ht, ?_⟩)
    exact Eventually.of_forall fun n ↦ ⟨(orb_mem h0 h1 n).1.le, (orb_mem h0 h1 n).2.le⟩
  rcases hL0.eq_or_lt with h | h
  · rwa [← h] at ht
  · exfalso
    unfold g at hg
    rw [div_eq_iff (den_pos hL0 hL1.le).ne'] at hg
    have h2 : 0 < L * (L ^ 2 * (1 - L)) := by
      have : 0 < 1 - L := by linarith
      positivity
    linarith

/-- The heights along an orbit come close to each `c ∈ [0, 1]`. -/
private theorem orb_near (h0 : 0 < x) (h1 : x < 1) {c : ℝ} (hc0 : 0 ≤ c) (hc1 : c ≤ 1) {ε : ℝ}
    (hε : 0 < ε) : ∃ n, orb x n < ε ∧ |u (orb x n) - c| < ε := by
  have hpi := Real.pi_pos
  obtain ⟨N, hN⟩ := ((orb_tendsto h0 h1).eventually
    (gt_mem_nhds (show 0 < ε / (Real.pi + 1) by positivity))).exists
  obtain ⟨t, ht, htc⟩ := exists_seq hc0 hc1
  obtain ⟨m, hm⟩ := (ht.eventually (gt_mem_nhds (orb_mem h0 h1 N).1)).exists
  have ht0 := (htc m).1.1
  have hex : ∃ n, orb x n ≤ t m :=
    ((orb_tendsto h0 h1).eventually (gt_mem_nhds ht0)).exists.imp fun _ h ↦ le_of_lt h
  classical
  have hspec := Nat.find_spec hex
  have hNn : N < Nat.find hex := by
    by_contra hle
    exact (hspec.trans_lt hm).not_ge (orb_antitone h0 h1 (not_lt.1 hle))
  obtain ⟨n, hn⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_zero_of_lt hNn)
  have hmin : t m < orb x n := not_le.1 (Nat.find_min hex (by rw [hn]; exact n.lt_succ_self))
  rw [hn] at hspec hNn
  have hxN : orb x n ≤ orb x N := orb_antitone h0 h1 (Nat.lt_succ_iff.1 hNn)
  obtain ⟨hp0, hp1⟩ := orb_mem h0 h1 n
  obtain ⟨hq0, hq1⟩ := orb_mem h0 h1 (n + 1)
  have hsmall : orb x n * (Real.pi + 1) < ε :=
    (lt_div_iff₀ (by positivity)).1 (hxN.trans_lt hN)
  refine ⟨n + 1, hspec.trans_lt (hmin.trans ?_), ?_⟩
  · nlinarith
  · rw [← (htc m).2]
    refine (abs_u_sub _ _).trans_lt ?_
    have h2 : 1 / t m ≤ 1 / orb x (n + 1) := one_div_le_one_div_of_le hq0 hspec
    have h3 : 1 / orb x n ≤ 1 / t m := one_div_le_one_div_of_le ht0 hmin.le
    have h4 : 1 / orb x (n + 1) = 1 / orb x n + (orb x n - orb x n ^ 2) := by
      rw [orb_succ, inv_g hp0]
    rw [abs_of_nonneg (by linarith)]
    have h5 : 1 / orb x (n + 1) - 1 / t m ≤ orb x n := by nlinarith
    have := mul_le_mul_of_nonneg_left h5 hpi.le
    nlinarith

end Orbit

private noncomputable def ray (x : ℝ) (h0 : 0 < x) (h1 : x < 1) : X := ⟨(x, u x), ray_mem h0 h1.le⟩

private theorem iterate_ray {x : ℝ} (h0 : 0 < x) (h1 : x < 1) (n : ℕ) :
    h^[n] (ray x h0 h1) = ray (orb x n) (orb_mem h0 h1 n).1 (orb_mem h0 h1 n).2 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [iterate_succ_apply', ih]
    refine Subtype.ext ?_
    change move _ = _
    rw [move_of_pos (orb_mem h0 h1 n).1]
    simp only [ray, orb_succ]

/-- A map to a finite graph which semiconjugates `h` to a map of the graph is constant on the upper
half of the limit segment. -/
private theorem constant {G : Type} [TopologicalSpace G]
    (hG : PearlTopologyProceedings2.IsFiniteGraph G) {π : X → G} (hπ : Continuous π) {φ : G → G}
    (hφ : ∀ p, φ (π p) = π (h p)) {c d : ℝ} (hc0 : 0 ≤ c) (hc1 : c ≤ 1) (hd0 : 0 ≤ d)
    (hd1 : d ≤ 1) : π (lim c hc0 hc1) = π (lim d hd0 hd1) := by
  by_contra hne
  obtain ⟨⟨⟨-, _, -, _⟩, -⟩, k, e, he, hcov, hd⟩ := hG
  let P (t : unitInterval) : X := lim t.val t.property.1 t.property.2
  have hP : Continuous P := by unfold P lim; fun_prop
  have hiter (n : ℕ) (p : X) : π (h^[n] p) = φ^[n] (π p) := by
    induction n with
    | zero => rfl
    | succ n ih => rw [iterate_succ_apply', iterate_succ_apply', ← ih, hφ]
  have hfix (p : unitInterval) (n : ℕ) : h^[n] (P p) = P p :=
    iterate_fixed (Subtype.ext (move_of_nonpos le_rfl)) n
  -- the images of the open ray and of the segment are disjoint
  have hdisj {x : ℝ} (h0 : 0 < x) (h1 : x < 1) (t : unitInterval) :
      π (ray x h0 h1) ≠ π (P t) := by
    intro heq
    have hall (s : ℝ) (hs0 : 0 ≤ s) (hs1 : s ≤ 1) : π (lim s hs0 hs1) = π (P t) := by
      have hcl : IsClosed {p : X | π p = π (P t)} := isClosed_eq hπ continuous_const
      refine hcl.closure_subset (Metric.mem_closure_iff.2 fun ε hε ↦ ?_)
      obtain ⟨n, hn, hn'⟩ := orb_near h0 h1 hs0 hs1 hε
      refine ⟨h^[n] (ray x h0 h1), ?_, ?_⟩
      · rw [mem_ofPred_eq, hiter, heq, ← hiter, hfix]
      · rw [iterate_ray, dist_comm, Subtype.dist_eq, Prod.dist_eq, max_lt_iff]
        refine ⟨?_, hn'⟩
        change dist (orb x n) 0 < ε
        rwa [Real.dist_eq, sub_zero, abs_of_pos (orb_mem h0 h1 n).1]
    exact hne ((hall c hc0 hc1).trans (hall d hd0 hd1).symm)
  obtain ⟨y, hy⟩ := GraphInterior.nonempty_interior he hcov hd
    (isPreconnected_range (hπ.comp hP))
    ⟨_, ⟨⟨c, hc0, hc1⟩, rfl⟩, _, ⟨⟨d, hd0, hd1⟩, rfl⟩, hne⟩
  obtain ⟨t, rfl⟩ := interior_subset hy
  obtain ⟨s, hs, hsc⟩ := exists_seq t.property.1 t.property.2
  obtain ⟨n, hn1, x, hx⟩ : ∃ n, s n < 1 ∧ ∃ x : X, x.val = (s n, u (s n)) ∧
      π x ∈ range (π ∘ P) := by
    let q (n : ℕ) : X := ⟨(s n, u (s n)), ray_mem (hsc n).1.1 (hsc n).1.2⟩
    have hq : Tendsto q atTop (𝓝 (P t)) := by
      rw [tendsto_subtype_rng]
      refine hs.prodMk_nhds ?_
      simp only [(hsc _).2]
      exact tendsto_const_nhds
    obtain ⟨n, hn, hn'⟩ := ((hs.eventually (gt_mem_nhds zero_lt_one)).and
      (((hπ.tendsto _).comp hq).eventually (mem_interior_iff_mem_nhds.1 hy))).exists
    exact ⟨n, hn, q n, rfl, hn'⟩
  obtain ⟨t', ht'⟩ := hx.2
  refine hdisj (hsc n).1.1 hn1 t' ?_
  rw [show ray (s n) (hsc n).1.1 hn1 = x from Subtype.ext hx.1.symm]
  exact ht'.symm

/-- Not every homeomorphism of a chainable continuum is induced by self maps of the terms of an
inverse sequence of finite graphs. -/
public theorem op4225 :
    ¬ PearlTopologyProceedings2.Lewis10ChainableHomeoInducedOnFiniteGraphInverseSystem := by
  intro H
  obtain ⟨G, _, g, φ, hG, -, e, he⟩ := H X h isChainableContinuum
  have h1 : e (lim 0 le_rfl zero_le_one) = e (lim 1 zero_le_one le_rfl) := by
    refine Subtype.ext (funext fun n ↦ ?_)
    refine constant (hG n).1 (π := fun p ↦ (e p).val n) ?_ (φ := φ n) (fun p ↦ ?_) _ _ _ _
    · exact (continuous_apply n).comp (continuous_subtypeVal.comp e.continuous)
    · rw [← he, e.symm_apply_apply]
  have h2 := congrArg (fun p : X ↦ p.val.2) (e.injective h1)
  exact zero_ne_one h2

end TopologyByExample.OpenProblems.Resolved.GraphLadder
