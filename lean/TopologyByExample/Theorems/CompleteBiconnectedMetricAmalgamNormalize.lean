/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.TietzeExtension
public import Mathlib.Topology.MetricSpace.Completion
public import Mathlib.Topology.Connected.TotallyDisconnected

/-!
# Normalizing complete metrics at a closed discrete port set

Real-valued Tietze extension separates the countably many ports uniformly.
Adding continuous coordinate distances and truncating at one preserves
completeness and the original topology.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Function Metric Topology

namespace TopologyByExample.MetricAmalgam

/-- The same topological space with its metric truncated at one. -/
structure BoundedMetric (X : Type*) where
  /-- The underlying point. -/
  val : X

namespace BoundedMetric

variable {X : Type*}

instance [TopologicalSpace X] : TopologicalSpace (BoundedMetric X) :=
  TopologicalSpace.induced val inferInstance

/-- Truncation preserves the original topology exactly. -/
def homeomorph [TopologicalSpace X] : BoundedMetric X ≃ₜ X where
  toFun := val
  invFun := mk
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_induced_dom
  continuous_invFun := continuous_induced_rng.mpr continuous_id

/-- Truncating a distance at one preserves its triangle inequality. -/
theorem truncated_triangle [MetricSpace X] (x y z : X) :
    min 1 (dist x z) ≤ min 1 (dist x y) + min 1 (dist y z) := by
  by_cases hxy : 1 ≤ dist x y
  · rw [min_eq_left hxy]
    exact (min_le_left _ _).trans (le_add_of_nonneg_right (by positivity))
  by_cases hyz : 1 ≤ dist y z
  · rw [min_eq_left hyz]
    exact (min_le_left _ _).trans (le_add_of_nonneg_left (by positivity))
  rw [min_eq_right (le_of_not_ge hxy), min_eq_right (le_of_not_ge hyz)]
  exact (min_le_right _ _).trans (dist_triangle x y z)

