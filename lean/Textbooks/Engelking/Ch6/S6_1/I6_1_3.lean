import Engelking.Glossary.Ch6
import Engelking.Ch6.S6_1.I6_1_1
open Set Topology
namespace Engelking

universe u v

/-- Engelking 6.1.3. Connectedness is preserved by continuous mappings: the image of a connected subspace
under a continuous map is connected. -/
theorem isPreconnected_image_of_continuous {X : Type u} {Y : Type v} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : Continuous f) {C : Set X} (hC : IsPreconnected C) :
    IsPreconnected (f '' C) :=
  hC.image f hf.continuousOn

/-- Engelking 6.1.3. Connectedness is an invariant of continuous mappings: if the space `X` is connected
and `f : X → Y` is continuous, then the image `f(X)` is connected. -/
theorem isPreconnected_range_of_continuous {X : Type u} {Y : Type v} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : Continuous f) (hX : PreconnectedSpace X) :
    IsPreconnected (Set.range f) :=
  isPreconnected_range hf

end Engelking
