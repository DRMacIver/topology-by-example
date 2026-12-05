import Engelking.Glossary.Ch6
import Engelking.Ch6.S6_2.I6_2_22
open Set Topology
namespace Engelking

universe u v

/-- Engelking 6.2.D.nonperfect-factorization. Cited, not proved in the text: every continuous map
`f : X → Y` into a `T₁` space factors as `f = h ∘ g`, with `g` a monotone quotient mapping onto some space `Z`
and `h` a light mapping. The book obtains this by the construction of 6.2.22, which it does not prove for
general `f`. -/
def Cited.nonperfect_factorization : Prop :=
  ∀ {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y],
    T1Space Y → ∀ f : X → Y, Continuous f →
      ∃ (Z : Type u) (_ : TopologicalSpace Z) (g : X → Z) (h : Z → Y),
        IsMonotoneQuotientMapping g ∧ IsLightMapping h ∧ h ∘ g = f

/-- Engelking 6.2.D.nonperfect-factorization. Cited from Exercise 6.2.E: when a continuous map `f` is not
perfect, the space `Z = FiberComponentSpace f` from the construction of 6.2.22 need not be Hausdorff, even when
the domain and codomain are separable metrizable. -/
def Cited.nonperfect_fiber_component_not_hausdorff : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X) (Y : Type u) (_ : TopologicalSpace Y) (f : X → Y),
    TopologicalSpace.SeparableSpace X ∧ IsMetrizable X ∧
      TopologicalSpace.SeparableSpace Y ∧ IsMetrizable Y ∧
      Continuous f ∧ ¬ IsPerfectMapping f ∧ ¬ T2Space (FiberComponentSpace f)

end Engelking
