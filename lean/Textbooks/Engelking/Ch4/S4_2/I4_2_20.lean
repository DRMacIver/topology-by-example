import Engelking.Glossary.Ch4
import Engelking.Ch4.S4_1.I4_1_1
open Set Topology Filter
namespace Engelking

universe u

/-- Helper: unfolds the truncated distance `min(1, |a - b|)` on `ℝ`. -/
private theorem minOne_abs_def (a b : ℝ) :
    minOneMetric (fun x y : ℝ => |x - y|) a b = min 1 |a - b| :=
  rfl

/-- Helper: the truncated absolute distance on `ℝ` is bounded above by `1`. -/
private theorem minOne_abs_bddAbove {X : Type u} (f g : X → ℝ) :
    BddAbove (Set.range fun x => minOneMetric (fun x y : ℝ => |x - y|) (f x) (g x)) := by
  refine ⟨1, ?_⟩
  rintro _ ⟨x, rfl⟩
  exact min_le_left 1 |f x - g x|

/-- Engelking 4.2.20. The truncated distance `ρ(x,y) = min(1, |x - y|)` on the real line is a metric. -/
theorem isMetric_minOne_abs_sub :
    IsMetric (minOneMetric (fun x y : ℝ => |x - y|)) := by
  have h : (fun x y : ℝ => |x - y|) = (dist : ℝ → ℝ → ℝ) := by
    funext x y
    rw [Real.dist_eq]
  rw [h]
  exact isMetric_minOneMetric isMetric_dist

