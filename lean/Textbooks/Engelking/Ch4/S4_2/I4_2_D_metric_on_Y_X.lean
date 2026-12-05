import Engelking.Glossary.Ch4
import Engelking.Ch4.S4_1.I4_1_3
open Set Topology
namespace Engelking

universe u

/-- Engelking 4.2.D.metric-on-Y^X. For a metrizable space `Y` there is a single metric `ρ` inducing
the topology of `Y` such that every mapping of an arbitrary space `X` into `Y` has bounded image,
and for this same `ρ` the sup distance `ρ̂` is a metric on the set `Y^X` of continuous mappings
of `X` to `Y`. The book's "thus" is the link: boundedness of all mappings is what makes `ρ̂` a
metric, so both conclusions are about the same `ρ`. -/
theorem exists_isMetricOn_forall_isBoundedMapping_and_isMetric_supMetric {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] (hY : IsMetrizable Y) :
    ∃ ρ : Y → Y → ℝ, IsMetricOn ρ ∧ (∀ f : X → Y, IsBoundedMapping ρ f) ∧
      IsMetric (fun f g : C(X, Y) => supMetric ρ (f : X → Y) (g : X → Y)) := by
  -- Step 1 (Theorem 4.1.3): a metric `ρ₀` inducing the topology of `Y` is replaced by an
  -- equivalent metric `ρ` with `δ(Y) < 1`, so every mapping into `Y` has bounded image.
  obtain ⟨ρ₀, hρ₀⟩ := hY
  obtain ⟨ρ, hρ, hequiv, hbdd⟩ := exists_isMetric_equivalent_isBoundedByReal_one ρ₀ hρ₀.1
  have hle : ∀ x y, ρ x y ≤ 1 := by
    intro x y
    have h1 : ENNReal.ofReal (ρ x y) ≤ diam ρ univ :=
      le_iSup₂_of_le x (mem_univ x)
        (le_iSup₂_of_le (f := fun y _ => ENNReal.ofReal (ρ x y)) y (mem_univ y) le_rfl)
    exact (ENNReal.ofReal_lt_ofReal_iff'.mp (h1.trans_lt hbdd)).1.le
  have hMetOn : IsMetricOn ρ := ⟨hρ, hequiv.symm.trans hρ₀.2⟩
  have hbdd_map : ∀ f : X → Y, IsBoundedMapping ρ f := by
    intro f
    have hfin : diam ρ univ < ⊤ := hbdd.trans (ENNReal.ofReal_lt_top)
    exact lt_of_le_of_lt
      (iSup₂_le fun x _ => iSup₂_le fun y _ =>
        le_iSup₂_of_le x (mem_univ x)
          (le_iSup₂_of_le (f := fun y _ => ENNReal.ofReal (ρ x y)) y (mem_univ y) le_rfl))
      hfin
  -- Step 2: with all distances at most `1`, the sup distance on `Y^X` is a metric.
  have hbddAbove : ∀ f g : C(X, Y), BddAbove (Set.range fun x => ρ (f x) (g x)) :=
    fun f g => ⟨1, by rintro _ ⟨x, rfl⟩; exact hle _ _⟩
  have hle_sup : ∀ (f g : C(X, Y)) (x : X),
      ρ (f x) (g x) ≤ supMetric ρ (f : X → Y) (g : X → Y) := fun f g x =>
    le_ciSup (f := fun x => ρ (f x) (g x)) (hbddAbove f g) x
  have hnn_sup : ∀ f g : C(X, Y), 0 ≤ supMetric ρ (f : X → Y) (g : X → Y) := fun f g =>
    Real.iSup_nonneg fun x => hρ.1.2.1 _ _
  refine ⟨ρ, hMetOn, hbdd_map, ?_⟩
  refine ⟨⟨fun f => ?_, fun f g => hnn_sup f g, fun f g => ?_, fun f g h => ?_⟩, fun f g hfg => ?_⟩
  · show supMetric ρ (f : X → Y) (f : X → Y) = 0
    unfold supMetric
    exact le_antisymm (Real.iSup_le (fun x => (hρ.1.1 (f x)).le) le_rfl)
      (Real.iSup_nonneg fun x => hρ.1.2.1 _ _)
  · show supMetric ρ (f : X → Y) (g : X → Y) = supMetric ρ (g : X → Y) (f : X → Y)
    unfold supMetric
    congr 1
    funext x
    exact hρ.1.2.2.1 _ _
  · show supMetric ρ (f : X → Y) (h : X → Y) ≤
      supMetric ρ (f : X → Y) (g : X → Y) + supMetric ρ (g : X → Y) (h : X → Y)
    exact Real.iSup_le (fun x => (hρ.1.2.2.2 _ _ _).trans
      (add_le_add (hle_sup f g x) (hle_sup g h x)))
      (add_nonneg (hnn_sup f g) (hnn_sup g h))
  · have hfg' : supMetric ρ (f : X → Y) (g : X → Y) = 0 := hfg
    exact ContinuousMap.ext fun x => hρ.2 _ _
      (le_antisymm ((hle_sup f g x).trans hfg'.le) (hρ.1.2.1 _ _))

/-- Engelking 4.2.D.metric-on-Y^X. The sup metric `ρ̂` on `Y^X` induces a topology on `Y^X`: this
topology is the metric topology of `ρ̂` (the topology `supTopology ρ`). -/
theorem supTopology_eq_metricTopology_supMetric {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] (ρ : Y → Y → ℝ) :
    supTopology (X := X) (Y := Y) ρ =
      metricTopology (fun f g : C(X, Y) => supMetric ρ (f : X → Y) (g : X → Y)) := by
  rfl

end Engelking
