import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u v

/-- Engelking 3.4.D.discrete-X. If `X` is a discrete space, then the function space `Y^X` with the
compact-open topology is homeomorphic to the product of `|X|` copies of `Y`. Here `Y^X` is
`C(X, Y)` with its default (compact-open) topology, and the product is `ι → Y` with the product
topology, where `ι` is any type of the same cardinality as `X`. -/
theorem nonempty_homeomorph_compactOpen_pi_of_discrete (X : Type u) [TopologicalSpace X]
    [DiscreteTopology X] (Y : Type v) [TopologicalSpace Y] (ι : Type u)
    (hι : Cardinal.mk ι = Cardinal.mk X) :
    Nonempty (C(X, Y) ≃ₜ (ι → Y)) := by
  -- For discrete `X`, the compact-open topology on `C(X, Y)` coincides with the topology of
  -- pointwise convergence (all compact subsets of `X` are finite), so `C(X, Y)` is homeomorphic
  -- to the function space `X → Y`; a bijection `X ≃ ι` then identifies that with `ι → Y`.
  obtain ⟨e⟩ := Cardinal.eq.1 hι
  exact ⟨ContinuousMap.homeoFnOfDiscrete.trans (Homeomorph.piCongrLeft (Y := fun _ : ι => Y) e.symm)⟩

end Engelking
