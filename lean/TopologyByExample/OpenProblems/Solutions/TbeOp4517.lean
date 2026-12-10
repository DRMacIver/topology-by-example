/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp4517.Levels

/-!
# A Ball-proximal selector on a nonseparable metric space

Problem TBE-OP-4517 (V. Gutev, *Selections and hyperspaces*, Recent Progress in General Topology
III, Problem 5.31, Ball-proximal case) asks for a strongly zero-dimensional nonseparable metric
space `(X, d)` such that `ℱ(X)` has a `τ_{ΔB(d)}`-continuous selection. The space of `Levels.lean`
is one. The selector chooses the tip whenever possible, and otherwise the first label on the
deepest occupied level. For an isolated selected point a single closed ball is exactly the set
of points preferred to it, and every point outside that ball has uniformly positive distance
from every point inside, so the fibre of the selector is open. The same selector is continuous
for the Ball topology (`continuous_ball`).

The construction and proof were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems.RecentProgress3Part2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4517

open Point

private abbrev X := Point true
private abbrev Hyp := VietorisHyperspace X

private def Best (F : Hyp) (x : X) : Prop :=
  x ∈ F.val ∧ match x with
    | tip => True
    | node n a => ∀ y ∈ F.val, y ∉ earlier n a

private theorem exists_best (F : Hyp) : ∃ x, Best F x := by
  classical
  by_cases ht : tip ∈ F.val
  · exact ⟨tip, ht, trivial⟩
  obtain ⟨r, hr, hball⟩ := open_iff_tip.mp F.property.1.isOpen_compl ht
  obtain ⟨N, hN⟩ : ∃ N, weight N < r := exists_pow_lt_of_lt_one hr (by norm_num)
  let L := {n | ∃ a, node n a ∈ F.val}
  have hb : BddAbove L := by
    refine ⟨N, ?_⟩
    rintro m ⟨a, ha⟩
    by_contra! hm
    exact hball (node m a) ((weight_anti hm).trans hN) ha
  have hne : L.Nonempty := by
    obtain ⟨x, hx⟩ := F.property.2
    cases x with
    | tip => exact (ht hx).elim
    | node n a => exact ⟨n, a, hx⟩
  let m := sSup L
  let A := {a | node m a ∈ F.val}
  have hA : A.Nonempty := Nat.sSup_mem hne hb
  refine ⟨node m (wellFounded_lt.min A hA), wellFounded_lt.min_mem A hA, ?_⟩
  rintro ( _ | ⟨j, a⟩ ) hy
  · exact (ht hy).elim
  · change ¬ (m < j ∨ j = m ∧ a < wellFounded_lt.min A hA)
    rintro (hj | ⟨rfl, ha⟩)
    · exact hj.not_ge (le_csSup hb (show j ∈ L from ⟨a, hy⟩))
    · exact wellFounded_lt.not_lt_min A hy ha

/-- Select the tip, or the least label on the deepest level meeting the closed set. -/
noncomputable def selectPoint (F : VietorisHyperspace (Point true)) : Point true :=
  (exists_best F).choose

private theorem best_select (F : Hyp) : Best F (selectPoint F) := (exists_best F).choose_spec

/-- The selected point belongs to the input closed set. -/
theorem selectPoint_mem (F : VietorisHyperspace (Point true)) : selectPoint F ∈ F.val :=
  (best_select F).1

private theorem eq_node_of_best {F : Hyp} {n : ℕ} {a : Label} (hx : Best F (node n a)) :
    selectPoint F = node n a := by
  have hs := best_select F
  cases e : selectPoint F with
  | tip =>
    rw [e] at hs
    exact (hx.2 tip hs.1 trivial).elim
  | node m c =>
    rw [e] at hs
    have h₁ := hx.2 _ hs.1
    have h₂ := hs.2 _ hx.1
    change ¬ (n < m ∨ m = n ∧ c < a) at h₁
    change ¬ (m < n ∨ n = m ∧ a < c) at h₂
    have : m = n := by omega
    subst m
    have : c = a := le_antisymm (le_of_not_gt fun h ↦ h₂ (Or.inr ⟨rfl, h⟩))
      (le_of_not_gt fun h ↦ h₁ (Or.inr ⟨rfl, h⟩))
    rw [this]

private theorem select_min_height (F : Hyp) (y : X) (hy : y ∈ F.val) :
    height (selectPoint F) ≤ height y := by
  have hs := best_select F
  cases e : selectPoint F with
  | tip => cases y with
    | tip => exact le_rfl
    | node m c => exact (weight_pos m).le
  | node n a =>
    rw [e] at hs
    cases y with
    | tip => exact (hs.2 tip hy trivial).elim
    | node m c =>
      exact weight_anti.antitone (le_of_not_gt fun h ↦ hs.2 _ hy (Or.inl h))

