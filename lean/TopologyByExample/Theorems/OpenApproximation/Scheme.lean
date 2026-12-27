/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Approximating open maps by compact relations

An approximation has two decreasing compact domains, continuous maps from the first,
and compact sets of approximate inverse images parametrized by the second. Estimates on
the motion of these inverse images will give openness on the limiting domains.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenApproximation

/-- The scale of the forward error at the given step. -/
def scale (n : ℕ) : ℝ := (1 / 2 : ℝ) ^ n

/-- A bound on the total remaining motion of an inverse image. -/
def radius (n : ℕ) : ℝ := scale n / 16

/-- One step's allowed motion of an inverse image. -/
def budget (n : ℕ) : ℝ := radius n - radius (n + 1)

/-- Each scale is positive. -/
theorem scale_pos (n : ℕ) : 0 < scale n := by
  unfold scale
  positivity

/-- The scales halve at every step. -/
theorem scale_succ (n : ℕ) : scale (n + 1) = scale n / 2 := by
  rw [scale, scale, pow_succ]
  ring

/-- The scales tend to zero. -/
theorem scale_zero : Tendsto scale atTop (𝓝 0) :=
  tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num)

/-- Each radius is positive. -/
theorem radius_pos (n : ℕ) : 0 < radius n := div_pos (scale_pos _) (by norm_num)

/-- The remaining radii tend to zero. -/
theorem radius_zero : Tendsto radius atTop (𝓝 0) := by
  have h := scale_zero.div_const (16 : ℝ)
  rw [zero_div] at h
  exact h

/-- The budgets are strictly positive. -/
theorem budget_pos (n : ℕ) : 0 < budget n := by
  rw [budget, radius, radius, scale_succ]
  linarith [scale_pos n]

/-- Adding the budget to the next remaining radius recovers the current radius. -/
theorem radius_step (n : ℕ) : budget n + radius (n + 1) = radius n :=
  sub_add_cancel _ _

variable {X Y Z : Type} [MetricSpace X] [MetricSpace Y] [MetricSpace Z]

/-- A closed relation with lower semicontinuous values on the parameter space `B`,
taking values in `A`. -/
structure Family (A : Set X) (B : Set Y) where
  /-- The value at a parameter. Values away from the domain are discarded. -/
  value : Y → Set X
  /-- The graph on the parameter space is closed. -/
  closed : IsClosed {p : Y × X | p.1 ∈ B ∧ p.2 ∈ value p.1}
  /-- The inverse images of open sets in the relation are relatively open. -/
  lower : ∀ (y : Y), y ∈ B → ∀ (U : Set X), IsOpen U → (value y ∩ U).Nonempty →
    ∃ V : Set Y, IsOpen V ∧ y ∈ V ∧ ∀ y' ∈ V, y' ∈ B → (value y' ∩ U).Nonempty
  /-- Every value lies in the spatial domain. -/
  subset : ∀ y ∈ B, value y ⊆ A
  /-- Every value is nonempty. -/
  nonempty : ∀ y ∈ B, (value y).Nonempty

/-- Data for an open map obtained by a sequence of compact approximations. The
parameter map `q` allows the final target to be a quotient of the limiting parameter set. -/
structure Scheme (X Y Z : Type) [MetricSpace X] [MetricSpace Y] [MetricSpace Z] where
  /-- Spatial domains. -/
  A : ℕ → Set X
  /-- Parameter domains. -/
  B : ℕ → Set Y
  /-- Parameter quotient. -/
  q : Y → Z
  /-- The quotient is continuous on the initial domain. -/
  continuous_q : ContinuousOn q (B 0)
  /-- Approximating forward maps. -/
  f : ℕ → X → Z
  /-- Approximating inverse images. -/
  R : ∀ n, Family (A n) (B n)
  /-- Spatial domains are compact. -/
  compact_A : ∀ n, IsCompact (A n)
  /-- Parameter domains are compact. -/
  compact_B : ∀ n, IsCompact (B n)
  /-- Spatial domains decrease. -/
  anti_A : Antitone A
  /-- Parameter domains decrease. -/
  anti_B : Antitone B
  /-- The forward approximants are continuous on their domains. -/
  continuous_f : ∀ n, ContinuousOn (f n) (A n)
  /-- Every spatial point is in an approximate inverse image. -/
  total : ∀ n, ∀ x ∈ A n, ∃ y ∈ B n, x ∈ (R n).value y
  /-- Approximate inverse images depend only on the quotient parameter. -/
  saturated : ∀ n, ∀ y ∈ B n, ∀ z ∈ B n, q y = q z → (R n).value y = (R n).value z
  /-- The forward error on each approximate inverse image. -/
  error : ∀ n, ∀ y ∈ B n, ∀ x ∈ (R n).value y, dist (f n x) (q y) ≤ scale n
  /-- The next forward map moves by at most the current scale. -/
  move : ∀ n, ∀ x ∈ A (n + 1), dist (f n x) (f (n + 1) x) ≤ scale n
  /-- A witness at the next level has a nearby witness at the previous level. -/
  back : ∀ n, ∀ y ∈ B (n + 1), ∀ x ∈ (R (n + 1)).value y,
    ∃ z ∈ (R n).value y, dist x z ≤ budget n
  /-- A witness at the previous level survives close by. -/
  forth : ∀ n, ∀ y ∈ B (n + 1), ∀ x ∈ (R n).value y,
    ∃ z ∈ (R (n + 1)).value y, dist x z ≤ budget n

namespace Scheme

variable (D : Scheme X Y Z)

/-- The limiting source. -/
def source : Set X := ⋂ n, D.A n

/-- The limiting parameter space. -/
def parameters : Set Y := ⋂ n, D.B n

/-- The limiting target. -/
def target : Set Z := D.q '' D.parameters

/-- Every source point belongs to each spatial domain. -/
theorem source_subset (n : ℕ) : D.source ⊆ D.A n := iInter_subset _ _

/-- Every parameter belongs to each parameter domain. -/
theorem parameters_subset (n : ℕ) : D.parameters ⊆ D.B n := iInter_subset _ _

/-- The limiting source is compact. -/
theorem compact_source : IsCompact D.source :=
  (D.compact_A 0).of_isClosed_subset (isClosed_iInter fun i ↦ (D.compact_A i).isClosed)
    (D.source_subset 0)

/-- The limiting parameter space is compact. -/
theorem compact_parameters : IsCompact D.parameters :=
  (D.compact_B 0).of_isClosed_subset (isClosed_iInter fun i ↦ (D.compact_B i).isClosed)
    (D.parameters_subset 0)

/-- The limiting target is compact. -/
theorem compact_target : IsCompact D.target :=
  D.compact_parameters.image_of_continuousOn (D.continuous_q.mono (D.parameters_subset 0))

end Scheme

end TopologyByExample.OpenApproximation
