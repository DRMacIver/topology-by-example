import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u v

/-- Engelking 3.4.D.finer-than-pointwise. For topological spaces `X` and `Y`, the compact-open
topology on the function space `Y^X` (the continuous maps `X → Y`) is finer than the topology of
pointwise convergence on the same set. -/
theorem finer_compactOpen_pointwiseTopology (X : Type u) (Y : Type v)
    [TopologicalSpace X] [TopologicalSpace Y] :
    Finer (ContinuousMap.compactOpen : TopologicalSpace C(X, Y)) (pointwiseTopology X Y) := by
  -- The identity from the compact-open topology to the pointwise topology is continuous:
  -- the pointwise topology is induced from the product, and each evaluation is continuous
  -- for the compact-open topology (one-point sets are compact).
  intro U hU
  have hc : @Continuous C(X, Y) C(X, Y) ContinuousMap.compactOpen (pointwiseTopology X Y) id := by
    refine continuous_induced_rng.2 ?_
    exact continuous_pi fun x => continuous_eval_const x
  exact @Continuous.isOpen_preimage C(X, Y) C(X, Y) ContinuousMap.compactOpen
    (pointwiseTopology X Y) id hc U hU

end Engelking
