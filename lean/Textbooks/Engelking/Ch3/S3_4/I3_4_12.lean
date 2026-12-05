import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u v

/-- Evaluation at a point is continuous for the topology of pointwise convergence. -/
private theorem continuous_eval_pointwise_12 {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (x : X) :
    @Continuous C(X, Y) Y (pointwiseTopology X Y) _ (fun f : C(X, Y) => f x) := by
  let _ : TopologicalSpace C(X, Y) := pointwiseTopology X Y
  have h1 : Continuous (fun f : C(X, Y) => (f : X → Y)) := continuous_induced_dom
  exact (continuous_apply x).comp h1

/-- Engelking 3.4.12. For spaces `X`, `Y`, a subset `A` of `X` and a closed `B ⊂ Y`, the set
`M(A, B)` of mappings sending `A` into `B` is closed in `Y^X` with the topology of pointwise
convergence. -/
theorem isClosed_Mset_pointwiseTopology {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    (A : Set X) {B : Set Y} (hB : IsClosed B) :
    IsClosed[pointwiseTopology X Y] (Mset A B) := by
  let _ : TopologicalSpace C(X, Y) := pointwiseTopology X Y
  have e : Mset A B = ⋂ x ∈ A, (fun f : C(X, Y) => f x) ⁻¹' B := by
    ext f
    simp [mem_Mset_iff]
  rw [e]
  refine isClosed_biInter fun x _ => ?_
  exact hB.preimage (continuous_eval_pointwise_12 x)

/-- Engelking 3.4.12. For spaces `X`, `Y`, a subset `A` of `X` and a closed `B ⊂ Y`, the set
`M(A, B)` of mappings sending `A` into `B` is closed in `Y^X` with the compact-open topology.
This follows from the pointwise case, since the compact-open topology is finer. -/
theorem isClosed_Mset_compactOpen {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    (A : Set X) {B : Set Y} (hB : IsClosed B) :
    IsClosed (Mset A B) := by
  -- The identity from the compact-open topology to the pointwise topology is continuous.
  have hc : @Continuous C(X, Y) C(X, Y) ContinuousMap.compactOpen (pointwiseTopology X Y) id := by
    refine continuous_induced_rng.2 ?_
    exact continuous_pi fun x => continuous_eval_const x
  have hP := isClosed_Mset_pointwiseTopology A hB
  exact @IsClosed.preimage C(X, Y) C(X, Y) ContinuousMap.compactOpen (pointwiseTopology X Y)
    id hc _ hP

end Engelking
