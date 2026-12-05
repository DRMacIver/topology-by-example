import Engelking.Glossary.Ch6
import Engelking.Ch6.S6_2.I6_2_27
open Set Topology
namespace Engelking

universe u

/-- A discrete space is Tychonoff: the indicator of a point is a continuous function. -/
private theorem isTychonoff_of_discrete_6_2_28 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    IsTychonoff X := by
  classical
  refine ⟨inferInstance, fun x F _ hx => ?_⟩
  refine ⟨fun y => if y ∈ F then (1 : unitInterval) else 0, continuous_of_discreteTopology,
    by simp [hx], fun y hy => by simp [hy]⟩

/-- Engelking 6.2.28. For every infinite cardinal `m`, the Čech–Stone compactification of the discrete space
`D(m)` is extremally disconnected. -/
theorem isExtremallyDisconnected_stoneCech_discreteSpace (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    IsExtremallyDisconnected (StoneCech (DiscreteSpace m)) := by
  -- The result holds for every cardinal; the hypothesis `ℵ₀ ≤ m` is not needed.
  have _unused := hm
  have hT : IsTychonoff (DiscreteSpace m) := isTychonoff_of_discrete_6_2_28 (DiscreteSpace m)
  -- Every subset of a discrete space is open, so the closure of an open set is open.
  have hE : IsExtremallyDisconnected (DiscreteSpace m) := by
    rw [isExtremallyDisconnected_iff]
    exact ⟨inferInstance, fun U _ => isOpen_discrete _⟩
  exact (isExtremallyDisconnected_stoneCech_iff hT).2 hE

end Engelking
