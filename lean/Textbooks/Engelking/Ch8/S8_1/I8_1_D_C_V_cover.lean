import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.D.C-V-cover. For an entourage `V` of the diagonal, the family of balls
`{B(x, V)}_{x ∈ X}` (indexed by the points of `X`) covers `X`. -/
theorem ballCover_isCover_of_mem_diagEntourages {X : Type u} {V : Set (X × X)}
    (hV : V ∈ diagEntourages X) : IsCover (ballCover V) := by
  -- Every point `x` lies in its own ball `B(x, V)`, because `(x, x)` is on the diagonal
  -- and the diagonal is contained in `V`.
  have hdiag : SetRel.id ⊆ V := hV.1
  rw [isCover_iff_forall_exists]
  intro x
  refine ⟨x, ?_⟩
  exact mem_ballOf.2 (hdiag (by simp [SetRel.id]))

end Engelking
