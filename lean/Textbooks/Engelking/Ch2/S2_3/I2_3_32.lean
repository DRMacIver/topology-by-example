import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_3.I2_3_D_projections_open

open Set Topology

namespace Engelking

/-- Engelking 2.3.32. If the diagonal `△_{s∈S} f_s` of a family of mappings is open, then each
mapping `f_s` of the family is open. -/
theorem isOpenMapping_of_isOpenMapping_diagonalMap {X : Type*} {S : Type*} {Y : S → Type*}
    [TopologicalSpace X] [∀ s, TopologicalSpace (Y s)] (f : ∀ s, X → Y s)
    (hf : IsOpenMapping (diagonalMap f)) :
    ∀ s, IsOpenMapping (f s) := by
  intro s
  -- `f s` is the `s`-th projection of the diagonal, `p_s ∘ △ f`. The diagonal is open by
  -- hypothesis, and each projection is open, so the composite is open.
  refine isOpenMapping_iff.2 ⟨(continuous_apply s).comp hf.1, fun A hA => ?_⟩
  have hO : IsOpen (diagonalMap f '' A) := hf.2 A hA
  have himg : f s '' A = (fun x : ∀ t, Y t => x s) '' (diagonalMap f '' A) := by
    rw [Set.image_image]
    rfl
  rw [himg]
  exact (isOpenMapping_projection s).2 _ hO

end Engelking
