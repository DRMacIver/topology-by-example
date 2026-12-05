import Engelking.Glossary.Ch4
open Set Topology
namespace Engelking

/-- Engelking 4.2.3. The Hilbert cube `I^{ℵ₀}` (the countable power of the unit interval,
with the product topology) is metrizable. -/
theorem isMetrizable_hilbertCube : IsMetrizable HilbertCube := by
  rw [isMetrizable_iff_metrizableSpace]
  infer_instance

end Engelking
