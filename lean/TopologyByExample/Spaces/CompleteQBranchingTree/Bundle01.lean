/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Topology.MetricSpace.Polish
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# `TopologyByExample.Spaces.CompleteQBranchingTree.Bundle01`

Consolidated from 3 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.CompleteQBranchingTree.Basic
section _Consolidated_001

/-!
# A complete tree with countably many branches at a dense set of points

An edge is indexed by the reversed list of the choices leading to it. A child
edge starts at the rational position in its label, and the natural number
distinguishes children with the same starting point. Edges at depth (n) have
length (2^{-n}). Each edge has its own coordinate in the space of bounded
real sequences with the supremum norm. We take the closure of all these segments.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace Metric

namespace TopologyByExample.OpenProblems.Solutions.BranchingTree

/-- The attachment position and sibling index of an outgoing edge. -/
abbrev Label := ({r : ℚ // 0 < r ∧ r < 1} × ℕ)

/-- A finite address, with its most recent branch choice first. -/
abbrev Word := List Label

/-- The ambient space of bounded edge coordinates. -/
abbrev E := lp (fun _ : Word ↦ ℝ) ⊤

/-- Attachment coordinate along the parent in units of the parent's length. -/
def attach (k : Label) : ℝ := k.1.val

theorem attach_pos (k : Label) : 0 < attach k := by unfold attach; exact_mod_cast k.1.property.1

theorem attach_lt_one (k : Label) : attach k < 1 := by unfold attach; exact_mod_cast k.1.property.2

/-- Maximum length of an edge at this address. -/
def scale (w : Word) : ℝ := (1 / 2 : ℝ) ^ w.length

theorem scale_pos (w : Word) : 0 < scale w := by unfold scale; positivity

theorem scale_le_one (w : Word) : scale w ≤ 1 :=
  pow_le_one₀ (by norm_num) (by norm_num)

theorem scale_anti {u v : Word} (h : u.length ≤ v.length) : scale v ≤ scale u :=
  pow_le_pow_of_le_one (by norm_num) (by norm_num) h

/-- Edge coordinate axis in the ambient supremum norm. -/
def axis (w : Word) (s : ℝ) : E := lp.single ⊤ w s

@[simp] theorem axis_self (w : Word) (s : ℝ) : axis w s w = s := lp.single_apply_self ..

theorem axis_other (w : Word) (s : ℝ) {j : Word} (h : j ≠ w) : axis w s j = 0 :=
  lp.single_apply_ne (E := fun _ : Word ↦ ℝ) ⊤ w s h

/-- Initial point of an edge. -/
def base : Word → E
  | [] => 0
  | k :: w => base w + axis w (scale w * attach k)

/-- The normalized affine parametrization of an edge. -/
def edge (w : Word) (s : ℝ) : E := base w + axis w (scale w * s)

@[simp] theorem edge_zero (w : Word) : edge w 0 = base w := by simp [edge, axis]

@[simp] theorem base_cons (k : Label) (w : Word) : base (k :: w) = edge w (attach k) := rfl

theorem base_coord_zero {j w : Word} (h : w.length ≤ j.length) : base w j = 0 := by
  induction w with
  | nil => rfl
  | cons k w ih =>
    change base w j + axis w (scale w * attach k) j = 0
    have hj : j ≠ w := fun he ↦ by subst j; simp at h
    rw [ih (by simpa using (Nat.le_of_succ_le h)), axis_other _ _ hj, add_zero]

@[simp] theorem edge_self (w : Word) (s : ℝ) : edge w s w = scale w * s := by
  change base w w + axis w _ w = _
  rw [base_coord_zero le_rfl, axis_self, zero_add]

theorem edge_other (w : Word) (s : ℝ) {j : Word} (hj : j ≠ w) : edge w s j = base w j := by
  change base w j + axis w _ j = _; rw [axis_other _ _ hj, add_zero]

theorem edge_coord_zero {j w : Word} (s : ℝ) (h : w.length ≤ j.length) (hj : j ≠ w) :
    edge w s j = 0 := (edge_other _ _ hj).trans (base_coord_zero h)

theorem coordinate_continuous (j : Word) : Continuous (fun x : E ↦ x j) :=
  (lp.evalCLM ℝ (fun _ : Word ↦ ℝ) ⊤ j).continuous

theorem continuous_edge (w : Word) : Continuous (edge w) :=
  continuous_const.add ((lp.isometry_single (E := fun _ : Word ↦ ℝ) (p := ⊤) w).continuous.comp
    (continuous_const.mul continuous_id))

theorem edge_dist (w : Word) (s t : ℝ) : dist (edge w s) (edge w t) = scale w * |s - t| := by
  rw [edge, edge, dist_add_left, show dist (axis w (scale w * s)) (axis w (scale w * t)) =
    dist (scale w * s) (scale w * t) from (lp.isometry_single (p := ⊤) w).dist_eq _ _]
  rw [Real.dist_eq, ← mul_sub, abs_mul, abs_of_pos (scale_pos _)]

theorem edge_coord_bounds (w j : Word) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) :
    edge w t j ∈ Icc (0 : ℝ) (scale j) := by
  by_cases hj : j = w
  · subst j; rw [edge_self]; exact ⟨mul_nonneg (scale_pos _).le ht.1,
      mul_le_of_le_one_right (scale_pos _).le ht.2⟩
  · induction w generalizing t with
    | nil => rw [edge_other _ _ hj]; exact ⟨le_rfl, (scale_pos _).le⟩
    | cons k w ih =>
      rw [edge_other _ _ hj, base_cons]
      by_cases he : j = w
      · subst j; rw [edge_self]; exact ⟨mul_nonneg (scale_pos _).le (attach_pos _).le,
          mul_le_of_le_one_right (scale_pos _).le (attach_lt_one _).le⟩
      · exact ih ⟨(attach_pos _).le, (attach_lt_one _).le⟩ he

/-- Whenever an edge coordinate is nonzero, it determines every coordinate up
to that depth. -/
theorem edge_low_match (v w j : Word) (t : ℝ) (hw : edge v t w ≠ 0)
    (hj : j.length ≤ w.length) :
    edge v t j = edge w (edge v t w / scale w) j := by
  induction v generalizing t with
  | nil =>
    by_cases he : w = []
    · subst w; rw [edge_self, mul_div_cancel_left₀ _ (scale_pos _).ne']
    · exact (hw (edge_coord_zero _ (Nat.zero_le _) he)).elim
  | cons k u ih =>
    by_cases he : w = k :: u
    · subst w; rw [edge_self, mul_div_cancel_left₀ _ (scale_pos _).ne']
    have hlen : w.length < (k :: u).length :=
      lt_of_not_ge fun h ↦ hw (edge_coord_zero _ h he)
    have hjne : j ≠ k :: u := fun hh ↦ by subst j; omega
    rw [edge_other _ _ he, base_cons] at hw
    rw [edge_other _ _ hjne, edge_other _ _ he, base_cons]
    exact ih (attach k) hw

/-- Points on the finite edges. -/
def skeleton : Set E := ⋃ w : Word, range (fun t : unitInterval ↦ edge w t)

/-- The completed tree. -/
abbrev Space := ↥(closure skeleton)

instance : CompleteSpace Space := isClosed_closure.isComplete.completeSpace_coe

theorem skeleton_separable : IsSeparable skeleton :=
  IsSeparable.iUnion fun w ↦ isSeparable_range ((continuous_edge w).comp continuous_subtypeVal)

instance : SeparableSpace Space := skeleton_separable.closure.separableSpace

/-- A point on a finite edge, as a point of the completed tree. -/
def point (w : Word) (t : unitInterval) : Space :=
  ⟨edge w t, subset_closure (mem_iUnion.2 ⟨w, mem_range_self t⟩)⟩

theorem continuous_point (w : Word) : Continuous (point w) :=
  ((continuous_edge w).comp continuous_subtypeVal).subtype_mk _

theorem bounds (x : Space) (j : Word) : x.val j ∈ Icc (0 : ℝ) (scale j) := by
  refine closure_minimal ?_ (isClosed_Icc.preimage (coordinate_continuous j)) x.property
  rintro z hz
  obtain ⟨w, t, rfl⟩ := mem_iUnion.1 hz
  exact edge_coord_bounds w j t.property

theorem low_match (x : Space) {w j : Word} (hw : x.val w ≠ 0) (hj : j.length ≤ w.length) :
    x.val j = edge w (x.val w / scale w) j := by
  let K : Set E := {y | y w = 0} ∪ {y | y j = edge w (y w / scale w) j}
  have hC : IsClosed K := (isClosed_eq (coordinate_continuous w) continuous_const).union
    (isClosed_eq (coordinate_continuous j) ((coordinate_continuous j).comp
      ((continuous_edge w).comp ((coordinate_continuous w).div_const _))))
  apply (show x.val ∈ K from closure_minimal ?_ hC x.property).resolve_left hw
  rintro z hz
  obtain ⟨v, t, rfl⟩ := mem_iUnion.1 hz
  exact (eq_or_ne (edge v t w) 0).imp_right fun h ↦ edge_low_match v w j _ h hj

/-- A positive child coordinate pins the parent at its attachment point. -/
theorem parent_eq (x : Space) {k : Label} {w : Word} (h : x.val (k :: w) ≠ 0) :
    x.val w = scale w * attach k := by
  have he := low_match (j := w) x h (by simp)
  rwa [edge_other _ _ (by simp), base_cons, edge_self] at he

end TopologyByExample.OpenProblems.Solutions.BranchingTree

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.CompleteQBranchingTree.FixedPoint
section _Consolidated_002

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

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.CompleteQBranchingTree.Noncompact
section _Consolidated_003

/-!
# Every compact subset of the branching tree has empty interior

In each open ball one can find a point on a finite edge. Infinitely many
children start at the same rational position arbitrarily near that point.
Traveling a fixed positive distance along each of those children yields an
infinite uniformly separated sequence in the ball.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Set Topology Filter Function Metric

namespace TopologyByExample.OpenProblems.Solutions.BranchingTree

private theorem rational_near (t : unitInterval) {r : ℝ} (hr : 0 < r) :
    ∃ q : {z : ℚ // 0 < z ∧ z < 1}, |(q.val : ℝ) - t| < r := by
  have h : max 0 ((t : ℝ) - r) < min 1 ((t : ℝ) + r) := by
    rw [max_lt_iff, lt_min_iff, lt_min_iff]
    constructor <;> constructor <;> linarith [t.property.1, t.property.2]
  obtain ⟨q, hl, hu⟩ := exists_rat_btwn h
  obtain ⟨hq0, hqt₁⟩ := max_lt_iff.mp hl
  obtain ⟨hq1, hqt₂⟩ := lt_min_iff.mp hu
  exact ⟨⟨q, by exact_mod_cast hq0, by exact_mod_cast hq1⟩, abs_lt.2 ⟨by linarith, by linarith⟩⟩

private theorem child_dist (w : Word) (q : {z : ℚ // 0 < z ∧ z < 1}) {m n : ℕ} (hmn : m ≠ n)
    (s : unitInterval) :
    scale ((q, m) :: w) * (s : ℝ) ≤ dist (point ((q, m) :: w) s) (point ((q, n) :: w) s) := by
  let a : Word := (q, m) :: w
  let b : Word := (q, n) :: w
  have hab : a ≠ b := by simpa [a, b] using hmn
  have h := lp.norm_apply_le_norm (E := fun _ : Word ↦ ℝ) ENNReal.top_ne_zero
    (edge a s - edge b s) a
  change |edge a s a - edge b s a| ≤ _ at h
  rw [edge_self, edge_coord_zero _ (show b.length ≤ a.length from le_rfl) hab,
    sub_zero, abs_of_nonneg (mul_nonneg (scale_pos _).le s.property.1)] at h
  change scale a * (s : ℝ) ≤ dist (edge a s) (edge b s)
  rwa [dist_eq_norm]

private theorem no_compact_ball (K : Set Space) (hK : IsCompact K) (w : Word) (t : unitInterval)
    {r : ℝ} (hr : 0 < r) (hball : ball (point w t) r ⊆ K) : False := by
  obtain ⟨q, hq⟩ := rational_near t (half_pos hr)
  let u : unitInterval := ⟨(q.val : ℝ), by exact_mod_cast q.property.1.le,
    by exact_mod_cast q.property.2.le⟩
  let s : unitInterval := ⟨min 1 (r / 4), le_min zero_le_one (by positivity), min_le_left ..⟩
  have hs : 0 < (s : ℝ) := lt_min (by norm_num) (by positivity)
  let z (n : ℕ) := point ((q, n) :: w) s
  have hstart (n : ℕ) : point ((q, n) :: w) 0 = point w u := by
    apply Subtype.ext; change edge _ 0 = _; rw [edge_zero, base_cons]; rfl
  have hmem (n : ℕ) : z n ∈ K := by
    apply hball
    apply (dist_triangle (z n) (point w u) (point w t)).trans_lt
    have h₁ : dist (z n) (point w u) ≤ r / 4 := by
      rw [← hstart n]; change dist (edge _ (s : ℝ)) (edge _ 0) ≤ _
      rw [edge_dist, sub_zero, abs_of_pos hs]
      exact (mul_le_of_le_one_left s.property.1 (scale_le_one _)).trans (min_le_right ..)
    have h₂ : dist (point w u) (point w t) < r / 2 := by
      change dist (edge w u) (edge w t) < _; rw [edge_dist]
      exact (mul_le_of_le_one_left (abs_nonneg _) (scale_le_one _)).trans_lt hq
    linarith
  let δ := scale ((q, 0) :: w) * (s : ℝ)
  have hδ : 0 < δ := mul_pos (scale_pos _) hs
  obtain ⟨a, _, φ, hφ, hlim⟩ := hK.tendsto_subseq hmem
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 hlim (δ / 2) (half_pos hδ)
  have hdist := dist_triangle_right (z (φ N)) (z (φ (N+1))) a
  have hsep : δ ≤ dist (z (φ N)) (z (φ (N+1))) := child_dist w q (hφ (Nat.lt_succ_self N)).ne s
  have h₁ := hN N le_rfl
  have h₂ := hN (N+1) (Nat.le_succ _)
  change dist (z (φ N)) a < δ / 2 at h₁
  change dist (z (φ (N+1))) a < δ / 2 at h₂
  linarith

/-- No point of the complete branching tree has a compact neighborhood. -/
theorem nowhereLocallyCompact : NowhereLocallyCompactSpace Space := by
  refine ⟨fun K hK ↦ eq_empty_iff_forall_notMem.2 fun x hx ↦ ?_⟩
  obtain ⟨r, hr, hsub⟩ := Metric.mem_nhds_iff.1 (isOpen_interior.mem_nhds hx)
  obtain ⟨y, hy, hd⟩ := Metric.mem_closure_iff.1 x.property (r / 2) (half_pos hr)
  obtain ⟨w, t, rfl⟩ := mem_iUnion.1 hy
  apply no_compact_ball K hK w t (half_pos hr)
  intro z hz
  apply interior_subset (hsub ?_)
  have hdist : dist x (point w t) < r / 2 := hd
  exact (dist_triangle_right z x (point w t)).trans_lt (by linarith [mem_ball.1 hz])

/-- By the Baire category theorem, the complete branching tree is not σ-compact. -/
theorem not_sigmaCompact : ¬ SigmaCompactSpace Space := by
  intro h
  have : NowhereLocallyCompactSpace Space := nowhereLocallyCompact
  exact (PolishSpaces.sigmaCompact_t2_baire_nowhereLocallyCompact_isEmpty (X := Space)).false
    (point [] 0)

end TopologyByExample.OpenProblems.Solutions.BranchingTree

end

end _Consolidated_003
