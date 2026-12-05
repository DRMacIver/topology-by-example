import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_6.I1_6_D_cluster_point_filter_characterization
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.6.D.ultrafilter-cluster-point-is-limit. Every cluster point of an ultrafilter
in a space is a limit of that ultrafilter. -/
theorem ultrafilter_cluster_point_is_limit {X : Type u} [TopologicalSpace X] (F : Set (Set X))
    (hF : IsEUltrafilter F) (x : X) (hx : IsFilterCluster F x) : IsFilterLimit F x :=
  -- The glossary bridge: a cluster point of an ultrafilter is a limit of it.
  hF.isFilterLimit_of_cluster hx

end Engelking
