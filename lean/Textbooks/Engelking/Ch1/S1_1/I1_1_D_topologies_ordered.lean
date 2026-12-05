import Engelking.Glossary.Ch1

open Set Topology

namespace Engelking

universe u

variable {X : Type u}

/-- Engelking 1.1.D.topologies-ordered. Inclusion of the families of open sets is reflexive
on topologies on `X`. -/
theorem topologies_subset_refl (O : TopologicalSpace X) :
    ∀ U : Set X, IsOpen[O] U → IsOpen[O] U := by
  -- Inclusion of open-set families is the identity relation: nothing to do.
  intro U hU
  exact hU

/-- Engelking 1.1.D.topologies-ordered. Inclusion of the families of open sets is transitive
on topologies on `X`. -/
theorem topologies_subset_trans {O₁ O₂ O₃ : TopologicalSpace X}
    (h₁₂ : ∀ U : Set X, IsOpen[O₁] U → IsOpen[O₂] U)
    (h₂₃ : ∀ U : Set X, IsOpen[O₂] U → IsOpen[O₃] U) :
    ∀ U : Set X, IsOpen[O₁] U → IsOpen[O₃] U := by
  -- Chain the two inclusions pointwise on each open set.
  intro U hU
  exact h₂₃ U (h₁₂ U hU)

/-- Engelking 1.1.D.topologies-ordered. Inclusion of the families of open sets is antisymmetric
on topologies on `X`: mutual inclusion forces equality of the topologies. -/
theorem topologies_subset_antisymm {O₁ O₂ : TopologicalSpace X}
    (h₁₂ : ∀ U : Set X, IsOpen[O₁] U → IsOpen[O₂] U)
    (h₂₁ : ∀ U : Set X, IsOpen[O₂] U → IsOpen[O₁] U) :
    O₁ = O₂ := by
  -- Two topologies with the same open sets are equal; mutual inclusion gives that.
  apply TopologicalSpace.ext
  funext U
  exact propext ⟨h₁₂ U, h₂₁ U⟩

end Engelking
