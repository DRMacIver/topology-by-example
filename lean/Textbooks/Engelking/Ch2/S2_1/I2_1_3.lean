import Engelking.Glossary.Ch2
open Set Topology
namespace Engelking

universe u v w

/-- The image under the restriction of `g` to `f(X)` of a set `A ∩ f(X)` equals the image under
`g ∘ f` of `f⁻¹(A)`. -/
private theorem image_domRestrict_range_preimage {X : Type u} {Y : Type v} {Z : Type w}
    (f : X → Y) (g : Y → Z) (V : Set Y) :
    (range f).domRestrict g '' ((Subtype.val : range f → Y) ⁻¹' V) = (g ∘ f) '' (f ⁻¹' V) := by
  have h1 : (range f).domRestrict g '' ((Subtype.val : range f → Y) ⁻¹' V)
      = g '' (Subtype.val '' ((Subtype.val : range f → Y) ⁻¹' V)) := by
    rw [Set.image_image]
    rfl
  rw [h1, Subtype.image_preimage_coe, Set.image_comp, Set.image_preimage_eq_inter_range,
    Set.inter_comm]

/-- Engelking 2.1.3. If the composition `g ∘ f` of continuous mappings `f : X → Y` and `g : Y → Z`
is a closed mapping, then the restriction of `g` to the image `f(X)` is a closed mapping
`f(X) → Z`. -/
theorem isClosedMapping_domRestrict_range_of_comp {X : Type u} {Y : Type v} {Z : Type w}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    {f : X → Y} {g : Y → Z} (hf : Continuous f) (hg : Continuous g)
    (hgf : IsClosedMapping (g ∘ f)) :
    IsClosedMapping ((range f).domRestrict g) := by
  refine ⟨hg.comp continuous_subtype_val, ?_⟩
  intro A hA
  obtain ⟨B, hB, rfl⟩ := isClosed_induced_iff.mp hA
  rw [image_domRestrict_range_preimage]
  exact hgf.2 _ (hB.preimage hf)

/-- Engelking 2.1.3. If the composition `g ∘ f` of continuous mappings `f : X → Y` and `g : Y → Z`
is an open mapping, then the restriction of `g` to the image `f(X)` is an open mapping
`f(X) → Z`. -/
theorem isOpenMapping_domRestrict_range_of_comp {X : Type u} {Y : Type v} {Z : Type w}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    {f : X → Y} {g : Y → Z} (hf : Continuous f) (hg : Continuous g)
    (hgf : IsOpenMapping (g ∘ f)) :
    IsOpenMapping ((range f).domRestrict g) := by
  refine ⟨hg.comp continuous_subtype_val, ?_⟩
  intro A hA
  obtain ⟨B, hB, rfl⟩ := isOpen_induced_iff.mp hA
  rw [image_domRestrict_range_preimage]
  exact hgf.2 _ (hB.preimage hf)

end Engelking
