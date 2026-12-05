import Engelking.Glossary.Ch6
import Engelking.Ch6.S6_2.I6_2_27
import Engelking.Ch6.S6_2.I6_2_28
open Set Topology
namespace Engelking

/-- Engelking 6.2.29. The Čech–Stone compactification `βℕ` of the discrete space of natural numbers
(`StoneCech ℕ`) is extremally disconnected. -/
theorem isExtremallyDisconnected_stoneCech_nat : IsExtremallyDisconnected (StoneCech ℕ) := by
  -- `ℕ` carries the discrete topology, so it is Tychonoff (as in 6.2.28) and extremally disconnected.
  have hT : IsTychonoff ℕ := by
    classical
    refine ⟨inferInstance, fun x F _ hx => ?_⟩
    refine ⟨fun y => if y ∈ F then (1 : unitInterval) else 0, continuous_of_discreteTopology,
      by simp [hx], fun y hy => by simp [hy]⟩
  have hE : IsExtremallyDisconnected ℕ := by
    rw [isExtremallyDisconnected_iff]
    exact ⟨inferInstance, fun U _ => isOpen_discrete _⟩
  -- By 6.2.27, `βX` is extremally disconnected iff `X` is.
  exact (isExtremallyDisconnected_stoneCech_iff hT).2 hE

end Engelking
