/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.MeasureTheory.Function.AEEqFun
public import Mathlib.MeasureTheory.Measure.Real
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
public import Mathlib.Topology.UnitInterval

/-!
# Positions of moving particles

Positions are measurable natural-valued functions on the unit interval, up to almost
everywhere equality. Their distance is the measure of the set where they differ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set MeasureTheory Filter

namespace TopologyByExample.Particles

/-- Uniform probability measure on the unit interval. -/
def law : Measure ℝ := volume.restrict (Ico (0 : ℝ) 1)

/-- The interval has length one. -/
instance : IsProbabilityMeasure law where
  measure_univ := by simp [law, Real.volume_Ico]

/-- A particle position, with the metric of disagreement in measure. -/
@[ext] structure Pos where
  /-- Measurable colours, up to almost everywhere equality. -/
  val : ℝ →ₘ[law] ℕ

/-- The constant zero position. -/
instance : Nonempty Pos := ⟨⟨0⟩⟩

/-- Set of disagreements between chosen measurable representatives. -/
def disagree (p q : Pos) := {x | p.val x ≠ q.val x}

/-- Positions are considered up to almost everywhere equality. -/
instance : MetricSpace Pos where
  dist p q := law.real (disagree p q)
  dist_self p := by simp [disagree]
  dist_comm p q := by
    have : disagree p q = disagree q p := by
      ext x
      exact ne_comm
    rw [this]
  dist_triangle p q r := by
    have sub : disagree p r ⊆ disagree p q ∪ disagree q r := by
      intro x h
      by_cases he : p.val x = q.val x
      · exact Or.inr (fun h' ↦ h (he.trans h'))
      · exact Or.inl he
    exact (measureReal_mono sub).trans (measureReal_union_le _ _)
  eq_of_dist_eq_zero {p q} h := by
    apply Pos.ext
    apply AEEqFun.ext
    exact ae_iff.mpr ((measureReal_eq_zero_iff (measure_ne_top law (disagree p q))).mp h)

/-- At time `t`, switch to the destination colours on the first `t` units of the interval. -/
def switch (t : unitInterval) (p q : Pos) : Pos :=
  ⟨AEEqFun.mk ((Iio (t : ℝ)).piecewise q.val p.val)
    (q.val.stronglyMeasurable.piecewise measurableSet_Iio
      p.val.stronglyMeasurable).aestronglyMeasurable⟩

/-- The two disjoint copies occupy the even and odd colours respectively. -/
def side (b : Bool) (p : Pos) : Pos :=
  ⟨AEEqFun.mk (fun x ↦ 2 * p.val x + b.toNat)
    ((measurable_of_countable (fun n : ℕ ↦ 2 * n + b.toNat)).comp
      p.val.stronglyMeasurable.measurable).aestronglyMeasurable⟩

private theorem switch_ae (t : unitInterval) (p q : Pos) :
    ∀ᵐ x ∂law, (switch t p q).val x = if x < (t : ℝ) then q.val x else p.val x :=
  AEEqFun.coeFn_mk _ _

private theorem side_ae (b : Bool) (p : Pos) :
    ∀ᵐ x ∂law, (side b p).val x = 2 * p.val x + b.toNat :=
  AEEqFun.coeFn_mk _ _

private theorem law_ae : ∀ᵐ x ∂law, x ∈ Ico (0 : ℝ) 1 :=
  ae_restrict_mem measurableSet_Ico

@[simp] theorem switch_zero (p q : Pos) : switch 0 p q = p := by
  apply Pos.ext
  apply AEEqFun.ext
  filter_upwards [switch_ae 0 p q, law_ae] with x hx hv
  exact hx.trans (ite_eq_right (not_lt.mpr hv.1))

@[simp] theorem switch_one (p q : Pos) : switch 1 p q = q := by
  apply Pos.ext
  apply AEEqFun.ext
  filter_upwards [switch_ae 1 p q, law_ae] with x hx hv
  exact hx.trans (ite_eq_left hv.2)

@[simp] theorem switch_self (t : unitInterval) (p : Pos) : switch t p p = p := by
  apply Pos.ext
  apply AEEqFun.ext
  filter_upwards [switch_ae t p p] with x hx
  simpa using hx

private theorem dist_le_of_ae {p q : Pos} {s : Set ℝ}
    (h : ∀ᵐ x ∂law, p.val x ≠ q.val x → x ∈ s) : dist p q ≤ law.real s :=
  ENNReal.toReal_mono (measure_ne_top law s) (measure_mono_ae (s := disagree p q) h)

private theorem dist_eq_one_iff {p q : Pos} :
    dist p q = 1 ↔ ∀ᵐ x ∂law, p.val x ≠ q.val x := by
  have hm : MeasurableSet (disagree p q) :=
    (measurableSet_eq_fun p.val.stronglyMeasurable.measurable
      q.val.stronglyMeasurable.measurable).compl
  change law.real (disagree p q) = 1 ↔ disagree p q ∈ ae law
  rw [mem_ae_iff_prob_eq_one hm, measureReal_def]
  exact ENNReal.toReal_eq_one_iff _