instance [MetricSpace X] : MetricSpace (BoundedMetric X) := by
  letI : MetricSpace (BoundedMetric X) :=
    MetricSpace.induced (val : BoundedMetric X → X) homeomorph.injective inferInstance
  refine MetricSpace.ofDistTopology (fun x y : BoundedMetric X ↦ min 1 (dist x.val y.val))
    (by intro x; simp) (by intro x y; simp only [dist_comm])
    (fun x y z ↦ truncated_triangle x.val y.val z.val) ?_ ?_
  · intro s
    rw [Metric.isOpen_iff]
    constructor
    · intro hs x hx
      obtain ⟨r, hr, hsub⟩ := hs x hx
      refine ⟨min r (1 / 2), lt_min hr (by norm_num), fun y hy ↦ hsub ?_⟩
      rw [min_lt_iff] at hy
      rcases hy with hy | hy
      · exact False.elim (by linarith [min_le_right r (1 / 2 : ℝ)])
      · exact mem_ball'.mpr (hy.trans_le (min_le_left _ _))
    · intro hs x hx
      obtain ⟨r, hr, hsub⟩ := hs x hx
      exact ⟨r, hr, fun y hy ↦ hsub y ((min_le_right _ _).trans_lt (mem_ball'.mp hy))⟩
  · intro x y h
    have hd : dist x.val y.val = 0 := by
      rcases (min_eq_iff.mp h) with h | h
      · norm_num at h
      · exact h.1
    exact homeomorph.injective (dist_eq_zero.mp hd)

/-- Truncation changes distance to its minimum with one. -/
theorem dist_eq [MetricSpace X] (x y : BoundedMetric X) :
    dist x y = min 1 (dist x.val y.val) := rfl

/-- The identity from the original metric is nonexpanding. -/
theorem lipschitz_from [MetricSpace X] : LipschitzWith 1 (mk : X → BoundedMetric X) := by
  apply LipschitzWith.of_dist_le_mul
  intro x y
  change min 1 (dist x y) ≤ (1 : ℝ) * dist x y
  simpa only [one_mul] using min_le_right (1 : ℝ) (dist x y)

/-- The reverse identity is uniformly continuous. -/
theorem uniformContinuous_to [MetricSpace X] : UniformContinuous (val : BoundedMetric X → X) := by
  rw [Metric.uniformContinuous_iff]
  intro ε hε
  refine ⟨min ε (1 / 2), lt_min hε (by norm_num), fun x y hxy ↦ ?_⟩
  rw [dist_eq, min_lt_iff] at hxy
  rcases hxy with hxy | hxy
  · exact False.elim (by linarith [min_le_right ε (1 / 2 : ℝ)])
  · exact hxy.trans_le (min_le_left _ _)

instance [MetricSpace X] [CompleteSpace X] : CompleteSpace (BoundedMetric X) :=
  CompleteSpace.of_comp_eq_id mk val (by funext x; cases x; rfl)
    lipschitz_from.continuous uniformContinuous_to

instance [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    TotallyDisconnectedSpace (BoundedMetric X) :=
  homeomorph.isEmbedding.isTotallyDisconnected_range.mp (by
    simpa using isTotallyDisconnected_of_totallyDisconnectedSpace (Set.univ : Set X))

/-- The truncated metric has diameter at most one. -/
theorem dist_le_one [MetricSpace X] (x y : BoundedMetric X) : dist x y ≤ 1 :=
  min_le_left _ _

end BoundedMetric

/-- Adding two continuous coordinate metrics without changing the topology. -/
def EnhancedMetric {X M : Type*} [TopologicalSpace X] [TopologicalSpace M]
    (_h : C(X, ℝ)) (_g : C(X, M)) := X

namespace EnhancedMetric

variable {X M : Type*} [MetricSpace X] [MetricSpace M]
variable (h : C(X, ℝ)) (g : C(X, M))

instance : TopologicalSpace (EnhancedMetric h g) := inferInstanceAs (TopologicalSpace X)

instance : MetricSpace (EnhancedMetric h g) :=
  (isEmbedding_graph (h.continuous.prodMk g.continuous)).comapMetricSpace
    (fun x : EnhancedMetric h g ↦ (show X from x, (h x, g x)))

/-- The enhanced metric records both auxiliary coordinates. -/
theorem dist_eq (x y : EnhancedMetric h g) :
    dist x y = max (dist (show X from x) y) (max (dist (h x) (h y)) (dist (g x) (g y))) := rfl

/-- Forgetting the auxiliary coordinates is nonexpanding. -/
theorem lipschitz_to : LipschitzWith 1 (fun x : EnhancedMetric h g ↦ (show X from x)) := by
  apply LipschitzWith.of_dist_le_mul
  intro x y
  simp only [dist_eq, NNReal.coe_one, one_mul]
  exact le_max_left _ _

/-- The enhanced metric induces the original topology. -/
def homeomorph : EnhancedMetric h g ≃ₜ X := Homeomorph.refl X

instance [CompleteSpace X] : CompleteSpace (EnhancedMetric h g) :=
  CompleteSpace.of_comp_eq_id (homeomorph h g).symm (homeomorph h g) rfl
    (homeomorph h g).symm.continuous (lipschitz_to h g).uniformContinuous

instance [TotallyDisconnectedSpace X] : TotallyDisconnectedSpace (EnhancedMetric h g) :=
  inferInstanceAs (TotallyDisconnectedSpace X)

end EnhancedMetric

/-- The normalized complete metric associated with a real separating function
and a continuous carrier map. -/
abbrev NormalizedMetric {X M : Type*} [MetricSpace X] [MetricSpace M]
    (h : C(X, ℝ)) (g : C(X, M)) := BoundedMetric (EnhancedMetric h g)

/-- The normalized metric induces the original topology. -/
def normalizedHomeomorph {X M : Type*} [MetricSpace X] [MetricSpace M]
    (h : C(X, ℝ)) (g : C(X, M)) : NormalizedMetric h g ≃ₜ X :=
  BoundedMetric.homeomorph.trans (EnhancedMetric.homeomorph h g)

/-- The carrier coordinate is nonexpanding after normalization when its image
has diameter at most one. -/
theorem lipschitz_normalized_map {X M : Type*} [MetricSpace X] [MetricSpace M]
    (h : C(X, ℝ)) (g : C(X, M)) (hg : ∀ x y, dist (g x) (g y) ≤ 1) :
    LipschitzWith 1 (g ∘ normalizedHomeomorph h g) := by
  apply LipschitzWith.of_dist_le_mul
  intro x y
  change dist (g x.val) (g y.val) ≤ (1 : ℝ) *
    min 1 (max (dist (show X from x.val) y.val)
      (max (dist (h x.val) (h y.val)) (dist (g x.val) (g y.val))))
  rw [one_mul]
  exact le_min (hg _ _) ((le_max_right _ _).trans (le_max_right _ _))

/-- Real separation of the ports becomes exact unit distance after normalization. -/
theorem normalized_dist_eq_one {X M : Type*} [MetricSpace X] [MetricSpace M]
    (h : C(X, ℝ)) (g : C(X, M)) {x y : X} (hxy : 1 ≤ dist (h x) (h y)) :
    dist ((normalizedHomeomorph h g).symm x) ((normalizedHomeomorph h g).symm y) = 1 := by
  apply min_eq_left
  exact hxy.trans ((le_max_left _ _).trans (le_max_right _ _))

/-- A countable closed discrete set can be uniformly separated by one continuous
real-valued function, using Tietze extension. -/
theorem exists_separating_function {X : Type*} [TopologicalSpace X] [NormalSpace X]
    (F : Set X) [Countable F] [DiscreteTopology F] (hF : IsClosed F) :
    ∃ h : C(X, ℝ), ∀ x y : F, x ≠ y → 1 ≤ dist (h x) (h y) := by
  obtain ⟨n, hn⟩ := Countable.exists_injective_nat F
  let f : C(F, ℝ) := ⟨fun x ↦ (n x : ℝ), continuous_of_discreteTopology⟩
  obtain ⟨h, hh⟩ := f.exists_restrict_eq hF
  refine ⟨h, fun x y hxy ↦ ?_⟩
  have hx : h x = (n x : ℝ) := congrArg (fun q : C(F, ℝ) ↦ q x) hh
  have hy : h y = (n y : ℝ) := congrArg (fun q : C(F, ℝ) ↦ q y) hh
  rw [hx, hy, Real.dist_eq]
  rcases lt_or_gt_of_ne (fun h ↦ hxy (hn h)) with hlt | hlt
  · have hle : (n x : ℝ) + 1 ≤ n y := by exact_mod_cast Nat.succ_le_of_lt hlt
    linarith [neg_le_abs ((n x : ℝ) - n y)]
  · have hle : (n y : ℝ) + 1 ≤ n x := by exact_mod_cast Nat.succ_le_of_lt hlt
    linarith [le_abs_self ((n x : ℝ) - n y)]

/-- A chosen continuous real function separating the prescribed ports. -/
def separatingFunction {X : Type*} [TopologicalSpace X] [NormalSpace X]
    (F : Set X) [Countable F] [DiscreteTopology F] (hF : IsClosed F) : C(X, ℝ) :=
  (exists_separating_function F hF).choose

/-- The chosen separating function separates distinct ports by at least one. -/
theorem separatingFunction_dist {X : Type*} [TopologicalSpace X] [NormalSpace X]
    (F : Set X) [Countable F] [DiscreteTopology F] (hF : IsClosed F)
    (x y : F) (hxy : x ≠ y) :
    1 ≤ dist (separatingFunction F hF x) (separatingFunction F hF y) :=
  (exists_separating_function F hF).choose_spec x y hxy

end TopologyByExample.MetricAmalgam
