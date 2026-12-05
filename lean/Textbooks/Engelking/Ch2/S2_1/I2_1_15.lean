import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u

/-- Key identity: the image of `U` under a combination `g` is the union over `s` of the images
of `U ∩ A_s` under `f_s`. -/
private theorem image_isCombination_eq_iUnion {S : Type*} {X : Type*} {Y : Type*}
    {A : S → Set X} (hA : IsCover A) {f : ∀ s, A s → Y} {g : X → Y}
    (hg : IsCombination A f g) (U : Set X) :
    g '' U = ⋃ s, f s '' (Subtype.val ⁻¹' U) := by
  ext y
  simp only [mem_image, mem_iUnion, mem_preimage]
  constructor
  · rintro ⟨x, hxU, rfl⟩
    obtain ⟨s, hs⟩ := isCover_iff_forall_exists.1 hA x
    exact ⟨s, ⟨x, hs⟩, hxU, (hg s ⟨x, hs⟩).symm⟩
  · rintro ⟨s, ⟨x, hx⟩, hxU, rfl⟩
    exact ⟨x, hxU, hg s ⟨x, hx⟩⟩

/-- Engelking 2.1.15. Gluing open mappings: if a cover `{A_s}` of `X` carries a family of
compatible mappings `f_s : A_s → Y` that are all open, and the combination `g` of this family is
continuous, then `g` is an open mapping. -/
theorem isOpenMapping_of_isCombination_of_forall_isOpenMapping
    {S : Type*} {X : Type u} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {A : S → Set X} (hA : IsCover A) (f : ∀ s, A s → Y)
    (hcomp : AreCompatible A f) (hf : ∀ s, IsOpenMapping (f s))
    {g : X → Y} (hg : IsCombination A f g) (hgc : Continuous g) :
    IsOpenMapping g := by
  -- Compatibility is already encoded in the combination `hg`, so it is not needed here.
  have _unused := hcomp
  refine ⟨hgc, fun U hU => ?_⟩
  rw [image_isCombination_eq_iUnion hA hg U]
  exact isOpen_iUnion fun s => (hf s).2 _ (hU.preimage continuous_subtype_val)

/-- Engelking 2.1.15. Gluing closed mappings: if a cover `{A_s}` of `X` carries a family of
compatible mappings `f_s : A_s → Y` that are all closed, the family of images `{f_s(A_s)}` is
locally finite, and the combination `g` of this family is continuous, then `g` is a closed
mapping. -/
theorem isClosedMapping_of_isCombination_of_forall_isClosedMapping_locallyFinite_range
    {S : Type*} {X : Type u} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {A : S → Set X} (hA : IsCover A) (f : ∀ s, A s → Y)
    (hcomp : AreCompatible A f) (hf : ∀ s, IsClosedMapping (f s))
    (hlf : LocallyFiniteFamily (fun s => Set.range (f s)))
    {g : X → Y} (hg : IsCombination A f g) (hgc : Continuous g) :
    IsClosedMapping g := by
  -- Compatibility is already encoded in the combination `hg`, so it is not needed here.
  have _unused := hcomp
  refine ⟨hgc, fun F hF => ?_⟩
  rw [image_isCombination_eq_iUnion hA hg F]
  have hlf' : LocallyFinite (fun s => Set.range (f s)) := locallyFiniteFamily_iff.1 hlf
  have hsub : LocallyFinite (fun s => f s '' (Subtype.val ⁻¹' F)) :=
    hlf'.subset fun s => Set.image_subset_range _ _
  exact hsub.isClosed_iUnion fun s => (hf s).2 _ (hF.preimage continuous_subtype_val)

end Engelking
