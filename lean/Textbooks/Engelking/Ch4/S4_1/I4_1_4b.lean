import Engelking.Glossary.Ch4

open Set Topology

namespace Engelking

universe u

/-- A set in a pseudometric space is open iff it is a union of open balls with positive radii
(the book's "union of balls" description, here in Mathlib's `dist`). -/
private theorem isOpen_iff_exists_union_openBall_dist {X : Type u} [PseudoMetricSpace X] :
    ∀ U : Set X, IsOpen U ↔
      ∃ (B : Set X) (r : X → ℝ), (∀ x ∈ B, 0 < r x) ∧
        U = ⋃ x ∈ B, openBall (dist : X → X → ℝ) x (r x) := by
  intro U
  constructor
  · intro hU
    have key : ∀ x ∈ U, ∃ ε > 0, Metric.ball x ε ⊆ U := fun x hx => Metric.isOpen_iff.1 hU x hx
    choose! r hr hsub using key
    refine ⟨U, r, hr, ?_⟩
    ext y
    simp only [mem_iUnion, openBall, Set.mem_ofPred_eq, exists_prop]
    constructor
    · intro hy
      exact ⟨y, hy, by simp [hr y hy]⟩
    · rintro ⟨x, hx, hxy⟩
      apply hsub x hx
      rw [Metric.mem_ball, dist_comm]
      exact hxy
  · rintro ⟨B, r, _, rfl⟩
    refine isOpen_biUnion fun x _ => ?_
    have hball : openBall (dist : X → X → ℝ) x (r x) = Metric.ball x (r x) := by
      ext y
      simp [openBall, Metric.mem_ball, dist_comm]
    rw [hball]
    exact Metric.isOpen_ball

/-- Engelking 4.1.4b. The real line with the distance `|x - y|` is a metric on the set `ℝ`
that induces its topology. -/
theorem isMetricOn_real_abs : IsMetricOn (fun x y : ℝ => |x - y|) := by
  have hρ : (fun x y : ℝ => |x - y|) = (dist : ℝ → ℝ → ℝ) :=
    funext fun x => funext fun y => (Real.dist_eq x y).symm
  rw [hρ]
  exact ⟨isMetric_dist, metricTopology_dist⟩

/-- Engelking 4.1.4b. The real line is metrizable. -/
theorem isMetrizable_real : IsMetrizable ℝ := ⟨_, isMetricOn_real_abs⟩

/-- Engelking 4.1.4b. The closed unit interval with the distance `|x - y|` is a metric on the
set `I` that induces its topology. -/
theorem isMetricOn_unitInterval_abs :
    IsMetricOn (fun x y : unitInterval => |(x : ℝ) - (y : ℝ)|) := by
  have hρ : (fun x y : unitInterval => |(x : ℝ) - (y : ℝ)|) = (dist : unitInterval → unitInterval → ℝ) :=
    funext fun x => funext fun y => by rw [Subtype.dist_eq, Real.dist_eq]
  rw [hρ]
  exact ⟨isMetric_dist, metricTopology_dist⟩

/-- Engelking 4.1.4b. The closed unit interval is metrizable. -/
theorem isMetrizable_unitInterval : IsMetrizable unitInterval :=
  ⟨_, isMetricOn_unitInterval_abs⟩

/-- Engelking 4.1.4b. In the real line, a set is open exactly when it is a union of open balls
(for the distance `|x - y|`) with positive radii. -/
theorem isOpen_real_iff_exists_union_openBall :
    ∀ U : Set ℝ, IsOpen U ↔
      ∃ (B : Set ℝ) (r : ℝ → ℝ), (∀ x ∈ B, 0 < r x) ∧
        U = ⋃ x ∈ B, openBall (fun x y : ℝ => |x - y|) x (r x) := by
  have hρ : (fun x y : ℝ => |x - y|) = (dist : ℝ → ℝ → ℝ) :=
    funext fun x => funext fun y => (Real.dist_eq x y).symm
  rw [hρ]
  exact isOpen_iff_exists_union_openBall_dist

/-- Engelking 4.1.4b. In the closed unit interval, a set is open exactly when it is a union of
open balls (for the distance `|x - y|`) with positive radii. -/
theorem isOpen_unitInterval_iff_exists_union_openBall :
    ∀ U : Set unitInterval, IsOpen U ↔
      ∃ (B : Set unitInterval) (r : unitInterval → ℝ), (∀ x ∈ B, 0 < r x) ∧
        U = ⋃ x ∈ B, openBall (fun x y : unitInterval => |(x : ℝ) - (y : ℝ)|) x (r x) := by
  have hρ : (fun x y : unitInterval => |(x : ℝ) - (y : ℝ)|) = (dist : unitInterval → unitInterval → ℝ) :=
    funext fun x => funext fun y => by rw [Subtype.dist_eq, Real.dist_eq]
  rw [hρ]
  exact isOpen_iff_exists_union_openBall_dist

end Engelking
