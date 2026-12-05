import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_4.I1_4_1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.4.10. The density of the codomain of a continuous surjection is at most
the density of its domain. -/
theorem density_le_density_of_continuous_surjection {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (hf : Continuous f) (hsurj : Function.Surjective f) :
    density Y ≤ density X := by
  -- Take a dense set `A` of `X` with `|A| = d(X)`.
  obtain ⟨A, hA, hcard⟩ := exists_dense_mk_eq_density (X := X)
  -- The image `f '' A` is dense in `Y`: every point of `Y` is `f x` for some `x`, and `f x`
  -- lies in `f '' closure A ⊆ closure (f '' A)`.
  have hfA : Dense (f '' A) := by
    intro y
    obtain ⟨x, rfl⟩ := hsurj y
    apply image_closure_subset_closure_image hf
    exact ⟨x, hA x, rfl⟩
  -- Hence `d(Y) ≤ |f '' A| ≤ |A| = d(X)`.
  rw [← hcard]
  exact (density_le_mk hfA).trans Cardinal.mk_image_le

end Engelking
