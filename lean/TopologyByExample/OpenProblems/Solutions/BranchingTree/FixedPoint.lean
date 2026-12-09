/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.BranchingTree.Basic
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# The fixed-point property of the completed branching tree

Suppose a continuous self-map sends the start of an edge into that edge or one
of its descendant branches. Applying the intermediate value theorem to the
edge coordinate finds a point whose image has the same positive coordinate.
Either this point is fixed, or its image is farther along some child starting
at this very point. Repetition gives a Cauchy sequence because the edge lengths
decrease geometrically. The limit is fixed by continuity.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Set Function Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.BranchingTree

private theorem active_at_depth (x : Space) (j : Word) (hj : x.val j ≠ 0) (n : ℕ)
    (hn : n ≤ j.length) : ∃ w : Word, w.length = n ∧ x.val w ≠ 0 := by
  induction j with
  | nil => exact ⟨[], Nat.le_antisymm (Nat.zero_le _) hn, hj⟩
  | cons k u ih =>
    by_cases he : (k :: u).length = n
    · exact ⟨_, he, hj⟩
    have hu : x.val u ≠ 0 := (parent_eq x hj).trans_ne (mul_pos (scale_pos _) (attach_pos _)).ne'
    exact ih hu (by simp at hn he; omega)

private theorem root_active {x : Space} (h : x ≠ point [] 0) : x.val [] ≠ 0 := by
  have hact : ∃ j, x.val j ≠ 0 := by
    by_contra! hzero
    apply h; apply Subtype.ext; ext j
    change x.val j = edge [] 0 j
    rw [edge_zero]; exact hzero j
  obtain ⟨j, hj⟩ := hact
  obtain ⟨w, hw, hxw⟩ := active_at_depth x j hj 0 (Nat.zero_le _)
  simpa [List.length_eq_zero_iff.mp hw] using hxw

private noncomputable def posOn (w : Word) (x : Space) : unitInterval :=
  ⟨x.val w / scale w, div_nonneg (bounds x w).1 (scale_pos _).le,
    (div_le_one (scale_pos _)).2 (bounds x w).2⟩

private theorem distance_to_edge {w : Word} (x : Space) (hw : x.val w ≠ 0) :
    dist x (point w (posOn w x)) ≤ scale w := by
  rw [Subtype.dist_eq, dist_eq_norm]
  change ‖x.val - edge w (x.val w / scale w)‖ ≤ _
  apply lp.norm_le_of_forall_le (scale_pos _).le
  intro j
  change |x.val j - edge w (x.val w / scale w) j| ≤ _
  by_cases h : j.length ≤ w.length
  · rw [← low_match x hw h, sub_self, abs_zero]; exact (scale_pos _).le
  · have hj : j ≠ w := fun he ↦ h (he ▸ le_rfl)
    rw [edge_coord_zero _ (by omega) hj, sub_zero, abs_of_nonneg (bounds x j).1]
    exact (bounds x j).2.trans (scale_anti (by omega))