/-- Engelking 4.2.20. For a topological space `X`, the sup distance `ρ̂(f,g) = sup_x ρ(f x, g x)`, with
`ρ(x,y) = min(1, |x - y|)`, is a metric on `ℝ^X = C(X, ℝ)`. The supremum is written out inline (the
glossary's `supMetric` needs its codomain in the same universe as `X`, which excludes `ℝ`). -/
theorem isMetric_supMetric_minOne_abs_sub {X : Type u} [TopologicalSpace X] :
    IsMetric (fun f g : C(X, ℝ) =>
      ⨆ x : X, minOneMetric (fun x y : ℝ => |x - y|) ((f : X → ℝ) x) ((g : X → ℝ) x)) := by
  obtain ⟨⟨h1, h2, h3, h4⟩, h5⟩ := isMetric_minOne_abs_sub
  refine ⟨⟨fun f => ?_, fun f g => ?_, fun f g => ?_, fun f g k => ?_⟩, fun f g hfg => ?_⟩
  · show (⨆ x : X, minOneMetric (fun x y : ℝ => |x - y|) ((f : X → ℝ) x) ((f : X → ℝ) x)) = 0
    apply le_antisymm
    · exact Real.iSup_le (fun x => (h1 _).le) le_rfl
    · exact Real.iSup_nonneg (fun x => h2 _ _)
  · show 0 ≤ ⨆ x : X, minOneMetric (fun x y : ℝ => |x - y|) ((f : X → ℝ) x) ((g : X → ℝ) x)
    exact Real.iSup_nonneg (fun x => h2 _ _)
  · show (⨆ x : X, minOneMetric (fun x y : ℝ => |x - y|) ((f : X → ℝ) x) ((g : X → ℝ) x)) =
      ⨆ x : X, minOneMetric (fun x y : ℝ => |x - y|) ((g : X → ℝ) x) ((f : X → ℝ) x)
    exact iSup_congr fun x => h3 _ _
  · show (⨆ x : X, minOneMetric (fun x y : ℝ => |x - y|) ((f : X → ℝ) x) ((k : X → ℝ) x)) ≤
      (⨆ x : X, minOneMetric (fun x y : ℝ => |x - y|) ((f : X → ℝ) x) ((g : X → ℝ) x)) +
        ⨆ x : X, minOneMetric (fun x y : ℝ => |x - y|) ((g : X → ℝ) x) ((k : X → ℝ) x)
    have hfg : ∀ x : X, minOneMetric (fun x y : ℝ => |x - y|) ((f : X → ℝ) x) ((k : X → ℝ) x) ≤
        (⨆ x : X, minOneMetric (fun x y : ℝ => |x - y|) ((f : X → ℝ) x) ((g : X → ℝ) x)) +
          ⨆ x : X, minOneMetric (fun x y : ℝ => |x - y|) ((g : X → ℝ) x) ((k : X → ℝ) x) := fun x =>
      (h4 ((f : X → ℝ) x) ((g : X → ℝ) x) ((k : X → ℝ) x)).trans
        (add_le_add (le_ciSup (minOne_abs_bddAbove (f : X → ℝ) (g : X → ℝ)) x)
          (le_ciSup (minOne_abs_bddAbove (g : X → ℝ) (k : X → ℝ)) x))
    exact Real.iSup_le hfg (add_nonneg (Real.iSup_nonneg (fun x => h2 _ _))
      (Real.iSup_nonneg (fun x => h2 _ _)))
  · have hfg' : (⨆ x : X, minOneMetric (fun x y : ℝ => |x - y|) ((f : X → ℝ) x) ((g : X → ℝ) x)) = 0 :=
      hfg
    apply ContinuousMap.ext
    intro x
    have hle : minOneMetric (fun x y : ℝ => |x - y|) ((f : X → ℝ) x) ((g : X → ℝ) x) ≤ 0 :=
      (le_ciSup (minOne_abs_bddAbove (f : X → ℝ) (g : X → ℝ)) x).trans_eq hfg'
    exact h5 _ _ (le_antisymm hle (h2 _ _))

/-- Helper: for real functions `fi i` and a limit `g`, uniform convergence (`IsUniformLimit`) is the
convergence to `0` of the truncated sup distances `sup_x min(1, |g x - fi i x|)`. -/
private theorem isUniformLimit_iff_tendsto_supMinOne {X : Type u} (fi : ℕ → X → ℝ) (g : X → ℝ) :
    IsUniformLimit fi g ↔
      Tendsto (fun i => ⨆ x : X, minOneMetric (fun x y : ℝ => |x - y|) (g x) (fi i x)) atTop (𝓝 0) := by
  have hnn : ∀ i, 0 ≤ ⨆ x : X, minOneMetric (fun x y : ℝ => |x - y|) (g x) (fi i x) :=
    fun i => Real.iSup_nonneg (fun x => by
      rw [minOne_abs_def]
      exact le_min zero_le_one (abs_nonneg _))
  constructor
  · intro hU
    rw [Metric.tendsto_atTop]
    intro ε hε
    obtain ⟨k, hk⟩ := hU (ε / 2) (by linarith)
    refine ⟨k, fun i hi => ?_⟩
    have hle : (⨆ x : X, minOneMetric (fun x y : ℝ => |x - y|) (g x) (fi i x)) ≤ ε / 2 := by
      refine Real.iSup_le (fun x => ?_) (by linarith)
      rw [minOne_abs_def]
      exact (min_le_right _ _).trans (hk x i hi).le
    rw [Real.dist_eq, sub_zero, abs_of_nonneg (hnn i)]
    linarith
  · intro hT
    rw [Metric.tendsto_atTop] at hT
    intro ε hε
    obtain ⟨N, hN⟩ := hT (min ε 1) (lt_min hε one_pos)
    refine ⟨N, fun x i hi => ?_⟩
    have hx : minOneMetric (fun x y : ℝ => |x - y|) (g x) (fi i x) ≤
        ⨆ y : X, minOneMetric (fun x y : ℝ => |x - y|) (g y) (fi i y) :=
      le_ciSup (minOne_abs_bddAbove g (fi i)) x
    have hs := hN i hi
    rw [Real.dist_eq, sub_zero, abs_of_nonneg (hnn i)] at hs
    have hlt := lt_of_le_of_lt hx hs
    rw [minOne_abs_def] at hlt
    rcases le_total |g x - fi i x| 1 with h | h
    · rw [min_eq_right h] at hlt
      linarith [min_le_left ε 1]
    · rw [min_eq_left h] at hlt
      linarith [min_le_right ε 1]

/-- Engelking 4.2.20. For a topological space `X`, the topology of uniform convergence on `ℝ^X = C(X, ℝ)`
(`uniformTopology X`) is the topology induced by the metric `ρ̂` built from `ρ(x,y) = min(1, |x - y|)`.
The metric topology is written out as `metricTopology` of the inline sup distance, for the same universe
reason as in `isMetric_supMetric_minOne_abs_sub`. -/
theorem uniformTopology_eq_metricTopology_supMetric_minOne_abs_sub {X : Type u} [TopologicalSpace X] :
    uniformTopology X =
      metricTopology (fun f g : C(X, ℝ) =>
        ⨆ x : X, minOneMetric (fun x y : ℝ => |x - y|) ((f : X → ℝ) x) ((g : X → ℝ) x)) := by
  have hM := isMetric_supMetric_minOne_abs_sub (X := X)
  have hcl : ∀ A : Set C(X, ℝ), @closure _ (uniformTopology X) A =
      @closure _ (metricTopology (fun f g : C(X, ℝ) =>
        ⨆ x : X, minOneMetric (fun x y : ℝ => |x - y|) ((f : X → ℝ) x) ((g : X → ℝ) x))) A := by
    intro A
    ext f
    rw [closure_uniformTopology, mem_closure_metricTopology_iff_exists_seq _ hM]
    simp only [uniformClosure]
    constructor
    · rintro ⟨fi, hfi, hlim⟩
      exact ⟨fi, hfi, (isUniformLimit_iff_tendsto_supMinOne _ _).1 hlim⟩
    · rintro ⟨s, hsA, hs⟩
      exact ⟨s, hsA, (isUniformLimit_iff_tendsto_supMinOne _ _).2 hs⟩
  have hc : ∀ F : Set C(X, ℝ), @IsClosed _ (uniformTopology X) F ↔
      @IsClosed _ (metricTopology (fun f g : C(X, ℝ) =>
        ⨆ x : X, minOneMetric (fun x y : ℝ => |x - y|) ((f : X → ℝ) x) ((g : X → ℝ) x))) F := by
    intro F
    rw [← @closure_eq_iff_isClosed _ (uniformTopology X), ← @closure_eq_iff_isClosed _
      (metricTopology (fun f g : C(X, ℝ) =>
        ⨆ x : X, minOneMetric (fun x y : ℝ => |x - y|) ((f : X → ℝ) x) ((g : X → ℝ) x))), hcl F]
  ext U
  simpa using hc Uᶜ

/-- Engelking 4.2.20. For every topological space `X`, the function space `ℝ^X = C(X, ℝ)` with the
topology of uniform convergence is metrizable. -/
theorem isMetrizable_uniformTopology {X : Type u} [TopologicalSpace X] :
    @IsMetrizable C(X, ℝ) (uniformTopology X) := by
  unfold IsMetrizable IsMetricOn
  exact ⟨_, isMetric_supMetric_minOne_abs_sub,
    uniformTopology_eq_metricTopology_supMetric_minOne_abs_sub.symm⟩

end Engelking
