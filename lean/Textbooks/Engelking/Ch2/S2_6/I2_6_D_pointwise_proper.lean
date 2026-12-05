import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_3.I2_3_6

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.6.D.pointwise-proper. The topology of pointwise convergence on the function space
`Y^X = C(X, Y)` is proper in the sense of 2.6.D.proper. -/
theorem isProperTopology_pointwiseTopology {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] :
    IsProperTopology (pointwiseTopology X Y) := by
  intro Z _ f
  -- The pointwise topology is induced from the product `X → Y`, so a map into `C(X, Y)` is
  -- continuous exactly when its coercion to `X → Y` is, and that is checked coordinatewise.
  unfold pointwiseTopology
  rw [continuous_induced_rng]
  refine continuous_pi fun x => ?_
  -- The `x`-th coordinate of `curry f z` is `f (z, x)`, which is continuous in `z`.
  exact f.continuous.comp (continuous_id.prodMk continuous_const)

end Engelking
