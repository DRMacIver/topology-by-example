import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

/-- Engelking 2.3.19. A continuous one-to-one mapping `f` such that the one-element family `{f}`
separates points and closed sets is a homeomorphic embedding. -/
theorem isEmbedding_of_continuous_injective_of_familySeparatesPointsAndClosedSets
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y)
    (hf : Continuous f) (hinj : Function.Injective f)
    (hsep : FamilySeparatesPointsAndClosedSets (S := Unit) (Y := fun _ => Y)
      (fun _ : Unit => f)) :
    IsEmbedding f := by
  -- Key identity: every closed set `F` of `X` is the preimage of its image's closure.
  have key : ∀ F : Set X, IsClosed F → F = f ⁻¹' closure (f '' F) := by
    intro F hF
    ext x
    constructor
    · intro hx
      exact subset_closure (mem_image_of_mem f hx)
    · intro hx
      by_contra hxF
      obtain ⟨s, hs⟩ := hsep x F hF hxF
      exact hs hx
  refine ⟨⟨le_antisymm hf.le_induced ?_⟩, hinj⟩
  -- Every open set of `X` is the preimage of an open set of `Y`.
  refine TopologicalSpace.le_def.mpr (fun U hU => ?_)
  have hUc : IsClosed Uᶜ := hU.isClosed_compl
  have hU' : U = f ⁻¹' (closure (f '' Uᶜ))ᶜ := by
    ext x
    have hk := Set.ext_iff.mp (key Uᶜ hUc) x
    simp only [mem_compl_iff, mem_preimage] at hk ⊢
    tauto
  exact isOpen_induced_iff.mpr ⟨(closure (f '' Uᶜ))ᶜ, isClosed_closure.isOpen_compl, hU'.symm⟩

end Engelking
