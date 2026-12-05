import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.6.11. A topology `O` on the function space `C(X, Y)` is admissible exactly when the
evaluation map `(f, x) ↦ f x`, defined on the product of `(C(X, Y), O)` with `X`, is continuous. -/
theorem isAdmissibleTopology_iff_continuous_evaluationMap {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] (O : TopologicalSpace C(X, Y)) :
    IsAdmissibleTopology O ↔
      @Continuous (C(X, Y) × X) Y (@instTopologicalSpaceProd C(X, Y) X O _)
        _ (evaluationMap X Y) := by
  constructor
  · intro h
    -- Apply admissibility to the identity of `Y^X` itself: `Λ⁻¹(id)` is the evaluation map.
    exact @h C(X, Y) O id (@continuous_id C(X, Y) O)
  · intro h Z _ g hg
    -- `Λ⁻¹(g) = Ω ∘ (g × id_X)`, a composition of continuous maps.
    have hgx : @Continuous (Z × X) (C(X, Y) × X) (@instTopologicalSpaceProd Z X _ _)
        (@instTopologicalSpaceProd C(X, Y) X O _) (fun p => (g p.1, p.2)) :=
      (hg.comp continuous_fst).prodMk continuous_snd
    exact h.comp hgx

end Engelking
