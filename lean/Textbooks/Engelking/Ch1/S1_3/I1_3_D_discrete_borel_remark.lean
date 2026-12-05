import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.3.D.discrete-borel-remark. In a discrete space every subset is a Borel set. -/
theorem isBorel_of_discreteTopology {X : Type u} [TopologicalSpace X] [DiscreteTopology X]
    (A : Set X) : IsBorel A := by
  -- every subset is open in a discrete space, and open sets are Borel by (BS1)
  exact bsConditions_borelSets.bs1 A (isOpen_discrete A)

/-- Engelking 1.3.D.discrete-borel-remark. Borel sets need not be all subsets: there is some
topological space containing a set that is not a Borel set (see Exercise 1.3.G). -/
theorem exists_not_isBorel :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), ∃ A : Set Y, ¬ IsBorel A := by
  -- Take the two-point indiscrete space. Its only open sets are ∅ and the whole space, and the
  -- family {∅, Y} already satisfies (BS1)-(BS3), so every Borel set is ∅ or Y. The set
  -- {true} is neither.
  let I : TopologicalSpace (ULift.{u} Bool) := ⊤
  refine ⟨ULift.{u} Bool, I, {x | x.down = true}, fun h => ?_⟩
  have hS : BSConditions {U : Set (ULift.{u} Bool) | U = ∅ ∨ U = univ} := by
    refine ⟨fun U hU => ?_, fun A hA => ?_, fun A hA => ?_⟩
    · exact (TopologicalSpace.isOpen_top_iff U).1 hU
    · rcases hA with rfl | rfl <;> simp
    · by_cases hex : ∃ i, A i = univ
      · obtain ⟨i, hi⟩ := hex
        exact Or.inr (eq_univ_of_univ_subset (hi ▸ subset_iUnion A i))
      · push Not at hex
        refine Or.inl ?_
        ext x
        simp only [mem_iUnion, mem_empty_iff_false, iff_false, not_exists]
        intro i
        have := (hA i).resolve_right (hex i)
        simp [this]
  rcases borelSets_subset hS h with h' | h'
  · have hmem : (ULift.up true : ULift.{u} Bool) ∈ ({x | x.down = true} : Set (ULift.{u} Bool)) :=
      rfl
    rw [h'] at hmem
    exact hmem
  · have hmem : (ULift.up false : ULift.{u} Bool) ∈ (univ : Set (ULift.{u} Bool)) :=
      mem_univ _
    rw [← h'] at hmem
    simp at hmem

end Engelking
