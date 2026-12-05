import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u v w

/-- Engelking 2.3.D.diagonal-mapping-images. For the diagonal `f = △_{s∈S} f_s` of a family of
maps, the image of a set `A` lies in the product of the images `f_s(A)`. -/
theorem image_diagonalMap_subset_pi_image {X : Type u} {S : Type v} {Y : S → Type w}
    (f : ∀ s, X → Y s) (A : Set X) :
    diagonalMap f '' A ⊆ Set.pi Set.univ (fun s => f s '' A) := by
  -- A point `f(x)` has coordinate `f s x = f s x` with `x ∈ A` in each factor.
  rintro _ ⟨x, hx, rfl⟩ s _
  exact ⟨x, hx, rfl⟩

/-- Engelking 2.3.D.diagonal-mapping-images. For the diagonal `f = △_{s∈S} f_s` of a family of
maps, the preimage of a product `∏_{s∈S} B_s` is the intersection of the preimages `f_s⁻¹(B_s)`. -/
theorem preimage_diagonalMap_pi {X : Type u} {S : Type v} {Y : S → Type w}
    (f : ∀ s, X → Y s) (B : ∀ s, Set (Y s)) :
    diagonalMap f ⁻¹' Set.pi Set.univ B = ⋂ s, f s ⁻¹' B s := by
  -- Membership of `f x` in the product is coordinatewise membership of `f s x`.
  ext x
  simp [diagonalMap, Set.mem_iInter]

end Engelking
