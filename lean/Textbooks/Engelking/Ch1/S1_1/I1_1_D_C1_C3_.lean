import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

variable {X : Type*} [TopologicalSpace X]

/-- Engelking 1.1.D.C1'-C3'.
The whole space is a closed set. -/
theorem isClosed_univ_space : IsClosed (univ : Set X) := by
  -- The complement is empty, which is open by (O1).
  exact isClosed_univ

/-- Engelking 1.1.D.C1'-C3'.
The empty set is a closed set. -/
theorem isClosed_empty_space : IsClosed (∅ : Set X) := by
  -- The complement is the whole space, which is open by (O1).
  exact isClosed_empty

/-- Engelking 1.1.D.C1'-C3'.
The union of two closed sets is closed. -/
theorem isClosed_union_of_isClosed {A B : Set X} (hA : IsClosed A) (hB : IsClosed B) :
    IsClosed (A ∪ B) := by
  -- The complement of the union is the intersection of the complements, open by (O2).
  exact hA.union hB

/-- Engelking 1.1.D.C1'-C3'.
The intersection of an indexed family of closed sets is closed. -/
theorem isClosed_iInter_of_isClosed {ι : Type*} (A : ι → Set X) (h : ∀ i, IsClosed (A i)) :
    IsClosed (⋂ i, A i) := by
  -- The complement is the union of the complements, open by (O3).
  exact isClosed_iInter h

/-- Engelking 1.1.D.C1'-C3'.
The intersection of an unindexed family of closed sets (a family of sets) is closed. -/
theorem isClosed_sInter_of_isClosed (𝓕 : Set (Set X)) (h : ∀ A ∈ 𝓕, IsClosed A) :
    IsClosed (⋂₀ 𝓕) := by
  -- By De Morgan, the complement is the union of the complements, open by (O3).
  exact isClosed_sInter h

end Engelking
