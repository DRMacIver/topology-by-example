import Engelking.Glossary.Ch2
open Set Topology
namespace Engelking

universe u v

/-- Engelking 2.1.4. If `f : X → Y` is a closed mapping and `L` is a subspace of `Y`, then the
restriction of `f` to `f⁻¹(L)`, viewed as a map `f⁻¹(L) → L`, is a closed mapping. -/
theorem isClosedMapping_restrict_preimage_of_isClosedMapping
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsClosedMapping f) (L : Set Y) :
    IsClosedMapping (Set.MapsTo.restrict f (f ⁻¹' L) L (Set.mapsTo_preimage f L)) := by
  refine ⟨hf.1.restrictPreimage (s := L), ?_⟩
  intro A hA
  -- Closed subsets of `f⁻¹(L)` are traces `val⁻¹' t` of closed `t ⊆ X`; their images are `L ∩ f(t)`.
  obtain ⟨t, ht, rfl⟩ := isClosed_induced_iff.1 hA
  have key : (Set.MapsTo.restrict f (f ⁻¹' L) L (Set.mapsTo_preimage f L) '' (Subtype.val ⁻¹' t))
      = Subtype.val ⁻¹' (f '' t) := by
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact ⟨x.1, hx, rfl⟩
    · rintro ⟨x, hx, hxy⟩
      have hxL : x ∈ f ⁻¹' L := by
        show f x ∈ L
        rw [hxy]
        exact y.2
      exact ⟨⟨x, hxL⟩, hx, Subtype.ext hxy⟩
  rw [key]
  exact (hf.2 t ht).preimage continuous_subtype_val

/-- Engelking 2.1.4. If `f : X → Y` is an open mapping and `L` is a subspace of `Y`, then the
restriction of `f` to `f⁻¹(L)`, viewed as a map `f⁻¹(L) → L`, is an open mapping. -/
theorem isOpenMapping_restrict_preimage_of_isOpenMapping
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsOpenMapping f) (L : Set Y) :
    IsOpenMapping (Set.MapsTo.restrict f (f ⁻¹' L) L (Set.mapsTo_preimage f L)) := by
  refine ⟨hf.1.restrictPreimage (s := L), ?_⟩
  intro A hA
  -- Open subsets of `f⁻¹(L)` are traces `val⁻¹' t` of open `t ⊆ X`; their images are `L ∩ f(t)`.
  obtain ⟨t, ht, rfl⟩ := isOpen_induced_iff.1 hA
  have key : (Set.MapsTo.restrict f (f ⁻¹' L) L (Set.mapsTo_preimage f L) '' (Subtype.val ⁻¹' t))
      = Subtype.val ⁻¹' (f '' t) := by
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact ⟨x.1, hx, rfl⟩
    · rintro ⟨x, hx, hxy⟩
      have hxL : x ∈ f ⁻¹' L := by
        show f x ∈ L
        rw [hxy]
        exact y.2
      exact ⟨⟨x, hxL⟩, hx, Subtype.ext hxy⟩
  rw [key]
  exact (hf.2 t ht).preimage continuous_subtype_val

end Engelking
