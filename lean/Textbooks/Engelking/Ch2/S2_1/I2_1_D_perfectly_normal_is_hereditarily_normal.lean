import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_1.I2_1_6
open Set Topology
namespace Engelking

universe u

/-- Engelking 2.1.D.perfectly-normal-is-hereditarily-normal.
Every perfectly normal space is hereditarily normal: each of its subspaces is normal. -/
theorem isHereditarilyNormal_of_isPerfectlyNormal (X : Type u) [TopologicalSpace X]
    (hX : IsPerfectlyNormal X) : IsHereditarilyNormal X := by
  -- Every subspace `M` of `X` is perfectly normal by 2.1.6, and a perfectly normal space
  -- is in particular normal; the first component of the definition gives normality.
  rw [isHereditarilyNormal_iff]
  intro M
  exact (isPerfectlyNormal_of_subspace (M := M) hX).1

end Engelking
