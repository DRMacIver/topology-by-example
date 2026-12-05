import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_1.I1_1_D_O1_O3_

open Set Topology

namespace Engelking

variable {X : Type*} [TopologicalSpace X]

/-- Engelking 1.1.D.C1-C3. The whole space is a closed set. -/
theorem closed_univ_mem : IsClosed (univ : Set X) := by
  -- The complement of the whole space is empty, which is open by (O1).
  rw [← isOpen_compl_iff, compl_univ]
  exact isOpen_empty_space

/-- Engelking 1.1.D.C1-C3. The empty set is a closed set. -/
theorem closed_empty_mem : IsClosed (∅ : Set X) := by
  -- The complement of the empty set is the whole space, which is open by (O1).
  rw [← isOpen_compl_iff, compl_empty]
  exact isOpen_univ_space

/-- Engelking 1.1.D.C1-C3. The union of two closed sets is closed. -/
theorem closed_union_mem {F₁ F₂ : Set X} (h₁ : IsClosed F₁) (h₂ : IsClosed F₂) :
    IsClosed (F₁ ∪ F₂) := by
  -- The complement of the union is the intersection of the complements, open by (O2).
  rw [← isOpen_compl_iff, compl_union]
  exact isOpen_inter_of_isOpen (isOpen_compl_iff.2 h₁) (isOpen_compl_iff.2 h₂)

/-- Engelking 1.1.D.C1-C3. The intersection of any family of closed sets is closed. -/
theorem closed_sInter_mem (𝒜 : Set (Set X)) (h𝒜 : ∀ A ∈ 𝒜, IsClosed A) :
    IsClosed (⋂₀ 𝒜) := by
  -- By De Morgan, the complement of the intersection is the union of the complements,
  -- which is open by (O3) since each complement is open.
  rw [← isOpen_compl_iff, compl_sInter]
  refine isOpen_sUnion ?_
  rintro _ ⟨A, hA, rfl⟩
  exact isOpen_compl_iff.2 (h𝒜 A hA)

end Engelking
