import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.3.2. The interior of a set is the set minus its boundary. -/
theorem interior_eq_diff_frontier {X : Type u} [TopologicalSpace X] (A : Set X) :
    interior A = A \ frontier A := by
  rw [self_sdiff_frontier]

/-- Engelking 1.3.2. The closure of a set is the set together with its boundary. -/
theorem closure_eq_union_frontier {X : Type u} [TopologicalSpace X] (A : Set X) :
    closure A = A ∪ frontier A :=
  (closure_eq_self_union_frontier A)

/-- Engelking 1.3.2. The boundary of a union lies in the union of the boundaries. -/
theorem frontier_union_subset {X : Type u} [TopologicalSpace X] (A B : Set X) :
    frontier (A ∪ B) ⊆ frontier A ∪ frontier B := by
  intro x hx
  rcases _root_.frontier_union_subset A B hx with h | h
  · exact Or.inl h.1
  · exact Or.inr h.2

/-- Engelking 1.3.2. The boundary of an intersection is contained in the union of two pieces:
the closure of one set meeting the boundary of the other, and vice versa. -/
theorem frontier_inter_subset {X : Type u} [TopologicalSpace X] (A B : Set X) :
    frontier (A ∩ B) ⊆ (closure A ∩ frontier B) ∪ (frontier A ∩ closure B) := by
  intro x hx
  rcases _root_.frontier_inter_subset A B hx with h | h
  · exact Or.inr h
  · exact Or.inl h

/-- Engelking 1.3.2. The boundary of the complement of a set equals the boundary of the set. -/
theorem frontier_univ_diff {X : Type u} [TopologicalSpace X] (A : Set X) :
    frontier (univ \ A) = frontier A := by
  rw [← compl_eq_univ_sdiff, frontier_compl]

/-- Engelking 1.3.2. The space is covered by the interior of a set, its boundary,
and the interior of its complement. -/
theorem univ_eq_interior_union_frontier_union_interior_compl {X : Type u} [TopologicalSpace X]
    (A : Set X) :
    (univ : Set X) = interior A ∪ frontier A ∪ interior (univ \ A) := by
  rw [← compl_eq_univ_sdiff, interior_compl]
  ext x
  simp only [mem_univ, mem_union, mem_compl_iff, frontier, mem_sdiff, true_iff]
  by_cases h1 : x ∈ interior A <;> by_cases h2 : x ∈ closure A <;> tauto

/-- Engelking 1.3.2. The boundary of a closure is contained in the boundary of the set. -/
theorem frontier_closure_subset {X : Type u} [TopologicalSpace X] (A : Set X) :
    frontier (closure A) ⊆ frontier A :=
  _root_.frontier_closure_subset

/-- Engelking 1.3.2. The boundary of an interior is contained in the boundary of the set. -/
theorem frontier_interior_subset {X : Type u} [TopologicalSpace X] (A : Set X) :
    frontier (interior A) ⊆ frontier A :=
  _root_.frontier_interior_subset

/-- Engelking 1.3.2. A set is open exactly when its boundary is its closure minus the set. -/
theorem isOpen_iff_frontier_eq_closure_diff {X : Type u} [TopologicalSpace X] (A : Set X) :
    IsOpen A ↔ frontier A = closure A \ A := by
  constructor
  · intro h
    exact h.frontier_eq
  · intro h
    rw [← interior_eq_iff_isOpen, interior_eq_diff_frontier, h]
    ext x
    simp only [mem_sdiff]
    exact ⟨fun hx => hx.1, fun hx => ⟨hx, fun hc => hc.2 hx⟩⟩

/-- Engelking 1.3.2. A set is closed exactly when its boundary is the set minus its interior. -/
theorem isClosed_iff_frontier_eq_diff_interior {X : Type u} [TopologicalSpace X] (A : Set X) :
    IsClosed A ↔ frontier A = A \ interior A := by
  constructor
  · intro h
    exact h.frontier_eq
  · intro h
    rw [← closure_eq_iff_isClosed, closure_eq_self_union_frontier, h]
    ext x
    simp only [mem_union, mem_sdiff]
    constructor
    · rintro (hx | hx)
      · exact hx
      · exact hx.1
    · exact Or.inl

/-- Engelking 1.3.2. A set is both open and closed exactly when its boundary is empty. -/
theorem isClopen_iff_frontier_eq_empty {X : Type u} [TopologicalSpace X] (A : Set X) :
    IsClopen A ↔ frontier A = ∅ :=
  _root_.isClopen_iff_frontier_eq_empty

end Engelking