/-- Applying the same colour injection to two positions is an isometry. -/
theorem side_dist (b : Bool) (p q : Pos) : dist (side b p) (side b q) = dist p q := by
  change law.real (disagree _ _) = law.real (disagree _ _)
  apply measureReal_congr
  filter_upwards [side_ae b p, side_ae b q] with x hp hq
  change ((side b p).val x ≠ (side b q).val x) ↔ (p.val x ≠ q.val x)
  rw [hp, hq]
  omega

/-- Positions on opposite sides are compatible. -/
theorem side_apart {b c : Bool} (h : b ≠ c) (p q : Pos) : dist (side b p) (side c q) = 1 := by
  apply dist_eq_one_iff.mpr
  filter_upwards [side_ae b p, side_ae c q] with x hp hq
  rw [hp, hq]
  cases b <;> cases c <;> simp_all only [ne_eq, not_true_eq_false, Bool.toNat_false,
    Bool.toNat_true] <;> omega

/-- Simultaneous switching keeps compatible positions compatible. -/
theorem switch_compatible (t : unitInterval) {p q p' q' : Pos} (hp : dist p p' = 1)
    (hq : dist q q' = 1) : dist (switch t p q) (switch t p' q') = 1 := by
  apply dist_eq_one_iff.mpr
  filter_upwards [switch_ae t p q, switch_ae t p' q', dist_eq_one_iff.mp hp,
    dist_eq_one_iff.mp hq] with x hx hx' h₁ h₂
  rw [hx, hx']
  split
  · exact h₂
  · exact h₁

/-- The switch stays within the initial distance of its source. -/
theorem dist_switch_left_le (t : unitInterval) (p q : Pos) :
    dist p (switch t p q) ≤ dist p q := by
  apply dist_le_of_ae (s := disagree p q)
  filter_upwards [switch_ae t p q] with x hx
  rw [hx]
  split
  · exact id
  · exact fun h ↦ (h rfl).elim

/-- At fixed time, disagreement is bounded by the sum for the two pairs of colours. -/
theorem dist_switch_pair_le (t : unitInterval) (p q p' q' : Pos) :
    dist (switch t p q) (switch t p' q') ≤ dist p p' + dist q q' := by
  refine le_trans ?_ (measureReal_union_le (μ := law) (disagree p p') (disagree q q'))
  apply dist_le_of_ae
  filter_upwards [switch_ae t p q, switch_ae t p' q'] with x hx hx'
  rw [hx, hx']
  split
  · exact fun h ↦ Or.inr h
  · exact fun h ↦ Or.inl h

/-- The switch is uniformly Lipschitz in time. -/
theorem dist_switch_time_le (s t : unitInterval) (p q : Pos) :
    dist (switch s p q) (switch t p q) ≤ dist s t := by
  let u := Ico (min (s : ℝ) t) (max (s : ℝ) t)
  calc
    _ ≤ law.real u := by
      apply dist_le_of_ae
      filter_upwards [switch_ae s p q, switch_ae t p q] with x hx hx'
      rw [hx, hx']
      split <;> split
      · exact fun h ↦ (h rfl).elim
      · exact fun _ ↦ ⟨le_trans (min_le_right _ _) (le_of_not_gt ‹¬x < (t : ℝ)›),
          lt_of_lt_of_le ‹x < (s : ℝ)› (le_max_left _ _)⟩
      · exact fun _ ↦ ⟨le_trans (min_le_left _ _) (le_of_not_gt ‹¬x < (s : ℝ)›),
          lt_of_lt_of_le ‹x < (t : ℝ)› (le_max_right _ _)⟩
      · exact fun h ↦ (h rfl).elim
    _ ≤ volume.real u := by
      exact ENNReal.toReal_mono (by simp [u, Real.volume_Ico])
        (Measure.restrict_le_self (s := Ico (0 : ℝ) 1) (μ := volume) u)
    _ = dist s t := by
      dsimp [u]
      rw [Real.volume_real_Ico_of_le inf_le_sup, max_sub_min_eq_abs', Subtype.dist_eq, Real.dist_eq]

/-- Simultaneous control of time, source and destination. -/
theorem dist_switch_le (s t : unitInterval) (p q p' q' : Pos) {r : ℝ} (hp : dist p p' ≤ r)
    (hq : dist q q' ≤ r) : dist (switch s p q) (switch t p' q') ≤ 2 * r + dist s t := by
  rw [two_mul]
  exact (dist_triangle _ (switch s p' q') _).trans
    (add_le_add ((dist_switch_pair_le s p q p' q').trans (add_le_add hp hq))
      (dist_switch_time_le s t p' q'))

end TopologyByExample.Particles
