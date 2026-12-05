import Engelking.Glossary.Ch4
open Set Topology Filter TopologicalSpace
namespace Engelking

universe u

/-- Helper: the family `x ↦ min(1, ρ(f x, g x))` is bounded above by `1`. -/
private theorem minOne_bddAbove {X Y : Type u} (ρ : Y → Y → ℝ) (f g : X → Y) :
    BddAbove (Set.range fun x => minOneMetric ρ (f x) (g x)) := by
  refine ⟨1, ?_⟩
  rintro _ ⟨x, rfl⟩
  exact min_le_left _ _

/-- Helper: each term of the sup distance is bounded by the sup distance. -/
private theorem minOne_le_supMetric_minOne {X Y : Type u} (ρ : Y → Y → ℝ) (f g : X → Y) (x : X) :
    minOneMetric ρ (f x) (g x) ≤ supMetric (minOneMetric ρ) f g :=
  le_ciSup (minOne_bddAbove ρ f g) x

/-- Engelking 4.2.D.uniform-iff-rho1: for continuous mappings `fi i : X → (Y, ρ)` and a mapping `f : X → Y`,
uniform convergence of `fi` to `f` holds exactly when the sup distance `ρ̂₁(f, fi i)`, computed with the
truncated metric `ρ₁ = min(1, ρ)`, tends to `0`. -/
theorem uniformlyConvergesWrt_iff_tendsto_supMetric_minOneMetric {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] {ρ : Y → Y → ℝ} (hρ : IsMetricOn ρ)
    (fi : ℕ → C(X, Y)) (f : X → Y) :
    UniformlyConvergesWrt ρ (fun i => (fi i : X → Y)) f ↔
      Tendsto (fun i => supMetric (minOneMetric ρ) f (fi i : X → Y)) atTop (𝓝 0) := by
  obtain ⟨⟨m1, m2, m3, m4⟩, m5⟩ := isMetric_minOneMetric hρ.1
  have hnn : ∀ i, 0 ≤ supMetric (minOneMetric ρ) f (fi i : X → Y) :=
    fun i => Real.iSup_nonneg (fun x => m2 _ _)
  constructor
  · intro hU
    rw [Metric.tendsto_atTop]
    intro ε hε
    obtain ⟨k, hk⟩ := hU (ε / 2) (by linarith)
    refine ⟨k, fun i hi => ?_⟩
    have hle : supMetric (minOneMetric ρ) f (fi i : X → Y) ≤ ε / 2 :=
      Real.iSup_le (fun x => le_of_lt (lt_of_le_of_lt (min_le_right (1 : ℝ) _) (hk i hi x)))
        (by linarith)
    rw [Real.dist_eq, sub_zero, abs_of_nonneg (hnn i)]
    linarith
  · intro hT
    rw [Metric.tendsto_atTop] at hT
    intro ε hε
    obtain ⟨N, hN⟩ := hT (min ε 1) (lt_min hε one_pos)
    refine ⟨N, fun i hi x => ?_⟩
    have hx := minOne_le_supMetric_minOne ρ f (fi i : X → Y) x
    have hs := hN i hi
    rw [Real.dist_eq, sub_zero, abs_of_nonneg (hnn i)] at hs
    have hlt : minOneMetric ρ (f x) (fi i x) < min ε 1 := lt_of_le_of_lt hx hs
    rcases le_total (ρ (f x) (fi i x)) 1 with h | h
    · have heq : minOneMetric ρ (f x) (fi i x) = ρ (f x) (fi i x) := min_eq_right h
      have hmin1 : minOneMetric ρ (f x) (fi i x) < ε :=
        lt_of_lt_of_le hlt (min_le_left _ _)
      linarith
    · have heq : minOneMetric ρ (f x) (fi i x) = 1 := min_eq_left h
      have := min_le_right ε 1
      linarith

