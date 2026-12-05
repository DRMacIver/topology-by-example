import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.6.D.cluster-point-filter-characterization. A point `x` is a cluster point of a
filter `F` if and only if every neighbourhood of `x` meets every member of `F`. -/
theorem filter_cluster_iff_nbhd_meets_members {X : Type u} [TopologicalSpace X] (F : Set (Set X)) (_hF : IsEFilter F)
    (x : X) :
    IsFilterCluster F x ↔ ∀ U : Set X, IsNbhd x U → ∀ A ∈ F, (U ∩ A).Nonempty :=
  -- The definition of a cluster point is a closure condition; the glossary bridge turns it into
  -- the neighbourhood-meeting condition. The filter hypothesis is not needed for this direction.
  isFilterCluster_iff

/-- Engelking 1.6.D.cluster-point-filter-characterization. A point `x` is a cluster point of a
filter-base `G` if and only if every neighbourhood of `x` meets every member of `G`. -/
theorem filterBase_cluster_iff_nbhd_meets_members {X : Type u} [TopologicalSpace X] (G : Set (Set X))
    (_hG : IsEFilterBase G) (x : X) :
    IsBaseCluster G x ↔ ∀ U : Set X, IsNbhd x U → ∀ A ∈ G, (U ∩ A).Nonempty :=
  -- A cluster point of a filter-base is the same notion as for a filter, so the same bridge applies.
  isFilterCluster_iff

/-- Engelking 1.6.D.cluster-point-filter-characterization. Every cluster point of an ultrafilter
is a limit of that ultrafilter. -/
theorem ultrafilter_cluster_point_isFilterLimit {X : Type u} [TopologicalSpace X] (F : Set (Set X))
    (hF : IsEUltrafilter F) (x : X) (hx : IsFilterCluster F x) : IsFilterLimit F x :=
  -- Passing to the Mathlib ultrafilter, a cluster point is a limit: a maximal filter that meets
  -- every neighbourhood of `x` must contain every neighbourhood of `x`.
  hF.isFilterLimit_of_cluster hx

end Engelking
