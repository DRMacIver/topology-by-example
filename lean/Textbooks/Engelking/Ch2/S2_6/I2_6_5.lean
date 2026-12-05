import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_3.I2_3_34
import Engelking.Ch2.S2_6.I2_6_3

open Set Topology

namespace Engelking

universe u v

/-- Engelking 2.6.5. A net of continuous maps `X → Y` converges in `Y^X` with the topology of
pointwise convergence to `f` if and only if, for every point `x` of `X`, the net of values at `x`
converges to `f x` in `Y`. -/
theorem isLimit_pointwiseTopology_iff_forall_isLimit_eval {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] (S : Net.{u, v} C(X, Y)) (f : C(X, Y)) :
    @Net.IsLimit C(X, Y) (pointwiseTopology X Y) S f ↔
      ∀ x : X, (Net.map (fun g : C(X, Y) => g x) S).IsLimit (f x) := by
  -- The topology of pointwise convergence is induced by the coercion to `X → Y`, which carries
  -- it to the product topology; so convergence of nets reduces to coordinatewise convergence.
  have hind := @Topology.IsInducing.induced C(X, Y) (X → Y) Pi.topologicalSpace
    (fun g : C(X, Y) => (g : X → Y))
  rw [@Net.isLimit_iff_tendsto C(X, Y) (pointwiseTopology X Y) S f]
  rw [@Topology.IsInducing.tendsto_nhds_iff C(X, Y) (X → Y) _ (fun g : C(X, Y) => (g : X → Y))
    (pointwiseTopology X Y) Pi.topologicalSpace _ _ _ hind, tendsto_pi_nhds]
  refine forall_congr' fun x => ?_
  rw [Net.isLimit_iff_tendsto]
  rfl

end Engelking
