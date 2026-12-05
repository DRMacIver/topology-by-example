import Engelking.Glossary.Ch4
open Set Topology
namespace Engelking

universe u

/-- A ball is open in the metric topology: if `y` lies in `B(x, r)`, the ball of radius
`r - ρ(x, y)` about `y` stays inside `B(x, r)` by the triangle inequality. -/
private theorem openBall_isOpen_metric {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ)
    (x : X) (r : ℝ) : @IsOpen X (metricTopology ρ) (openBall ρ x r) := by
  rw [isOpen_metricTopology_iff]
  intro y hy
  have hxy : ρ x y < r := hy
  refine ⟨r - ρ x y, by linarith, fun z hz => ?_⟩
  show ρ x z < r
  have htri := hρ.1.2.2.2 x y z
  linarith

/-- Engelking 4.1.P.open-balls-base: for a metric `ρ` on `X`, the family of all open balls
`B(x, r)` with `r > 0` is a base for the topology induced by `ρ`. -/
theorem isBase_openBall_family {X : Type u} (ρ : X → X → ℝ) (hρ : IsMetric ρ) :
    @IsBase X (metricTopology ρ) {B | ∃ x : X, ∃ r : ℝ, 0 < r ∧ B = openBall ρ x r} := by
  refine ⟨?_, ?_⟩
  · rintro B ⟨x, r, -, rfl⟩
    exact openBall_isOpen_metric hρ x r
  · intro V hV _
    -- Take the balls of the family that lie inside `V`; their union is `V`.
    refine ⟨{B | (∃ x : X, ∃ r : ℝ, 0 < r ∧ B = openBall ρ x r) ∧ B ⊆ V},
      fun B (hB : (∃ x : X, ∃ r : ℝ, 0 < r ∧ B = openBall ρ x r) ∧ B ⊆ V) => hB.1, ?_⟩
    apply Subset.antisymm
    · intro y hy
      obtain ⟨r, hr, hball⟩ := (isOpen_metricTopology_iff.1 hV) y hy
      refine mem_sUnion.2 ⟨openBall ρ y r, ⟨⟨y, r, hr, rfl⟩, fun z hz => hball z hz⟩, ?_⟩
      show ρ y y < r
      rw [hρ.1.1 y]
      exact hr
    · exact sUnion_subset fun B (hB : (∃ x : X, ∃ r : ℝ, 0 < r ∧ B = openBall ρ x r) ∧ B ⊆ V) =>
        hB.2

end Engelking
