import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u v

/-- Engelking 3.4.D.evenly-continuous-continuity. Every member of an evenly continuous family
`F` of maps `X → Y` is continuous, so `F` is a subset of the continuous maps `Y^X = C(X, Y)`. -/
theorem isEvenlyContinuous_subset_range_continuousMap (X : Type u) (Y : Type v)
    [TopologicalSpace X] [TopologicalSpace Y] (F : Set (X → Y)) (hF : IsEvenlyContinuous F) :
    F ⊆ Set.range (fun g : C(X, Y) => (g : X → Y)) := by
  -- Each member of `F` is continuous by the glossary bridge, so it is the underlying map of a
  -- continuous map `X → Y`.
  intro f hf
  exact ⟨⟨f, hF.continuous hf⟩, rfl⟩

end Engelking
