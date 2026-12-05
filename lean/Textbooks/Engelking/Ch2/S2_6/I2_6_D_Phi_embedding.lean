import Engelking.Glossary.Ch2
open Set Topology
namespace Engelking

universe u

/-- The restriction map `f ↦ (f : X → Y)` from `C(X, Y)` with the topology of pointwise convergence
into the product `X → Y` is an embedding: the pointwise topology is induced by this map. -/
private theorem isEmbedding_coeFn_pointwise (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] :
    @Topology.IsEmbedding C(X, Y) (X → Y) (pointwiseTopology X Y) Pi.topologicalSpace
      (fun f : C(X, Y) => (f : X → Y)) :=
  DFunLike.coe_injective.isEmbedding_induced

/-- Engelking 2.6.D.Phi-embedding.
If `i : Y → Z` is a homeomorphic embedding (Mathlib's `Topology.IsEmbedding`), then the induced map
`Φ_i : Y^X → Z^X` is again a homeomorphic embedding, where both function spaces carry the topology
of pointwise convergence. -/
theorem isEmbedding_Phi_pointwise {X Y Z : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    (i : C(Y, Z)) (hi : Topology.IsEmbedding (i : Y → Z)) :
    @Topology.IsEmbedding C(X, Y) C(X, Z) (pointwiseTopology X Y) (pointwiseTopology X Z)
      (Phi (X := X) i) := by
  -- Pointwise, `Φ_i` is `Pi.map` of the constant family `i`, which is an embedding of product spaces.
  -- The local instances make the pointwise topologies the ones found by typeclass search.
  let _ : TopologicalSpace C(X, Y) := pointwiseTopology X Y
  let _ : TopologicalSpace C(X, Z) := pointwiseTopology X Z
  have hP : Topology.IsEmbedding (Pi.map (fun _ : X => (i : Y → Z))) :=
    Topology.IsEmbedding.piMap fun _ => hi
  have hcomp : (fun f : C(X, Z) => (f : X → Z)) ∘ Phi (X := X) i =
      Pi.map (fun _ : X => (i : Y → Z)) ∘ (fun f : C(X, Y) => (f : X → Y)) := by
    funext f
    rfl
  have hZ := isEmbedding_coeFn_pointwise X Z
  have hY := isEmbedding_coeFn_pointwise X Y
  have hgf : @Topology.IsEmbedding C(X, Y) (X → Z) (pointwiseTopology X Y) _
      ((fun f : C(X, Z) => (f : X → Z)) ∘ Phi (X := X) i) := by
    rw [hcomp]
    exact hP.comp hY
  exact (hZ.of_comp_iff (f := Phi (X := X) i)).1 hgf

end Engelking