/-- Engelking 4.2.D.uniform-iff-rho1: the sup distance `ρ̂₁` with truncated metric `ρ₁ = min(1, ρ)` is a metric
on the set `Y^X = C(X, Y)` of continuous mappings. -/
theorem isMetric_supMetric_minOneMetric' {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] {ρ : Y → Y → ℝ} (hρ : IsMetricOn ρ) :
    IsMetric (fun f g : C(X, Y) => supMetric (minOneMetric ρ) (f : X → Y) (g : X → Y)) := by
  obtain ⟨⟨h1, h2, h3, h4⟩, h5⟩ := isMetric_minOneMetric hρ.1
  refine ⟨⟨fun f => ?_, fun f g => ?_, fun f g => ?_, fun f g k => ?_⟩, fun f g hfg => ?_⟩
  · show supMetric (minOneMetric ρ) (f : X → Y) (f : X → Y) = 0
    apply le_antisymm
    · exact Real.iSup_le (fun x => (h1 (f x)).le) le_rfl
    · exact Real.iSup_nonneg (fun x => h2 _ _)
  · show 0 ≤ supMetric (minOneMetric ρ) (f : X → Y) (g : X → Y)
    exact Real.iSup_nonneg (fun x => h2 _ _)
  · show supMetric (minOneMetric ρ) (f : X → Y) (g : X → Y) =
      supMetric (minOneMetric ρ) (g : X → Y) (f : X → Y)
    unfold supMetric
    exact iSup_congr fun x => h3 _ _
  · show supMetric (minOneMetric ρ) (f : X → Y) (k : X → Y) ≤
      supMetric (minOneMetric ρ) (f : X → Y) (g : X → Y) +
        supMetric (minOneMetric ρ) (g : X → Y) (k : X → Y)
    have hfg : ∀ x, minOneMetric ρ (f x) (k x) ≤
        supMetric (minOneMetric ρ) (f : X → Y) (g : X → Y) +
          supMetric (minOneMetric ρ) (g : X → Y) (k : X → Y) := fun x =>
      (h4 (f x) (g x) (k x)).trans
        (add_le_add (minOne_le_supMetric_minOne ρ (f : X → Y) (g : X → Y) x)
          (minOne_le_supMetric_minOne ρ (g : X → Y) (k : X → Y) x))
    exact Real.iSup_le hfg (add_nonneg (Real.iSup_nonneg (fun x => h2 _ _))
      (Real.iSup_nonneg (fun x => h2 _ _)))
  · have hfg' : supMetric (minOneMetric ρ) (f : X → Y) (g : X → Y) = 0 := hfg
    apply ContinuousMap.ext
    intro x
    have hle := minOne_le_supMetric_minOne ρ (f : X → Y) (g : X → Y) x
    rw [hfg'] at hle
    exact h5 _ _ (le_antisymm hle (h2 _ _))

/-- Engelking 4.2.D.uniform-iff-rho1: a sequence of continuous mappings `fi` converges to `f` in the metric
space `(Y^X, ρ̂₁)` (the topology `supTopology (minOneMetric ρ)`) exactly when the sup distances
`ρ̂₁(f, fi i)` tend to `0`. -/
theorem tendsto_supTopology_minOneMetric_iff_tendsto_supMetric {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] {ρ : Y → Y → ℝ} (hρ : IsMetricOn ρ)
    (fi : ℕ → C(X, Y)) (f : C(X, Y)) :
    @Tendsto ℕ C(X, Y) fi atTop (@nhds C(X, Y) (supTopology (minOneMetric ρ)) f) ↔
      Tendsto (fun i => supMetric (minOneMetric ρ) (f : X → Y) (fi i : X → Y)) atTop (𝓝 0) := by
  have hM := isMetric_supMetric_minOneMetric' (X := X) (Y := Y) hρ
  let _ := hM.toMetricSpace
  have hT : supTopology (minOneMetric ρ) = hM.toMetricSpace.toUniformSpace.toTopologicalSpace :=
    (IsMetric.toMetricSpace_topology hM).symm
  have hd : ∀ i, dist (fi i) f = supMetric (minOneMetric ρ) (f : X → Y) (fi i : X → Y) := fun i => by
    rw [dist_comm]
    rfl
  rw [hT]
  refine (tendsto_iff_dist_tendsto_zero).trans ?_
  simp only [hd]

end Engelking
