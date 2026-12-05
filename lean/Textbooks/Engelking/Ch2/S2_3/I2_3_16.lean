import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_3.I2_3_15
open Set Topology
namespace Engelking

universe u

/-- Engelking 2.3.16. Separability is a `𝔠`-multiplicative property: a Cartesian product of at most
`𝔠` separable spaces is separable. -/
theorem separable_isMMultiplicative_continuum :
    IsMMultiplicative (Cardinal.continuum.{u}) Separable := by
  intro S X _ hS hX
  -- Each factor has density at most `ℵ₀`, and `|S| ≤ 𝔠 = 2^ℵ₀`, so 2.3.15 applies with `m = ℵ₀`.
  have hcard : Cardinal.mk S ≤ (2 : Cardinal.{u}) ^ Cardinal.aleph0.{u} := by
    rw [Cardinal.two_power_aleph0]
    exact hS
  exact density_pi_le_of_density_le Cardinal.aleph0 le_rfl hX hcard

end Engelking
