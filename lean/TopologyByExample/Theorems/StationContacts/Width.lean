/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.RuleOperations
import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Finite grids with a piecewise affine cutoff

Use the first coordinates of a finite net as grid levels. The distance to the
nearest level can be tapered to zero off an open patch without losing the
Lipschitz bound or the finite collection of affine formulas.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.StationContacts

open Sweep

/-- A station, a normal coordinate and a height. -/
abbrev V := ℝ × ℝ × ℝ

variable {K U T : Set V} {A : Set ℝ}

private theorem rule_level (ha : A.Finite) (hn : A.Nonempty) :
    Rules univ (fun p : V ↦ infDist p.1 A) := by
  have := ha.to_subtype
  refine Rules.choose_finite (fun a : A ↦ fun p ↦ |p.1 - a.val|)
    (fun a ↦ ((Rules.identity _).fst.sub (Rules.const _ a.val)).abs) ?_
  intro p _
  obtain ⟨a, h, e⟩ := ha.isCompact.exists_infDist_eq_dist hn p.1
  exact ⟨⟨a, h⟩, e.trans (Real.dist_eq ..)⟩

private theorem rule_net (ht : T.Finite) (hn : T.Nonempty) :
    Rules univ (fun p : V ↦ infDist p T) := by
  have := ht.to_subtype
  refine Rules.choose_finite (fun q : T ↦ fun p ↦ dist p q.val) (fun q ↦ ?_) ?_
  · have h := (Rules.identity (univ : Set V)).sub (Rules.const _ q.val)
    simpa only [Prod.dist_eq, Real.dist_eq, Prod.fst_sub, Prod.snd_sub] using
      h.fst.abs.maximum (h.snd.fst.abs.maximum h.snd.snd.abs)
  intro p _
  obtain ⟨q, h, e⟩ := ht.isCompact.exists_infDist_eq_dist hn p
  exact ⟨⟨q, h⟩, e⟩

private def width (A : Set ℝ) (T : Set V) (d : ℝ) (p : V) : ℝ :=
  min (infDist p.1 A) (max 0 (d - infDist p T))

private theorem lip (A : Set ℝ) (T : Set V) (d : ℝ) : LipschitzWith 1 (width A T d) := by
  have h : LipschitzWith 1 (fun p ↦ d - infDist p T) := by
    apply lipschitzWith_iff_dist_le_mul.mpr
    intro p q
    rw [Real.dist_eq, sub_sub_sub_cancel_left, ← Real.dist_eq, dist_comm]
    exact (lipschitz_infDist_pt T).dist_le_mul p q
  unfold width
  simpa only [one_mul, max_self, comp_def] using
    ((lipschitz_infDist_pt A).comp (LipschitzWith.prod_fst (β := ℝ × ℝ))).min
      (h.const_max 0)

/-- A supported Lipschitz function given by finitely many affine rules,
equal on the specified compact set to the distance from the first
coordinate to a finite set of levels. -/
theorem grid_width (hk : IsCompact K) (ho : IsOpen U) (hs : K ⊆ U)
    {ε : ℝ} (he : 0 < ε) :
    ∃ (A : Set ℝ) (r : V → ℝ) (S : Set V), A.Finite ∧ A.Nonempty ∧
      LipschitzWith 1 r ∧ Rules univ r ∧ IsCompact S ∧ S ⊆ U ∧
      (∀ x ∉ S, r x = 0) ∧ (∀ x, r x ∈ Ico 0 ε) ∧
      ∀ x ∈ K, r x = infDist x.1 A := by
  rcases K.eq_empty_or_nonempty with rfl | h
  · refine ⟨{0}, fun _ ↦ 0, ∅, finite_singleton _, singleton_nonempty _,
      (LipschitzWith.const _).weaken zero_le_one, Rules.const _ _, isCompact_empty,
      empty_subset _, fun _ _ ↦ rfl, fun _ ↦ ⟨le_rfl, he⟩, fun _ hx ↦ hx.elim⟩
  obtain ⟨a, ha, hU⟩ := hk.exists_cthickening_subset_open ho hs
  let d := min a (ε / 2)
  have hd : 0 < d := lt_min ha (half_pos he)
  have de : d < ε := (min_le_right _ _).trans_lt (half_lt_self he)
  obtain ⟨T, hT, ht, htk⟩ := hk.finite_cover_balls (half_pos hd)
  have hn : T.Nonempty := by
    obtain ⟨p, hp⟩ := h
    obtain ⟨x, hx, -⟩ := mem_iUnion₂.mp (htk hp)
    exact ⟨x, hx⟩
  let A := Prod.fst '' T
  have hA : A.Nonempty := hn.image _
  let S := ⋃ x ∈ T, closedBall x d
  refine ⟨A, width A T d, S, ht.image _, hA, lip _ _ _,
    (rule_level (ht.image _) hA).minimum ((Rules.const _ _).maximum
      ((Rules.const _ _).sub (rule_net ht hn))),
    ht.isCompact_biUnion (fun x _ ↦ isCompact_closedBall _ _), ?_, ?_, ?_, ?_⟩
  · refine iUnion₂_subset fun x hx ↦ ?_
    exact (closedBall_subset_closedBall (min_le_left _ _)).trans
      ((closedBall_subset_cthickening (hT hx) a).trans hU)
  · intro p hp
    obtain ⟨q, hq, eq⟩ := ht.isCompact.exists_infDist_eq_dist hn p
    have hl : d < dist p q := lt_of_not_ge fun hl ↦
      hp (mem_iUnion₂.mpr ⟨q, hq, mem_closedBall.mpr hl⟩)
    rw [width, eq, max_eq_left (sub_nonpos.mpr hl.le), min_eq_right infDist_nonneg]
  · intro p
    exact ⟨le_min infDist_nonneg (le_max_left _ _), (min_le_right _ _).trans_lt
      (max_lt he ((sub_le_self _ infDist_nonneg).trans_lt de))⟩
  intro p hp
  obtain ⟨q, hq, hpq⟩ := mem_iUnion₂.mp (htk hp)
  have h₁ := (infDist_le_dist_of_mem (x := p) hq).trans_lt (mem_ball.mp hpq)
  have h₂ := (infDist_le_dist_of_mem (x := p.1)
    (show q.1 ∈ A from mem_image_of_mem _ hq)).trans_lt
      ((show dist p.1 q.1 ≤ dist p q by rw [Prod.dist_eq]; exact le_max_left _ _).trans_lt
        (mem_ball.mp hpq))
  exact min_eq_left ((show infDist p.1 A ≤ d - infDist p T by linarith).trans (le_max_right _ _))

assert_standard_axioms grid_width

end TopologyByExample.FixedPointIndex.StationContacts
