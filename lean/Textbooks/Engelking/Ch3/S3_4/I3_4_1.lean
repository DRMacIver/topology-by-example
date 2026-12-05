import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_15
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.4.1. For any two spaces `X` and `Y`, the compact-open topology on `Y^X = C(X, Y)`
is proper, in the book's sense of `IsProperTopology`. -/
theorem isProperTopology_compactOpen (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    IsProperTopology (ContinuousMap.compactOpen : TopologicalSpace C(X, Y)) := by
  -- Given `f : Z × X → Y`, the book shows that `z ↦ f(z, ·)` is continuous by checking the
  -- preimage of each subbasic set `M(C, U)`; Mathlib packages this as the fact that a map into
  -- `C(X, Y)` is continuous as soon as its uncurried form is continuous.
  intro Z _ f
  exact ContinuousMap.continuous_of_continuous_uncurry _ f.continuous

end Engelking
