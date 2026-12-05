import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.6.D.evaluation-composition. The evaluation mapping `Ω` of `Y^X` is the composition
of the map `id × iX` from `Y^X × X` to `Y^X × X^{(P)}`, the composition operation `Σ` from there to
`Y^{(P)}`, and the inverse of the bijection `i_Y`. Stated as `i_Y (Ω (f, x)) = Σ (f, i_X x)`,
which is the defining property of `i_Y^{-1}` applied to `Σ (id × i_X) (f, x)`. -/
theorem iPoint_evaluationMap_eq_comp {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (f : C(X, Y)) (x : X) :
    iPoint Y (evaluationMap X Y (f, x)) = f.comp (iPoint X x) := by
  -- Both sides are the constant map on `Unit` with value `f x`, so they agree pointwise.
  ext t
  rfl

end Engelking
