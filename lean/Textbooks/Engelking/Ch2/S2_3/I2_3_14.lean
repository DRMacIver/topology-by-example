import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_3.I2_3_13

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.3.14. The property of being first-countable is `ℵ₀`-multiplicative: a
countable Cartesian product of first-countable spaces is first-countable. -/
theorem isMMultiplicative_aleph0_firstCountable :
    IsMMultiplicative.{u} Cardinal.aleph0.{u} FirstCountable := by
  intro S X _ hS hX
  exact character_pi_le_of_forall_character_le le_rfl hX hS

/-- Engelking 2.3.14. The property of being second-countable is `ℵ₀`-multiplicative: a
countable Cartesian product of second-countable spaces is second-countable. -/
theorem isMMultiplicative_aleph0_secondCountable :
    IsMMultiplicative.{u} Cardinal.aleph0.{u} SecondCountable := by
  intro S X _ hS hX
  exact weight_pi_le_of_forall_weight_le le_rfl hX hS

end Engelking
