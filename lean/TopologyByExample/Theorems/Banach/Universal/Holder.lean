/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.MetricSpace.Basic
import Mathlib.Tactic.Linarith

/-!
# A compact space of Hölder functions

We consider the pointwise topology on functions taking values in
the unit interval and Lipschitz with constant one for the square
root of the distance. The common modulus of continuity makes
evaluation jointly continuous. One function value can be prescribed
by clamping the function between two cones.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Banach

variable {X : Type*} [MetricSpace X]

/-- The square root of the distance satisfies the triangle inequality. -/
theorem sqrt_dist_triangle (x y z : X) :
    √(dist x z) ≤ √(dist x y) + √(dist y z) := by
  apply (Real.sqrt_le_left (by positivity)).mpr
  nlinarith [dist_triangle x y z, Real.sq_sqrt (dist_nonneg (x := x) (y := y)),
    Real.sq_sqrt (dist_nonneg (x := y) (y := z)),
    mul_nonneg (Real.sqrt_nonneg (dist x y)) (Real.sqrt_nonneg (dist y z))]

/-- For the square root distance the triangle inequality is strict if the
intermediate point differs from both endpoints. -/
theorem sqrt_dist_triangle_lt {x y z : X} (hxy : x ≠ y) (hyz : y ≠ z) :
    √(dist x z) < √(dist x y) + √(dist y z) := by
  have hx := Real.sqrt_pos.mpr (dist_pos.mpr hxy)
  have hz := Real.sqrt_pos.mpr (dist_pos.mpr hyz)
  apply (Real.sqrt_lt' (add_pos hx hz)).mpr
  nlinarith [dist_triangle x y z, Real.sq_sqrt (dist_pos.mpr hxy).le,
    Real.sq_sqrt (dist_pos.mpr hyz).le, mul_pos hx hz]

/-- A common square-root modulus of continuity. -/
def HasSqrtModulus (f : X → ℝ) : Prop :=
  ∀ x y, f x - f y ≤ √(dist x y)

namespace HasSqrtModulus

variable {f g : X → ℝ}

/-- The minimum preserves the square-root modulus. -/
theorem min (hf : HasSqrtModulus f) (hg : HasSqrtModulus g) :
    HasSqrtModulus (fun x ↦ min (f x) (g x)) := by
  intro x y
  rw [sub_le_iff_le_add, add_min]
  exact le_min ((min_le_left _ _).trans (sub_le_iff_le_add.mp (hf x y)))
    ((min_le_right _ _).trans (sub_le_iff_le_add.mp (hg x y)))

/-- The maximum preserves the square-root modulus. -/
theorem max (hf : HasSqrtModulus f) (hg : HasSqrtModulus g) :
    HasSqrtModulus (fun x ↦ max (f x) (g x)) := by
  intro x y
  rw [sub_le_iff_le_add, add_max]
  exact max_le ((sub_le_iff_le_add.mp (hf x y)).trans (le_max_left _ _))
    ((sub_le_iff_le_add.mp (hg x y)).trans (le_max_right _ _))

/-- Distance cones have the required modulus. -/
theorem sqrt_dist (z : X) : HasSqrtModulus (fun x ↦ √(dist x z)) :=
  fun x y ↦ sub_le_iff_le_add.mpr (sqrt_dist_triangle x y z)

/-- The one-sided formulation also bounds the absolute difference. -/
theorem abs_sub_le (hf : HasSqrtModulus f) (x y : X) :
    |f x - f y| ≤ √(dist x y) := by
  rw [abs_sub_le_iff]
  exact ⟨hf x y, (hf y x).trans_eq (congrArg Real.sqrt (dist_comm y x))⟩

end HasSqrtModulus

/-- Unit-interval-valued functions with square-root modulus, in the pointwise topology. -/
def holderCube (X : Type*) [MetricSpace X] : Set (X → ℝ) :=
  {f | (∀ x, f x ∈ Icc 0 1) ∧ HasSqrtModulus f}

namespace holderCube

/-- Compactness by pointwise closedness of the modulus constraints. -/
theorem isCompact (X : Type*) [MetricSpace X] : IsCompact (holderCube X) := by
  have hc : IsCompact {f : X → ℝ | ∀ x, f x ∈ Icc 0 1} :=
    isCompact_pi_infinite fun _ ↦ isCompact_Icc
  have hh : IsClosed {f : X → ℝ | HasSqrtModulus f} := by
    simp only [HasSqrtModulus, ofPred_forall]
    exact isClosed_iInter fun x ↦ isClosed_iInter fun y ↦
      isClosed_le ((continuous_apply x).sub (continuous_apply y)) continuous_const
  exact hc.inter_right hh

/-- The space of functions with the prescribed modulus is compact. -/
instance instCompactSpace : CompactSpace (holderCube X) :=
  isCompact_iff_compactSpace.mp (isCompact X)

/-- The zero function belongs to the space. -/
theorem zero_mem : (0 : X → ℝ) ∈ holderCube X :=
  ⟨fun _ ↦ ⟨le_rfl, zero_le_one⟩, fun x y ↦ by simp⟩

/-- Evaluation is continuous even when both the function and point vary. -/
theorem continuous_eval {Z : Type*} [TopologicalSpace Z] {F : Z → holderCube X}
    {g : Z → X} (hF : Continuous F) (hg : Continuous g) :
    Continuous fun z ↦ (F z).val (g z) := by
  refine continuous_iff_continuousAt.mpr fun z ↦ Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  have hh : Continuous (fun w ↦ √(dist (g w) (g z))) :=
    (hg.dist continuous_const).sqrt
  have he : Continuous (fun w ↦ (F w).val (g z)) :=
    (continuous_apply _).comp (continuous_subtypeVal.comp hF)
  have ha : ∀ᶠ w in 𝓝 z, √(dist (g w) (g z)) < ε / 2 :=
    hh.continuousAt.eventually (gt_mem_nhds (by simpa using half_pos hε))
  filter_upwards [ha, Metric.tendsto_nhds.mp he.continuousAt.tendsto (ε / 2) (half_pos hε)]
    with w hw hw'
  refine (dist_triangle _ ((F w).val (g z)) _).trans_lt ?_
  rw [Real.dist_eq]
  exact (add_lt_add (((F w).property.2.abs_sub_le _ _).trans_lt hw) hw').trans_eq
    (add_halves ε)

/-- Truncated distance provides a test function at any point. -/
noncomputable def probe (z : X) : holderCube X :=
  ⟨fun x ↦ min √(dist x z) 1, fun x ↦
    ⟨le_min (Real.sqrt_nonneg _) zero_le_one, min_le_right _ _⟩,
    (HasSqrtModulus.sqrt_dist z).min (fun _ _ ↦ by simp)⟩

/-- Change the value at a point while keeping all compatible old values. -/
theorem exists_adjust (f : holderCube X) (z : X) {r : ℝ} (hr : r ∈ Icc 0 1) :
    ∃ g : holderCube X, g.val z = r ∧
      ∀ x, f.val x - √(dist x z) ≤ r → r ≤ f.val x + √(dist x z) → g.val x = f.val x := by
  let l (x : X) := r - √(dist x z)
  let u (x : X) := r + √(dist x z)
  have hl : HasSqrtModulus l := by
    intro x y
    unfold l
    simpa [dist_comm x y] using
      (show r - √(dist x z) - (r - √(dist y z)) ≤ √(dist y x) by
        linarith [sqrt_dist_triangle y x z])
  have hu : HasSqrtModulus u := by
    intro x y
    unfold u
    linarith [sqrt_dist_triangle x y z]
  let g (x : X) := max (l x) (min (u x) (f.val x))
  have hg : g ∈ holderCube X := by
    refine ⟨fun x ↦ ⟨?_, ?_⟩, hl.max (hu.min f.property.2)⟩
    · exact (le_min (hr.1.trans (le_add_of_nonneg_right (Real.sqrt_nonneg _)))
        (f.property.1 x).1).trans (le_max_right _ _)
    · exact max_le ((sub_le_self _ (Real.sqrt_nonneg _)).trans hr.2)
        ((min_le_right _ _).trans (f.property.1 x).2)
  refine ⟨⟨g, hg⟩, by simp [g, l, u], fun x hx hy ↦ ?_⟩
  change max (l x) (min (u x) (f.val x)) = f.val x
  rw [min_eq_right (sub_le_iff_le_add.mp hx), max_eq_right (sub_le_iff_le_add.mpr hy)]

end holderCube

end TopologyByExample.Banach