private theorem exists_child {x : Space} {w : Word} (hw : x.val w ≠ 0)
    (h : x ≠ point w (posOn w x)) :
    ∃ k : Label, x.val (k :: w) ≠ 0 ∧ attach k = (posOn w x : ℝ) := by
  have hact : ∃ j : Word, w.length < j.length ∧ x.val j ≠ 0 := by
    by_contra! hn
    apply h; apply Subtype.ext; ext j
    by_cases hl : j.length ≤ w.length
    · exact low_match x hw hl
    · exact (hn j (by omega)).trans (edge_coord_zero _ (by omega) (by rintro rfl; simp at hl)).symm
  obtain ⟨j, hj, hxj⟩ := hact
  obtain ⟨v, hv, hxv⟩ := active_at_depth x j hxj (w.length + 1) hj
  cases v with
  | nil => simp at hv
  | cons k u =>
    have hl : u.length = w.length := by simpa using hv
    have heu : u = w := by
      by_contra hne
      have he := low_match (j := u) x hw hl.le
      rw [edge_coord_zero _ hl.ge hne, parent_eq x hxv] at he
      exact (mul_pos (scale_pos _) (attach_pos _)).ne' he
    subst u
    refine ⟨k, hxv, ?_⟩
    change attach k = x.val w / scale w
    rw [parent_eq x hxv, mul_div_cancel_left₀ _ (scale_pos _).ne']

private theorem next_step (f : Space → Space) (hf : Continuous f) (hne : ∀ x, f x ≠ x)
    {w : Word} (hw : (f (point w 0)).val w ≠ 0) :
    ∃ (t : unitInterval) (k : Label), edge (k :: w) 0 = edge w t ∧
      (f (point (k :: w) 0)).val (k :: w) ≠ 0 ∧ dist (f (point w t)) (point w t) ≤ scale w := by
  let g (t : unitInterval) := posOn w (f (point w t))
  have hg : Continuous g :=
    ((((coordinate_continuous w).comp continuous_subtypeVal).comp
      (hf.comp (continuous_point w))).div_const _).subtype_mk _
  obtain ⟨t, ht⟩ := intermediate_value_univ₂ continuous_id hg (a := (0 : unitInterval))
    (b := (1 : unitInterval)) bot_le le_top
  have hpos : (f (point w t)).val w ≠ 0 := by
    intro hz
    have hzpos : g t = 0 := by
      apply Subtype.ext; change (f (point w t)).val w / scale w = 0; rw [hz, zero_div]
    have hzero : t = 0 := ht.trans hzpos
    exact hw (hzero ▸ hz)
  have heq : posOn w (f (point w t)) = t := ht.symm
  have hnext : f (point w t) ≠ point w (posOn w (f (point w t))) := by rw [heq]; exact hne _
  obtain ⟨k, hk, ha⟩ := exists_child hpos hnext
  have hat : attach k = (t : ℝ) := ha.trans (congrArg Subtype.val heq)
  have hedge : edge (k :: w) 0 = edge w t := by rw [edge_zero, base_cons, hat]
  have hpoint : point (k :: w) 0 = point w t := Subtype.ext hedge
  exact ⟨t, k, hedge, hpoint ▸ hk, by simpa only [heq] using distance_to_edge _ hpos⟩

/-- Every continuous self-map of the complete branching tree fixes a point. -/
theorem fixedPointProperty : FixedPointProperty Space := by
  classical
  refine ⟨fun f hf ↦ ?_⟩
  by_contra! hn
  let Good := {w : Word // (f (point w 0)).val w ≠ 0}
  have hnext (s : Good) := next_step f hf hn s.property
  choose t k hb hk hdist using hnext
  let start : Good := ⟨[], root_active (hn _)⟩
  let step (s : Good) : Good := ⟨k s :: s.val, hk s⟩
  let path (n : ℕ) := step^[n] start
  have hsucc (n) : path (n + 1) = step (path n) := iterate_succ_apply' _ _ _
  have hdepth (n) : (path n).val.length = n := by
    induction n with
    | zero => rfl
    | succ n ih => rw [hsucc]; exact congrArg Nat.succ ih
  let x (n : ℕ) := point (path n).val (t (path n))
  have hbase (n) : point (path (n + 1)).val 0 = x n := by
    rw [hsucc]; exact Subtype.ext (hb (path n))
  have hinc (n) : dist (x n) (x (n+1)) ≤ 1 * (1/2 : ℝ)^n := by
    rw [← hbase n]
    change dist (edge (path (n+1)).val 0) (edge (path (n+1)).val _) ≤ _
    rw [edge_dist, zero_sub, abs_neg, abs_of_nonneg (t _).property.1, one_mul]
    exact (mul_le_of_le_one_right (scale_pos _).le (t _).property.2).trans (by
      rw [scale, hdepth]; exact pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega))
  obtain ⟨y, hy⟩ := cauchySeq_tendsto_of_complete
    (cauchySeq_of_le_geometric (1/2) 1 (by norm_num) hinc)
  have hd : Tendsto (fun n ↦ dist (x n) (f (x n))) atTop (𝓝 0) :=
    squeeze_zero (fun _ ↦ dist_nonneg) (fun n ↦ by
      simpa only [x, scale, hdepth, dist_comm (x n)] using hdist (path n))
      (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num : (1/2 : ℝ) < 1))
  exact hn y (tendsto_nhds_unique (hf.continuousAt.tendsto.comp hy) (hy.congr_dist hd))

end TopologyByExample.OpenProblems.Solutions.BranchingTree
