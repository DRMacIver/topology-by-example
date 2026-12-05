import Engelking.Glossary.Ch4
import Engelking.Ch2.S2_3.I2_3_34
import Engelking.Ch4.S4_2.I4_2_2
open Set Topology
namespace Engelking

universe u

/-- Engelking 4.2.7. In a Cartesian product of metrizable spaces, a sequence of points converges
to a point if and only if each coordinate sequence converges to the corresponding coordinate
of that point. -/
theorem tendsto_pi_nat_iff_of_metrizable {X : ℕ → Type u} [∀ i, TopologicalSpace (X i)]
    (hX : ∀ i, IsMetrizable (X i)) (x : ℕ → ∀ i, X i) (y : ∀ i, X i) :
    Filter.Tendsto x Filter.atTop (𝓝 y) ↔
      ∀ i, Filter.Tendsto (fun k => x k i) Filter.atTop (𝓝 (y i)) := by
  -- The metrizability hypotheses are not needed for this direct argument: the topology is the
  -- Tychonoff topology, in which convergence is coordinatewise (Mathlib's `tendsto_pi_nhds`).
  have _h := hX
  exact tendsto_pi_nhds

end Engelking
