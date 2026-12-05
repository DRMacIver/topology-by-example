import Engelking.Glossary.Ch1

open Set Topology

namespace Engelking

universe u v w

/-- Engelking 1.4.D.composition-closed-open. The composite of two closed mappings `f : X → Y`
and `g : Y → Z` is a closed mapping `g ∘ f : X → Z`. -/
theorem isClosedMapping_comp {X : Type u} {Y : Type v} {Z : Type w}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    {f : X → Y} {g : Y → Z} (hf : IsClosedMapping f) (hg : IsClosedMapping g) :
    IsClosedMapping (g ∘ f) := by
  -- Continuity is preserved by composition; the image of a closed set under `g ∘ f`
  -- is the image under `g` of its image under `f`, which is closed at each step.
  refine ⟨hg.1.comp hf.1, fun A hA => ?_⟩
  rw [Set.image_comp]
  exact hg.2 _ (hf.2 A hA)

/-- Engelking 1.4.D.composition-closed-open. The composite of two open mappings `f : X → Y`
and `g : Y → Z` is an open mapping `g ∘ f : X → Z`. -/
theorem isOpenMapping_comp {X : Type u} {Y : Type v} {Z : Type w}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    {f : X → Y} {g : Y → Z} (hf : IsOpenMapping f) (hg : IsOpenMapping g) :
    IsOpenMapping (g ∘ f) := by
  -- Same argument with open sets in place of closed ones.
  refine ⟨hg.1.comp hf.1, fun A hA => ?_⟩
  rw [Set.image_comp]
  exact hg.2 _ (hf.2 A hA)

end Engelking
