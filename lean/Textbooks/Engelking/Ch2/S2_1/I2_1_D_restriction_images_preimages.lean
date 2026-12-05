import Engelking.Glossary.Ch2
open Set Topology
namespace Engelking

universe u v

/-- Engelking 2.1.D.restriction-images-preimages.
Images under the restriction `f|M : M → Y` of subsets `A ⊆ M` agree with images under `f`. -/
theorem image_domRestrict_preimage_val_eq_image
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (_hf : Continuous f) {M : Set X} {A : Set X} (hA : A ⊆ M) :
    (M.domRestrict f) '' (Subtype.val ⁻¹' A) = f '' A := by
  ext y
  constructor
  · rintro ⟨⟨x, hx⟩, hxA, rfl⟩
    exact ⟨x, hxA, rfl⟩
  · rintro ⟨x, hxA, rfl⟩
    exact ⟨⟨x, hA hxA⟩, hxA, rfl⟩

/-- Engelking 2.1.D.restriction-images-preimages.
Inverse images under the restriction `f|M : M → Y` of an arbitrary `B ⊆ Y`, pushed back into `X`,
give `M ∩ f⁻¹(B)`. -/
theorem val_image_domRestrict_preimage_eq_inter_preimage
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (_hf : Continuous f) (M : Set X) (B : Set Y) :
    Subtype.val '' ((M.domRestrict f) ⁻¹' B) = M ∩ f ⁻¹' B := by
  ext x
  constructor
  · rintro ⟨⟨y, hy⟩, hyB, rfl⟩
    exact ⟨hy, hyB⟩
  · rintro ⟨hxM, hxB⟩
    exact ⟨⟨x, hxM⟩, hxB, rfl⟩

/-- Engelking 2.1.D.restriction-images-preimages.
Images under the restriction `f|M : M → f(M)`, with codomain the subspace `f(M)`, of subsets
`A ⊆ M` agree with images under `f`. -/
theorem image_restrict_codomain_preimage_val_eq_image
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (_hf : Continuous f) {M : Set X} {A : Set X} (hA : A ⊆ M) :
    Subtype.val '' ((Set.MapsTo.restrict f M (f '' M) (Set.mapsTo_image f M)) ''
      (Subtype.val ⁻¹' A)) = f '' A := by
  ext y
  constructor
  · rintro ⟨z, ⟨⟨x, hx⟩, hxA, rfl⟩, rfl⟩
    exact ⟨x, hxA, rfl⟩
  · rintro ⟨x, hxA, rfl⟩
    exact ⟨_, ⟨⟨x, hA hxA⟩, hxA, rfl⟩, rfl⟩

/-- Engelking 2.1.D.restriction-images-preimages.
Inverse images under the restriction `f|M : M → f(M)` of a subset `B ⊆ f(M)`, pushed back into
`X`, give `M ∩ f⁻¹(B)`. -/
theorem val_image_restrict_codomain_preimage_eq_inter_preimage
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (_hf : Continuous f) {M : Set X} {B : Set Y} (_hB : B ⊆ f '' M) :
    Subtype.val '' ((Set.MapsTo.restrict f M (f '' M) (Set.mapsTo_image f M)) ⁻¹'
      (Subtype.val ⁻¹' B)) = M ∩ f ⁻¹' B := by
  ext x
  constructor
  · rintro ⟨⟨y, hy⟩, hyB, rfl⟩
    exact ⟨hy, hyB⟩
  · rintro ⟨hxM, hxB⟩
    exact ⟨⟨x, hxM⟩, hxB, rfl⟩

/-- Engelking 2.1.D.restriction-images-preimages.
Images under the restriction `f_L : f⁻¹(L) → L` of subsets `A ⊆ f⁻¹(L)` agree with images under
`f`. -/
theorem image_restrictToPreimage_preimage_val_eq_image
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (_hf : Continuous f) {L : Set Y} {A : Set X} (hA : A ⊆ f ⁻¹' L) :
    Subtype.val '' ((Set.MapsTo.restrict f (f ⁻¹' L) L (Set.mapsTo_preimage f L)) ''
      (Subtype.val ⁻¹' A)) = f '' A := by
  ext y
  constructor
  · rintro ⟨z, ⟨⟨x, hx⟩, hxA, rfl⟩, rfl⟩
    exact ⟨x, hxA, rfl⟩
  · rintro ⟨x, hxA, rfl⟩
    exact ⟨_, ⟨⟨x, hA hxA⟩, hxA, rfl⟩, rfl⟩

/-- Engelking 2.1.D.restriction-images-preimages.
Inverse images under the restriction `f_L : f⁻¹(L) → L` of subsets `B ⊆ L` give `f⁻¹(B)`. -/
theorem val_image_restrictToPreimage_preimage_eq_preimage
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (_hf : Continuous f) {L : Set Y} {B : Set Y} (hB : B ⊆ L) :
    Subtype.val '' ((Set.MapsTo.restrict f (f ⁻¹' L) L (Set.mapsTo_preimage f L)) ⁻¹'
      (Subtype.val ⁻¹' B)) = f ⁻¹' B := by
  ext x
  constructor
  · rintro ⟨⟨y, hy⟩, hyB, rfl⟩
    exact hyB
  · intro hx
    exact ⟨⟨x, hB hx⟩, hx, rfl⟩

end Engelking
