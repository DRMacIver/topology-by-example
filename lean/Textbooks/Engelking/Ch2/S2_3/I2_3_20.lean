import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_3.I2_3_19

open Set Topology

namespace Engelking

/-- Engelking 2.3.20. If a family of continuous mappings separates points, then its diagonal
mapping is one-to-one. -/
theorem injective_diagonalMap_of_familySeparatesPoints {X : Type*} [TopologicalSpace X]
    {S : Type*} {Y : S → Type*} [∀ s, TopologicalSpace (Y s)] (f : ∀ s, X → Y s)
    (hf : ∀ s, Continuous (f s)) (hsep : FamilySeparatesPoints f) :
    Function.Injective (diagonalMap f) := by
  -- Point separation alone gives injectivity; continuity of the family is not needed here.
  have _unused := hf
  exact familySeparatesPoints_iff_injective.mp hsep

/-- Engelking 2.3.20. If a family of continuous mappings separates points and closed sets, then
its diagonal mapping is a homeomorphic embedding. The book's hypothesis "separates points and
closed sets" is stated here together with separation of points, which the book's
one-to-one step needs. -/
theorem isEmbedding_diagonalMap_of_familySeparatesPointsAndClosedSets {X : Type*}
    [TopologicalSpace X] {S : Type*} {Y : S → Type*} [∀ s, TopologicalSpace (Y s)]
    (f : ∀ s, X → Y s) (hf : ∀ s, Continuous (f s)) (hsep : FamilySeparatesPoints f)
    (hsepc : FamilySeparatesPointsAndClosedSets f) :
    Topology.IsEmbedding (diagonalMap f) := by
  -- The one-element family {diagonalMap f} separates points and closed sets: a coordinate
  -- projection is continuous, so it carries closures of images into closures of images.
  have hsingle : FamilySeparatesPointsAndClosedSets (S := Unit) (Y := fun _ => ∀ s, Y s)
      (fun _ : Unit => diagonalMap f) := by
    intro x F hF hxF
    obtain ⟨s, hs⟩ := hsepc x F hF hxF
    refine ⟨(), fun hmem => hs ?_⟩
    have h1 : (fun g : ∀ s, Y s => g s) '' (diagonalMap f '' F) = f s '' F := by
      rw [Set.image_image]
      rfl
    have h2 := image_closure_subset_closure_image (continuous_apply s)
      (Set.mem_image_of_mem (fun g : ∀ s, Y s => g s) hmem)
    rw [h1] at h2
    exact h2
  exact isEmbedding_of_continuous_injective_of_familySeparatesPointsAndClosedSets
    (diagonalMap f) (continuous_diagonalMap hf)
    (injective_diagonalMap_of_familySeparatesPoints f hf hsep) hsingle

/-- Engelking 2.3.20. If some member of a family of continuous mappings is a homeomorphic
embedding, then the diagonal mapping of the family is a homeomorphic embedding. -/
theorem isEmbedding_diagonalMap_of_isEmbedding_component {X : Type*} [TopologicalSpace X]
    {S : Type*} {Y : S → Type*} [∀ s, TopologicalSpace (Y s)] (f : ∀ s, X → Y s)
    (hf : ∀ s, Continuous (f s)) (s₀ : S) (hemb : Topology.IsEmbedding (f s₀)) :
    Topology.IsEmbedding (diagonalMap f) := by
  -- An embedding is injective, which gives point separation. For closed sets, closures of
  -- images under an embedding are preimages of closures, so membership in the closure of f_s0(F)
  -- forces the point into the closed set F itself.
  have hsep : FamilySeparatesPoints f := fun x y hxy =>
    ⟨s₀, fun h => hxy (hemb.injective h)⟩
  have hsepc : FamilySeparatesPointsAndClosedSets f := by
    intro x F hF hxF
    refine ⟨s₀, fun hmem => hxF ?_⟩
    have hx : x ∈ closure F := by
      rw [hemb.isInducing.closure_eq_preimage_closure_image F]
      exact hmem
    rw [hF.closure_eq] at hx
    exact hx
  exact isEmbedding_diagonalMap_of_familySeparatesPointsAndClosedSets f hf hsep hsepc

end Engelking
