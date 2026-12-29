/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Topology.Sequences
public import TopologyByExample.Theorems.SparseTwin009
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Order.Filter.Finite

/-!
# Thinning sequences simultaneously in a small family of coordinates

A family of fewer than 𝔟 coordinates admits a single choice of tails of
countably many convergent sequences. Whenever the row indices tend to infinity,
any selection from the tails has the same coordinatewise limit as the row limits.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology Filter TopologicalSpace Function Cardinal

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.FrechetGroups

namespace OrderTwo

variable {X : Type} [TopologicalSpace X]

/-- Real-valued continuous coordinates separating points, fewer than `𝔟` in number. -/
structure Coordinates (X : Type) [TopologicalSpace X] where
  /-- The index set of the separating family. -/
  ι : Type
  bound : #ι < CardinalCharacteristics.boundingNumber
  /-- The coordinates of the map into a power of the real line. -/
  test : ι → C(X, ℝ)
  separate : ∀ x y, (∀ i, test i x = test i y) → x = y

namespace Coordinates

variable (F : Coordinates X) {x y : X} {u : ℕ → X}

/-- Convergence tested only in the chosen coordinates. -/
def Along (u : ℕ → X) (x : X) : Prop :=
  ∀ i, Tendsto (F.test i ∘ u) atTop (𝓝 (F.test i x))

theorem along (h : Tendsto u atTop (𝓝 x)) : F.Along u x :=
  fun i ↦ ((F.test i).continuous.tendsto _).comp h

theorem unique (h : Tendsto u atTop (𝓝 x)) (h' : F.Along u y) : x = y :=
  F.separate x y fun i ↦ tendsto_nhds_unique (F.along h i) (h' i)

/-- One choice of tails works for all sequences of row indices tending to infinity. -/
theorem trim (x : ℕ → X) (u : ℕ → ℕ → X) (hu : ∀ n, Tendsto (u n) atTop (𝓝 (x n))) :
    ∃ d : ℕ → ℕ, ∀ (a b : ℕ → ℕ) (y : X), Tendsto a atTop atTop →
      (∀ n, d (a n) ≤ b n) → F.Along (x ∘ a) y →
      F.Along (fun n ↦ u (a n) (b n)) y := by
  have aux (i : F.ι) (n : ℕ) : ∃ k, ∀ m ≥ k,
      dist (F.test i (u n m)) (F.test i (x n)) < 1 / ((n : ℝ) + 1) := by
    exact eventually_atTop.1 (Metric.tendsto_nhds.1
      (((F.test i).continuous.tendsto _).comp (hu n)) _ (by positivity))
  choose g hg using aux
  obtain ⟨d, hd⟩ := CardinalCharacteristics.isEventuallyBounded_of_cardinal_lt
    (F := range g) (mk_range_le.trans_lt F.bound)
  refine ⟨d, fun a b y ha hb h i ↦ (h i).congr_dist ?_⟩
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds
    (tendsto_one_div_add_atTop_nhds_zero_nat.comp ha) (.of_forall fun _ ↦ dist_nonneg) ?_
  filter_upwards [ha.eventually (hd _ (mem_range_self i))] with n hn
  exact (dist_comm _ _).trans_le (hg i (a n) _ (le_trans hn (hb n))).le

end Coordinates

/-- Either one row recurs infinitely often or the indices tend to infinity. -/
theorem recurring_or_tendsto (a : ℕ → ℕ) :
    (∃ i, ∃ᶠ n in atTop, a n = i) ∨ Tendsto a atTop atTop := by
  refine or_iff_not_imp_left.mpr fun h ↦ tendsto_atTop.2 fun b ↦ ?_
  have he : ∀ᶠ n in atTop, ∀ i ∈ Iio b, a n ≠ i :=
    (eventually_all_finite (finite_lt_nat b)).mpr fun i _ ↦
      not_frequently.mp (fun hi ↦ h ⟨i, hi⟩)
  exact he.mono fun n hn ↦ le_of_not_gt fun hnb ↦ hn _ hnb rfl

/-- A sequence visiting a set infinitely often gives a sequential limit from that set. -/
theorem mem_seqClosure_of_frequently {u : ℕ → X} {x : X} {A : Set X}
    (hu : Tendsto u atTop (𝓝 x)) (ha : ∃ᶠ n in atTop, u n ∈ A) : x ∈ seqClosure A := by
  obtain ⟨φ, hφ, hp⟩ := extraction_of_frequently_atTop ha
  exact ⟨u ∘ φ, hp, hu.comp hφ.tendsto_atTop⟩

end OrderTwo

end TopologyByExample.OpenProblems.Resolved.FrechetGroups
