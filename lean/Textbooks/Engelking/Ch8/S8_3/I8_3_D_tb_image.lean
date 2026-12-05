import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u v

/-- Auxiliary: the image of a totally bounded uniformity under a uniformly continuous surjection is totally
bounded. Given an entourage `W`, pick `W'` from uniform continuity, take a finite `W'`-dense set `A` in the source,
and observe that its image `f '' A` is finite and `W`-dense in the target. -/
private theorem isTotallyBoundedUniform_image_aux {X : Type u} {Y : Type v}
    {U : Set (Set (X × X))} {V : Set (Set (Y × Y))} {f : X → Y}
    (hXtb : IsTotallyBoundedUniform U) (hf : IsUniformlyContinuous U V f)
    (hsurj : Set.range f = univ) :
    IsTotallyBoundedUniform V := by
  intro W hW
  obtain ⟨W', hW', hfW⟩ := hf W hW
  obtain ⟨A, hAf, hA⟩ := hXtb W' hW'
  refine ⟨f '' A, hAf.image f, fun y => ?_⟩
  have hy : y ∈ Set.range f := by
    rw [hsurj]
    exact mem_univ y
  obtain ⟨x, rfl⟩ := hy
  obtain ⟨x', hx', hxx'⟩ := hA x
  exact ⟨f x', mem_image_of_mem f hx', hfW x x' hxx'⟩

/-- Engelking 8.3.D.tb-image. If a uniformly continuous map from a totally bounded uniform space onto a uniform
space exists, then the target uniform space is totally bounded. -/
theorem isTotallyBoundedUniform_of_uniformlyContinuous_surjective {X : Type u} {Y : Type v}
    {U : Set (Set (X × X))} {V : Set (Set (Y × Y))} (hU : IsUniformity U) (hV : IsUniformity V)
    (hXtb : IsTotallyBoundedUniform U) {f : X → Y} (hf : IsUniformlyContinuous U V f)
    (hsurj : Set.range f = univ) :
    IsTotallyBoundedUniform V := by
  have _ := hU
  have _ := hV
  exact isTotallyBoundedUniform_image_aux hXtb hf hsurj

/-- Engelking 8.3.D.tb-image (in particular). Total boundedness is invariant under uniform isomorphism: two uniformly
isomorphic uniform spaces are totally bounded together. -/
theorem isTotallyBoundedUniform_iff_of_uniformlyIsomorphic {X : Type u} {Y : Type v}
    {U : Set (Set (X × X))} {V : Set (Set (Y × Y))} (hU : IsUniformity U) (hV : IsUniformity V)
    (hiso : UniformlyIsomorphic U V) :
    IsTotallyBoundedUniform U ↔ IsTotallyBoundedUniform V := by
  have _ := hU
  have _ := hV
  obtain ⟨f, g, hgl, hgr, hfc, hgc⟩ := hiso
  -- `f` is surjective since `f ∘ g = id`; `g` is surjective since `g ∘ f = id`.
  have hsurj_f : Set.range f = univ :=
    Set.eq_univ_of_forall fun y => ⟨g y, hgr y⟩
  have hsurj_g : Set.range g = univ :=
    Set.eq_univ_of_forall fun x => ⟨f x, hgl x⟩
  constructor
  · intro h
    exact isTotallyBoundedUniform_image_aux h hfc hsurj_f
  · intro h
    exact isTotallyBoundedUniform_image_aux h hgc hsurj_g

end Engelking
