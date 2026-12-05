import Engelking.Glossary.Ch6
import Engelking.Ch6.S6_1.I6_1_15
open Set Topology
namespace Engelking

universe u v

/-- Engelking 6.1.21. The component of a point `x` in a Cartesian product `∏ X s` is the Cartesian
product `∏ C s` of the components `C s` of the coordinates `x s` in the factors `X s`. -/
theorem connectedComponent_pi_eq_pi {S : Type u} {X : S → Type v} [∀ s, TopologicalSpace (X s)]
    (x : ∀ s, X s) :
    connectedComponent x = Set.pi univ (fun s => connectedComponent (x s)) := by
  apply Set.Subset.antisymm
  · -- The component `C` of `x` is mapped by each projection into the component of `x s`,
    -- since a continuous image of a connected set through `x` stays in one component.
    intro y hy
    rw [Set.mem_univ_pi]
    intro s
    exact (continuous_apply s).mapsTo_connectedComponent x hy
  · -- The product of the components `C s` is connected (Theorem 6.1.15) and contains `x`,
    -- so it lies in the component of `x`.
    have hconn : IsPreconnected (Set.pi univ (fun s => connectedComponent (x s))) :=
      isPreconnected_univ_pi (fun s => isPreconnected_connectedComponent)
    have hx : x ∈ Set.pi univ (fun s => connectedComponent (x s)) := by
      rw [Set.mem_univ_pi]
      intro s
      exact mem_connectedComponent
    exact hconn.subset_connectedComponent hx

end Engelking
