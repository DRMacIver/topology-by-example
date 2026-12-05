import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.4.D.continuous-iff-at-each-point. A mapping of spaces is continuous exactly when
it is continuous at every point of the domain, in the sense of `ContinuousAtPt`. -/
theorem mapping_continuous_iff_forall_continuousAtPt {X : Type u} {Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} :
    Continuous f ↔ ∀ x : X, ContinuousAtPt f x :=
  -- Global continuity is the pointwise condition at every point; this is the glossary bridge
  -- between `ContinuousAtPt` (open neighbourhoods) and Mathlib's `ContinuousAt`.
  Engelking.continuous_iff_forall_continuousAtPt

end Engelking
