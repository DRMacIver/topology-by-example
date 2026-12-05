import Engelking.Glossary.Ch4
open Set Topology
namespace Engelking

universe u

/-- Engelking 4.2.D.subspace. A subspace of a metrizable space is metrizable: for every subset `M`
of a metrizable space `X`, the subspace `M` (with the subspace topology) is metrizable. -/
theorem isMetrizable_of_subset_of_isMetrizable {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) (M : Set X) :
    IsMetrizable M :=
  isMetrizable_subset hX M

end Engelking
