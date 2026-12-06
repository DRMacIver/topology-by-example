import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_1.I1_1_1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.3.1. A point `x` lies in the boundary `Fr A` exactly when every neighbourhood `U`
of `x` meets both `A` and its complement. -/
theorem mem_frontier_iff_forall_isNbhd_meets {X : Type u} [TopologicalSpace X] {x : X} {A : Set X} :
    x ∈ frontier A ↔ ∀ U : Set X, IsNbhd x U → U ∩ A ≠ ∅ ∧ U \ A ≠ ∅ := by
  -- The glossary already gives the neighbourhood form with `Set.Nonempty`; translate to `≠ ∅`.
  constructor
  · intro h U hU
    obtain ⟨h1, h2⟩ := mem_frontier_iff_forall_isNbhd.1 h U hU
    exact ⟨Set.ne_empty_iff_nonempty.2 h1, Set.ne_empty_iff_nonempty.2 h2⟩
  · intro h
    refine mem_frontier_iff_forall_isNbhd.2 fun U hU => ?_
    obtain ⟨h1, h2⟩ := h U hU
    exact ⟨Set.ne_empty_iff_nonempty.1 h1, Set.ne_empty_iff_nonempty.1 h2⟩

/-- Engelking 1.3.1 (the parenthetical equivalent form). For a base `B` at the point `x`, a point
`x` lies in the boundary `Fr A` exactly when every member `U` of `B` meets both `A` and its
complement. -/
theorem mem_frontier_iff_forall_isBaseAt_meets {X : Type u} [TopologicalSpace X] {x : X} {A : Set X}
    {B : Set (Set X)} (hB : IsBaseAt x B) :
    x ∈ frontier A ↔ ∀ U ∈ B, U ∩ A ≠ ∅ ∧ U \ A ≠ ∅ := by
  constructor
  · -- Every member of a base at `x` is a neighbourhood of `x`, so the first form applies.
    intro h U hU
    exact mem_frontier_iff_forall_isNbhd_meets.1 h U (hB.1 U hU)
  · -- Any neighbourhood `V` of `x` contains a base member `U`; the property for `U` passes to `V`.
    intro h
    refine mem_frontier_iff_forall_isNbhd_meets.2 fun V hV => ?_
    obtain ⟨U, hUB, -, hUV⟩ := hB.2 V hV
    obtain ⟨h1, h2⟩ := h U hUB
    have hI : U ∩ A ⊆ V ∩ A := fun y hy => ⟨hUV hy.1, hy.2⟩
    have hD : U \ A ⊆ V \ A := fun y hy => ⟨hUV hy.1, hy.2⟩
    exact ⟨Set.ne_empty_iff_nonempty.2 ((Set.ne_empty_iff_nonempty.1 h1).mono hI),
      Set.ne_empty_iff_nonempty.2 ((Set.ne_empty_iff_nonempty.1 h2).mono hD)⟩

end Engelking
