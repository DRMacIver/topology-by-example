import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.D.assoc. Composition of relations on a set is associative: for relations `A`, `B`, `C`
on `X`, the composites `(A + B) + C` and `A + (B + C)` coincide. -/
theorem relations_comp_assoc {X : Type u} (A B C : Set (X × X)) :
    SetRel.comp (SetRel.comp A B) C = SetRel.comp A (SetRel.comp B C) := by
  -- Both sides consist of the pairs `(x, w)` for which there is a chain `x ~ y ~ z ~ w`.
  exact SetRel.comp_assoc A B C

/-- Engelking 8.1.D.assoc. Composition of relations is not commutative: there exist a set `X` and
relations `A`, `B` on `X` with `A + B ≠ B + A`. -/
theorem exists_relations_comp_ne_comm :
    ∃ (X : Type u) (A B : Set (X × X)), SetRel.comp A B ≠ SetRel.comp B A := by
  -- Two points `a ≠ b`; take `A = {(a, b)}` and `B = {(b, b)}`. Then `(a, b)` lies in `A + B`
  -- but not in `B + A`, since `B` can only leave `a` through `(b, b)`, which would need `a = b`.
  refine ⟨ULift.{u} Bool, {p | p = (ULift.up false, ULift.up true)},
    {p | p = (ULift.up true, ULift.up true)}, fun h => ?_⟩
  have hmem : ((ULift.up false : ULift.{u} Bool), (ULift.up true : ULift.{u} Bool)) ∈
      SetRel.comp {p | p = (ULift.up false, ULift.up true)}
        {p | p = (ULift.up true, ULift.up true)} := ⟨ULift.up true, rfl, rfl⟩
  rw [h] at hmem
  simp [SetRel.mem_comp] at hmem

end Engelking
