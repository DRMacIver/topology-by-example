/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.Banach.Selection.Prescribed
import TopologyByExample.Theorems.Banach.Selection.Radius
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Tactic.Module
import Mathlib.Tactic.Linarith

/-!
# Local control on closed sets with a global displacement bound

Whenever an anchor belongs to the values on a specified locus,
a selection can be made arbitrarily close to it around any closed
subset of this locus. Clipping toward a given selection preserves
a prescribed continuous bound throughout the space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric

namespace TopologyByExample.Banach

variable {X E : Type*} [TopologicalSpace X] [NormedAddCommGroup E]

/-- Every closed subset of the locus admits a continuous weight
vanishing there, and a selection close to the anchor wherever
the weight is below one. -/
def HasClosedSelectionControl (G : X → Set E) (y : X → E) (S : Set X) : Prop :=
  ∀ B : Set X, IsClosed B → B ⊆ S → ∀ ε : ℝ, 0 < ε →
    ∃ (b : X → ℝ) (u : X → E), Continuous b ∧ Continuous u ∧
      (∀ x, b x ∈ Icc (0 : ℝ) 1) ∧ (∀ x ∈ B, b x = 0) ∧ (∀ x, u x ∈ G x) ∧
      ∀ x, b x ≠ 1 → dist (u x) (y x) ≤ ε

variable [NormedSpace ℝ E] {F : X → Set E} {g y : X → E} {d : X → ℝ}

/-- Clip a selection toward another one, imposing a continuous radius
and preserving local proximity to an anchor, up to a factor of two. -/
theorem exists_clipped_selection (hcv : ∀ x, Convex ℝ (F x))
    (hg : Continuous g) (hm : ∀ x, g x ∈ F x) (hd : Continuous d) (hp : ∀ x, 0 < d x)
    {h : X → E} (hh : Continuous h) (hu : ∀ x, h x ∈ F x)
    (hy : ∀ x, dist (g x) (y x) ≤ d x / 2) {ε : ℝ} (hε : 0 < ε) :
    ∃ u : X → E, Continuous u ∧ (∀ x, u x ∈ F x ∩ closedBall (g x) (d x)) ∧
      ∀ x, dist (h x) (y x) ≤ ε → dist (u x) (y x) ≤ 2 * ε := by
  let a (x : X) := min 1 (d x / (ε + dist (h x) (g x)))
  have hpos (x) : 0 < ε + dist (h x) (g x) := add_pos_of_pos_of_nonneg hε dist_nonneg
  have ha : Continuous a :=
    continuous_const.min (hd.div (continuous_const.add (hh.dist hg)) (fun x ↦ (hpos x).ne'))
  have hle (x) : a x ≤ 1 := min_le_left _ _
  have hn (x) : 0 ≤ a x := le_min zero_le_one (div_nonneg (hp x).le (hpos x).le)
  let u (x : X) := a x • h x + (1 - a x) • g x
  refine ⟨u, (ha.smul hh).add ((continuous_const.sub ha).smul hg), fun x ↦ ?_, fun x hx ↦ ?_⟩
  · refine ⟨hcv x (hu x) (hm x) (hn x) (sub_nonneg.mpr (hle x)) (by ring), ?_⟩
    have he : u x - g x = a x • (h x - g x) := by unfold u; module
    rw [mem_closedBall, dist_eq_norm, he, norm_smul, Real.norm_eq_abs,
      abs_of_nonneg (hn x), ← dist_eq_norm]
    refine (mul_le_mul_of_nonneg_left (le_add_of_nonneg_left hε.le) (hn x)).trans ?_
    exact (le_div_iff₀ (hpos x)).mp (min_le_right _ _)
  · by_cases he : a x = 1
    · simpa [u, he] using (hx.trans (show ε ≤ 2 * ε by linarith))
    have ht : d x / (ε + dist (h x) (g x)) < 1 := by
      exact lt_of_not_ge fun h ↦ he (min_eq_left h)
    have hlt := (div_lt_one (hpos x)).mp ht
    have hgy : dist (g x) (y x) ≤ 2 * ε := by
      linarith [hy x, dist_triangle_right (h x) (g x) (y x)]
    exact (convex_closedBall (y x) (2 * ε))
      (mem_closedBall.mpr (hx.trans (by linarith))) (mem_closedBall.mpr hgy)
      (hn x) (sub_nonneg.mpr (hle x)) (by ring)

variable [CollectionwiseNormalSpace X] [CompleteSpace E]

/-- Closed-set control for a field cut down by a continuous radius
around one of its selections. -/
theorem hasClosedSelectionControl_of_upper_at_noncompact (hF : LowerHemicontinuous F)
    (hcv : ∀ x, Convex ℝ (F x)) (hne : ∀ x, (F x).Nonempty) (hcl : ∀ x, IsClosed (F x))
    (hu : ∀ x, ¬ IsCompact (F x) → UpperHemicontinuousAt F x)
    (hg : Continuous g) (hm : ∀ x, g x ∈ F x) (hd : Continuous d) (hp : ∀ x, 0 < d x)
    (hy : Continuous y) (hyg : ∀ x, dist (g x) (y x) ≤ d x / 2)
    {S : Set X} (hS : ∀ x ∈ S, y x ∈ F x) :
    HasClosedSelectionControl (fun x ↦ F x ∩ closedBall (g x) (d x)) y S := by
  intro B hb hbs ε hε
  have he := half_pos hε
  let U := {x | (F x ∩ ball (y x) (ε / 2)).Nonempty}
  have ho : IsOpen U := isOpen_hit_graph hF
    (isOpen_lt (continuous_snd.dist (hy.comp continuous_fst)) continuous_const)
  have hbu : B ⊆ U := fun x hx ↦ ⟨y x, hS x (hbs hx), mem_ball_self he⟩
  obtain ⟨W, hw, hbw, hwU⟩ := normal_exists_closure_subset hb ho hbu
  obtain ⟨b, hzero, hone, hle⟩ := exists_continuous_zero_one_of_isClosed hb
    hw.isClosed_compl (disjoint_compl_right.mono_left hbw)
  obtain ⟨h, hh, hhm, hnear⟩ := exists_selection_near_on_closed_of_upper_at_noncompact
    hF hcv hne hcl hu isClosed_closure hy hwU
  obtain ⟨u, hut, hum, hud⟩ := exists_clipped_selection hcv hg hm hd hp hh hhm hyg he
  refine ⟨b, u, b.continuous, hut, hle, fun x hx ↦ hzero hx, hum, fun x hx ↦ ?_⟩
  have hxw : x ∈ W := not_not.mp (fun h ↦ hx (hone h))
  exact (hud x (hnear x (subset_closure hxw))).trans_eq (mul_div_cancel₀ _ (by norm_num))

end TopologyByExample.Banach
