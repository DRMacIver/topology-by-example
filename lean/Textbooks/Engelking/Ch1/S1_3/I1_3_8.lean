import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_3.I1_3_7
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.3.8. A topological space satisfying the second axiom of countability is
separable, in the sense of the glossary's `Separable`. -/
theorem separable_of_secondCountable {X : Type u} [TopologicalSpace X] (h : SecondCountable X) :
    Separable X := by
  -- Unfold: we need `d(X) ≤ ℵ₀`.
  unfold Separable
  -- By 1.3.7 the density is at most the weight, and the weight is at most `ℵ₀`
  -- by the second axiom of countability.
  exact (density_le_weight X).trans h

end Engelking
