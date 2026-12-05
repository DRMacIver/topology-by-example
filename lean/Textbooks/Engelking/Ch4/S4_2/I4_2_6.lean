import Engelking.Glossary.Ch4
open Set Topology
namespace Engelking

universe u

/-- The reverse-triangle-type bound used for the continuity of the distance. -/
private theorem abs_metric_sub_metric_le_add_aux {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ)
    (x y x' y' : X) : |ρ x y - ρ x' y'| ≤ ρ x x' + ρ y y' := by
  obtain ⟨⟨h0, hnn, hsymm, htri⟩, _⟩ := hρ
  have h1 := htri x x' y
  have h2 := htri x' y' y
  have h3 := hsymm y' y
  have h4 := htri x' x y'
  have h5 := hsymm x' x
  have h6 := htri x y y'
  rw [abs_sub_le_iff]
  constructor <;> linarith

/-- Engelking 4.2.6. For a metric space `(X, ρ)`, the distance function `(x, y) ↦ ρ(x, y)`
is continuous on the product `X × X` with values in `ℝ`. -/
theorem continuous_metric_dist_prod {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ}
    (hρ : IsMetricOn ρ) : Continuous (fun p : X × X => ρ p.1 p.2) := by
  obtain ⟨hm, hT⟩ := hρ
  subst hT
  let P : PseudoMetricSpace X := hm.1.toPseudoMetricSpace
  have hTop : P.toUniformSpace.toTopologicalSpace = metricTopology ρ :=
    (@metricTopology_dist X P).symm
  rw [← hTop]
  exact continuous_dist

/-- Engelking 4.2.6 (the inequality used in the proof). For a metric `ρ` on `X`, the difference
`|ρ(x, y) - ρ(x', y')|` is at most `ρ(x, x') + ρ(y, y')`. -/
theorem abs_metric_sub_metric_le_add {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ)
    (x y x' y' : X) : |ρ x y - ρ x' y'| ≤ ρ x x' + ρ y y' :=
  abs_metric_sub_metric_le_add_aux hρ x y x' y'

end Engelking
