import Engelking.Glossary.Ch4

open Set Topology

namespace Engelking

universe u

/-- Engelking 4.1.P.metric-hausdorff. A topological space whose topology is induced by a metric
on its underlying set is Hausdorff. -/
theorem t2Space_of_isMetricOn {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ}
    (hρ : IsMetricOn ρ) : T2Space X := by
  obtain ⟨⟨⟨hrefl, hnn, hsymm, htri⟩, hsep⟩, htop⟩ := hρ
  subst htop
  -- Open balls `B(a, r)` are open in the metric topology: if `ρ(a, z) < r` then the ball
  -- of radius `r - ρ(a, z)` about `z` lies inside `B(a, r)` by the triangle inequality.
  have hball : ∀ (a : X) (r : ℝ), @IsOpen X (metricTopology ρ) {z | ρ a z < r} := by
    intro a r
    rw [isOpen_metricTopology_iff]
    intro z hz
    have hz' : ρ a z < r := hz
    refine ⟨r - ρ a z, sub_pos.mpr hz', fun w hw => ?_⟩
    show ρ a w < r
    linarith [htri a z w]
  refine @T2Space.mk X (metricTopology ρ) ?_
  intro x y hxy
  -- Distinct points are at positive distance `r`.
  have hpos : 0 < ρ x y := lt_of_le_of_ne (hnn x y) (fun h => hxy (hsep x y h.symm))
  refine ⟨{z | ρ x z < ρ x y / 2}, {z | ρ y z < ρ x y / 2}, hball x _, hball y _, ?_, ?_, ?_⟩
  · show ρ x x < ρ x y / 2
    rw [hrefl x]
    linarith
  · show ρ y y < ρ x y / 2
    rw [hrefl y]
    linarith
  · rw [Set.disjoint_left]
    intro w hw1 hw2
    have h1 : ρ x w < ρ x y / 2 := hw1
    have h2 : ρ y w < ρ x y / 2 := hw2
    have h3 := htri x w y
    rw [hsymm w y] at h3
    linarith

end Engelking
