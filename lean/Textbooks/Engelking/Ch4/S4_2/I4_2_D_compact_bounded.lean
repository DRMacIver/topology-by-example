import Engelking.Glossary.Ch4
import Engelking.Ch3.S3_2.I3_2_9
import Engelking.Ch4.S4_2.I4_2_6
open Set Topology
namespace Engelking

universe u

/-- A set on which the metric is bounded by a constant is bounded in the sense of the book. -/
private theorem isBoundedSet_of_le_const {Y : Type u} {ρ : Y → Y → ℝ} {A : Set Y} {C : ℝ}
    (h : ∀ x ∈ A, ∀ y ∈ A, ρ x y ≤ C) : IsBoundedSet ρ A := by
  unfold IsBoundedSet diam
  exact lt_of_le_of_lt (b := ENNReal.ofReal C)
    (iSup₂_le fun x hx => iSup₂_le fun y hy => ENNReal.ofReal_le_ofReal (h x hx y hy))
    ENNReal.ofReal_lt_top

/-- For a compact `X` and continuous `f, g : X → Y`, the function `x ↦ ρ(f x, g x)` is bounded above. -/
private theorem bddAbove_dist_cont {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsCompactSpace X) {ρ : Y → Y → ℝ} (hρ : IsMetricOn ρ) (f g : C(X, Y)) :
    BddAbove (range fun x => ρ (f x) (g x)) := by
  have hc : Continuous (fun x => ρ (f x) (g x)) :=
    (continuous_metric_dist_prod hρ).comp (f.continuous.prodMk g.continuous)
  exact (isBoundedFunction_iff.1 (isBoundedFunction_of_isCompactSpace hX _ hc)).1

/-- Each value `ρ(f x, g x)` is at most the sup distance. -/
private theorem le_supMetric_cont {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsCompactSpace X) {ρ : Y → Y → ℝ} (hρ : IsMetricOn ρ) (f g : C(X, Y)) (x : X) :
    ρ (f x) (g x) ≤ supMetric ρ (f : X → Y) (g : X → Y) := by
  unfold supMetric
  exact le_ciSup (bddAbove_dist_cont hX hρ f g) x

/-- The sup distance is nonnegative. -/
private theorem supMetric_nonneg_cont {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {ρ : Y → Y → ℝ} (hρ : IsMetricOn ρ) (f g : C(X, Y)) :
    0 ≤ supMetric ρ (f : X → Y) (g : X → Y) := by
  have hm : IsMetric ρ := hρ.1
  obtain ⟨⟨_, hnn, _, _⟩, _⟩ := hm
  unfold supMetric
  exact Real.iSup_nonneg fun x => hnn _ _

/-- Engelking 4.2.D.compact-bounded. If `X` is a compact space and `ρ` is a metric on the metrizable space `Y`,
then every continuous mapping of `X` to `Y` is bounded with respect to `ρ`. -/
theorem isBoundedMapping_of_continuous_of_isCompactSpace {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (hX : IsCompactSpace X) (ρ : Y → Y → ℝ) (hρ : IsMetricOn ρ) (f : C(X, Y)) :
    IsBoundedMapping ρ (f : X → Y) := by
  have hm : IsMetric ρ := hρ.1
  obtain ⟨⟨_, _, hsymm, htri⟩, _⟩ := hm
  unfold IsBoundedMapping
  rcases isEmpty_or_nonempty X with hE | ⟨⟨x0⟩⟩
  · apply isBoundedSet_of_le_const (C := 0)
    intro a ha
    obtain ⟨y, _⟩ := ha
    exact isEmptyElim y
  · -- distance to a fixed point is continuous on the compact space, hence bounded
    have hg : Continuous (fun x => ρ (f x) (f x0)) :=
      (continuous_metric_dist_prod hρ).comp (f.continuous.prodMk continuous_const)
    obtain ⟨M, hM⟩ := (isBoundedFunction_iff.1 (isBoundedFunction_of_isCompactSpace hX _ hg)).1
    have hM' : ∀ x, ρ (f x) (f x0) ≤ M := fun x => hM (mem_range_self x)
    apply isBoundedSet_of_le_const (C := 2 * M)
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩
    calc ρ (f a) (f b) ≤ ρ (f a) (f x0) + ρ (f x0) (f b) := htri _ _ _
      _ ≤ M + M := add_le_add (hM' a) ((hsymm _ _).trans_le (hM' b))
      _ = 2 * M := by ring

/-- Engelking 4.2.D.compact-bounded. If `X` is a compact space and `ρ` is a metric on the metrizable space `Y`,
then the sup metric `ρ̂` is a metric on the whole set `Y^X` of continuous mappings. -/
theorem isMetric_supMetric_on_continuous_of_isCompactSpace {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (hX : IsCompactSpace X) (ρ : Y → Y → ℝ) (hρ : IsMetricOn ρ) :
    IsMetric (fun f g : C(X, Y) => supMetric ρ (f : X → Y) (g : X → Y)) := by
  have hm : IsMetric ρ := hρ.1
  obtain ⟨⟨h0, hnn, hsymm, htri⟩, hzero⟩ := hm
  refine ⟨⟨fun f => ?_, fun f g => supMetric_nonneg_cont hρ f g, fun f g => ?_, fun f g k => ?_⟩,
    fun f g h => ?_⟩
  · show supMetric ρ (f : X → Y) (f : X → Y) = 0
    refine le_antisymm ?_ (supMetric_nonneg_cont hρ f f)
    unfold supMetric
    exact Real.iSup_le (fun x => (h0 _).le) le_rfl
  · show supMetric ρ (f : X → Y) (g : X → Y) = supMetric ρ (g : X → Y) (f : X → Y)
    unfold supMetric
    congr 1
    funext x
    exact hsymm _ _
  · show supMetric ρ (f : X → Y) (k : X → Y) ≤
      supMetric ρ (f : X → Y) (g : X → Y) + supMetric ρ (g : X → Y) (k : X → Y)
    unfold supMetric
    refine Real.iSup_le (fun x => ?_)
      (add_nonneg (supMetric_nonneg_cont hρ f g) (supMetric_nonneg_cont hρ g k))
    exact (htri _ (g x) _).trans (add_le_add (le_supMetric_cont hX hρ f g x)
      (le_supMetric_cont hX hρ g k x))
  · have h' : supMetric ρ (f : X → Y) (g : X → Y) = 0 := h
    refine ContinuousMap.ext fun x => hzero _ _ ?_
    have hx := le_supMetric_cont hX hρ f g x
    rw [h'] at hx
    exact le_antisymm hx (hnn _ _)

/-- Engelking 4.2.D.compact-bounded. If `X` is a compact space and `ρ` is a metric on the metrizable space `Y`,
then the set `B(X,(Y,ρ))` of bounded continuous mappings is the whole set `Y^X` of continuous mappings. -/
theorem boundedContinuousMaps_eq_univ_of_isCompactSpace {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (hX : IsCompactSpace X) (ρ : Y → Y → ℝ) (hρ : IsMetricOn ρ) :
    boundedContinuousMaps (X := X) (Y := Y) ρ = univ :=
  Set.eq_univ_of_forall fun f => isBoundedMapping_of_continuous_of_isCompactSpace hX ρ hρ f

end Engelking
