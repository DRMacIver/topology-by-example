import Engelking.Glossary.Ch1

open Set Topology

namespace Engelking

universe u v w

/-- Engelking 1.4.D.composition-continuous. For mappings `f : X → Y` and `g : Y → Z`, the preimage
under the composite `g ∘ f` of a set `U` is the preimage under `f` of the preimage under `g` of `U`.
This is the identity used in the book's proof. -/
theorem comp_preimage_eq_preimage_preimage {X : Type u} {Y : Type v} {Z : Type w}
    (f : X → Y) (g : Y → Z) (U : Set Z) :
    (g ∘ f) ⁻¹' U = f ⁻¹' (g ⁻¹' U) := by
  -- A point `x` lies in the left side iff `g (f x) ∈ U`, which is the right-hand condition.
  rfl

/-- Engelking 1.4.D.composition-continuous. If `f : X → Y` and `g : Y → Z` are continuous mappings
of topological spaces, then their composite `g ∘ f` is a continuous mapping of `X` to `Z`. -/
theorem continuous_comp_of_continuous {X : Type u} {Y : Type v} {Z : Type w}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    (f : X → Y) (g : Y → Z) (hf : Continuous f) (hg : Continuous g) :
    Continuous (g ∘ f) := by
  -- For open `U ⊆ Z`, `(g ∘ f)⁻¹' U = f⁻¹' (g⁻¹' U)` is open: `g⁻¹' U` is open by continuity
  -- of `g`, and its preimage under `f` is open by continuity of `f`.
  exact hg.comp hf

end Engelking
