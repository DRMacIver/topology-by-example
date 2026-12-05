import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.3. If the topology of a space `X` is induced by a uniformity `𝒰`, then for every
point `x` and every `V ∈ 𝒰`, the interior of the ball `B(x,V)` is a neighbourhood of `x`. -/
theorem isNbhd_interior_ballOf_of_isUniformityOnSpace {X : Type u} [TopologicalSpace X]
    (U : Set (Set (X × X))) (hU : IsUniformityOnSpace X U) (x : X) (V : Set (X × X))
    (hV : V ∈ U) : IsNbhd x (interior (ballOf x V)) := by
  obtain ⟨hU1, hU2⟩ := hU
  -- The topology of `X` is the one induced by `U`, which is the topology of Mathlib's uniform space.
  have hT : topOfUniformity U hU1 = ‹TopologicalSpace X› :=
    TopologicalSpace.ext_iff.2 fun G => ((inducedBy_topOfUniformity hU1) G).trans ((hU2) G).symm
  have hmem : V ∈ @uniformity X hU1.uniformSpace := by
    rw [IsUniformity.uniformity_eq]
    exact (hU1.mem_filter_iff).2 ⟨V, hV, subset_rfl⟩
  -- `V` is symmetric, so the ball `B(x,V)` is the Mathlib ball of `V` at `x`.
  have hsymm : SetRel.inv V = V := (hU1.diag V hV).2
  have hb : ballOf x V = SetRel.ball (SetRel.inv V) x := rfl
  rw [hsymm] at hb
  have hball' : ballOf x V ∈ @nhds X ‹TopologicalSpace X› x := by
    rw [← hT, hb]
    exact @SetRel.ball_mem_nhds X hU1.uniformSpace x V hmem
  exact ⟨isOpen_interior, mem_interior_iff_mem_nhds.2 hball'⟩

end Engelking
