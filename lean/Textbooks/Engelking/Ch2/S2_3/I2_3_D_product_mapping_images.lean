import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

/-- Engelking 2.3.D.product-mapping-images. The image of a Cartesian product of sets under the
product of mappings `productMap f` is the Cartesian product of the images of the factor sets. -/
theorem image_productMap_pi {S : Type*} {X Y : S → Type*} (f : ∀ s, X s → Y s)
    (A : ∀ s, Set (X s)) :
    productMap f '' Set.pi univ A = Set.pi univ (fun s => f s '' A s) := by
  ext y
  constructor
  · -- A point `{f_s(x_s)}` with each `x_s ∈ A_s` has coordinate `f_s(x_s) ∈ f_s(A_s)`.
    rintro ⟨x, hx, rfl⟩ s _
    exact ⟨x s, hx s (mem_univ s), rfl⟩
  · -- Conversely, pick a preimage coordinate for each factor (choice over `S`).
    intro hy
    choose x hxA hxy using fun s => hy s (mem_univ s)
    exact ⟨x, fun s _ => hxA s, funext hxy⟩

/-- Engelking 2.3.D.product-mapping-images. The inverse image of a Cartesian product of sets under
the product of mappings `productMap f` is the Cartesian product of the inverse images of the
factor sets. -/
theorem preimage_productMap_pi {S : Type*} {X Y : S → Type*} (f : ∀ s, X s → Y s)
    (B : ∀ s, Set (Y s)) :
    productMap f ⁻¹' Set.pi univ B = Set.pi univ (fun s => f s ⁻¹' B s) := by
  ext x
  simp only [mem_preimage, mem_univ_pi, productMap]

end Engelking
