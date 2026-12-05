import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

variable {X : Type*} [TopologicalSpace X]

/-- Engelking 1.1.D.open-iff-neighbourhoods.
A set is open exactly when each of its points has a neighbourhood lying inside the set. -/
theorem isOpen_iff_forall_mem_exists_isNbhd_subset {V : Set X} :
    IsOpen V ↔ ∀ x ∈ V, ∃ U : Set X, IsNbhd x U ∧ U ⊆ V := by
  constructor
  · -- If V is open, it is its own neighbourhood of each of its points.
    intro hV x hx
    exact ⟨V, ⟨hV, hx⟩, subset_rfl⟩
  · -- Conversely, V is the union of the chosen neighbourhoods, hence open.
    intro h
    choose! U hU hUV using h
    have hEq : V = ⋃ x ∈ V, U x := by
      apply Subset.antisymm
      · intro x hx
        exact mem_biUnion hx (hU x hx).2
      · exact iUnion₂_subset fun x hx => hUV x hx
    rw [hEq]
    exact isOpen_biUnion fun x hx => (hU x hx).1

end Engelking
