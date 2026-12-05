import Engelking.Glossary.Ch2
import Engelking.Ch1.S1_5.I1_5_4

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.3.D.diagonal-closed. For a Hausdorff space `X` and a cardinal `m`, the diagonal of
the power `X^m`, written as the intersection over pairs of indices of the points whose coordinates at
those two indices agree, is closed in `X^m`. -/
theorem isClosed_diagonal_power {X : Type u} [TopologicalSpace X] [T2Space X] (m : Cardinal.{u}) :
    IsClosed (⋂ s' : m.out, ⋂ s'' : m.out, {z : Power X m | z s' = z s''}) := by
  -- Each coordinate projection is continuous, and the set where two of them agree is closed
  -- by 1.5.4 since X is Hausdorff. The diagonal is an intersection of such closed sets.
  refine isClosed_iInter fun s' => isClosed_iInter fun s'' => ?_
  exact isClosed_eq_set_of_continuous_of_t2Space (continuous_apply s') (continuous_apply s'')

end Engelking