private def hit (U : Set X) : Set Hyp := {F | (F.val ∩ U).Nonempty}
private def miss (K : Set X) : Set Hyp := {F | F.val ⊆ Kᶜ}

private theorem continuous_of_tests (t : TopologicalSpace Hyp)
    (hhit : ∀ U : Set X, IsOpen U → @IsOpen Hyp t (hit U))
    (hmiss : ∀ n a, @IsOpen Hyp t (miss (earlier n a))) : @Continuous Hyp X t _ selectPoint := by
  let : TopologicalSpace Hyp := t
  apply continuous_def.mpr
  intro U hU
  apply isOpen_iff_mem_nhds.mpr
  intro F hF
  change selectPoint F ∈ U at hF
  cases e : selectPoint F with
  | tip =>
    obtain ⟨r, hr, hsub⟩ := Metric.isOpen_iff.mp hU tip (e ▸ hF)
    have h : F ∈ hit (Metric.ball tip r) :=
      ⟨tip, e ▸ selectPoint_mem F, Metric.mem_ball_self hr⟩
    refine mem_of_superset ((hhit _ Metric.isOpen_ball).mem_nhds h) ?_
    rintro G ⟨y, hyG, hyr⟩
    apply hsub
    rw [Metric.mem_ball, dist_tip] at hyr ⊢
    exact (select_min_height G y hyG).trans_lt hyr
  | node n a =>
    have hb := best_select F
    rw [e] at hb
    have h : F ∈ hit {node n a} ∩ miss (earlier n a) :=
      ⟨⟨_, hb.1, rfl⟩, fun y hy ↦ hb.2 y hy⟩
    refine mem_of_superset (((hhit _ (isOpen_node n a)).inter (hmiss n a)).mem_nhds h) ?_
    rintro G ⟨⟨y, hy, rfl⟩, hm⟩
    have hg := eq_node_of_best (F := G) ⟨hy, fun z hz ↦ hm hz⟩
    simpa only [mem_preimage, hg] using (show node n a ∈ U from e ▸ hF)

private theorem earlier_balls (n : ℕ) (a : Label) :
    IsFiniteUnionClosedBalls (earlier (b := true) n a) := by
  refine ⟨1, fun _ ↦ node (n + 1) a, fun _ ↦ weight n, fun _ ↦ (weight_pos n).le, ?_⟩
  rw [earlier_eq_ball]
  exact (iUnion_const (ι := Fin 1) _).symm

private theorem open_compl_earlier (n : ℕ) (a : Label) :
    IsOpen (earlier (b := true) n a)ᶜ := by
  rw [earlier_eq_ball]
  exact Metric.isClosed_closedBall.isOpen_compl

/-- The same selection is continuous for the Ball hyperspace topology. -/
theorem continuous_ball :
    @Continuous _ _ (ballHyperTopology (Point true)) _ selectPoint := by
  apply continuous_of_tests
  · exact fun U hU ↦ isOpen_generateFrom_of_mem (Or.inl ⟨U, hU, rfl⟩)
  · intro n a
    apply isOpen_generateFrom_of_mem
    exact Or.inr ⟨_, open_compl_earlier n a, by simpa using earlier_balls n a, rfl⟩

private theorem gap_iff (n : ℕ) (a : Label) (F : Hyp) :
    F.val ⊆ (earlier n a)ᶜ ↔
      ∃ ε > 0, ∀ x ∈ F.val, ∀ y ∉ (earlier n a)ᶜ, ε ≤ dist x y := by
  constructor
  · intro h
    refine ⟨weight n, weight_pos n, fun x hx y hy ↦ ?_⟩
    have hx' := h hx
    have hne : x ≠ y := fun e ↦ hy (e ▸ hx')
    refine le_trans ?_ (height_le_dist hne)
    cases x with
    | tip => exact (hx' trivial).elim
    | node m c => exact weight_anti.antitone (le_of_not_gt fun hm ↦ hx' (Or.inl hm))
  · rintro ⟨ε, he, h⟩ x hx hxin
    have := h x hx x (fun hc ↦ hc hxin)
    exact he.not_ge (by simpa only [dist_self] using this)

/-- The ordered metric on the labelled levels has a Ball-proximal continuous selection. -/
theorem proved : GutevNonseparableMetricBallProximalSelection := by
  refine ⟨Point true, inferInstance, stronglyZeroDimensional true, not_separableSpace true,
    selectPoint, ?_, selectPoint_mem⟩
  apply continuous_of_tests
  · exact fun U hU ↦ isOpen_generateFrom_of_mem (Or.inl ⟨U, hU, rfl⟩)
  · intro n a
    apply isOpen_generateFrom_of_mem
    refine Or.inr ⟨_, open_compl_earlier n a, by simpa using earlier_balls n a, ?_⟩
    exact Set.ext fun F ↦ gap_iff n a F

end TopologyByExample.OpenProblems.Solutions.TbeOp4517
