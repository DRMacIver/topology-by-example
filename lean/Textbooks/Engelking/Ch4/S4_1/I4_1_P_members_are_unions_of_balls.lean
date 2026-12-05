import Engelking.Glossary.Ch4
import Engelking.Ch1.S1_2.I1_2_3

open Set Topology

namespace Engelking

universe u

/-- Engelking 4.1.P.members-are-unions-of-balls. For a metric `ρ` on `X`, the open sets of the
metric topology form a topology on `X`: the whole space is open, and open sets are closed under
finite intersections and arbitrary unions. -/
theorem metricTopology_isTopology {X : Type u} (ρ : X → X → ℝ) (hρ : IsMetric ρ) :
    @IsOpen X (metricTopology ρ) univ ∧
    (∀ U V : Set X, @IsOpen X (metricTopology ρ) U → @IsOpen X (metricTopology ρ) V →
      @IsOpen X (metricTopology ρ) (U ∩ V)) ∧
    (∀ S : Set (Set X), (∀ U ∈ S, @IsOpen X (metricTopology ρ) U) →
      @IsOpen X (metricTopology ρ) (⋃₀ S)) := by
  -- The topology of `metricTopology ρ` is a `TopologicalSpace` structure, so the three
  -- axioms are exactly its fields. The metric axioms are not needed for this part.
  have _ := hρ
  exact ⟨(metricTopology ρ).isOpen_univ,
    fun U V hU hV => (metricTopology ρ).isOpen_inter U V hU hV,
    fun S hS => (metricTopology ρ).isOpen_sUnion S hS⟩

/-- Engelking 4.1.P.members-are-unions-of-balls. Every open set of the metric topology of a metric
`ρ` is a union of open balls of positive radius, one ball centred at each of its points. -/
theorem isUnionOfOpenBalls_of_isOpen_metricTopology {X : Type u} {ρ : X → X → ℝ}
    (hρ : IsMetric ρ) {U : Set X} (hU : @IsOpen X (metricTopology ρ) U) :
    ∃ r : X → ℝ, (∀ x ∈ U, 0 < r x) ∧ U = ⋃ x ∈ U, openBall ρ x (r x) := by
  classical
  -- Unpack openness: every point of `U` has a positive radius whose ball lies in `U`.
  have hU' := isOpen_metricTopology_iff.1 hU
  -- Choose such a radius at every point; points outside `U` get an arbitrary radius `1`.
  have hloc : ∀ x : X, ∃ s : ℝ, x ∈ U → 0 < s ∧ ∀ y, ρ x y < s → y ∈ U := by
    intro x
    by_cases hx : x ∈ U
    · obtain ⟨s, hs, h⟩ := hU' x hx
      exact ⟨s, fun _ => ⟨hs, h⟩⟩
    · exact ⟨1, fun h => absurd h hx⟩
  choose r hr using hloc
  refine ⟨r, fun x hx => (hr x hx).1, ?_⟩
  ext y
  simp only [mem_iUnion, openBall, mem_ofPred_eq, exists_prop]
  constructor
  · intro hy
    -- A point of `U` lies in its own ball, since `ρ(y, y) = 0 < r y`.
    refine ⟨y, hy, ?_⟩
    rw [hρ.1.1 y]
    exact (hr y hy).1
  · rintro ⟨x, hx, hxy⟩
    exact (hr x hx).2 y hxy

end Engelking
