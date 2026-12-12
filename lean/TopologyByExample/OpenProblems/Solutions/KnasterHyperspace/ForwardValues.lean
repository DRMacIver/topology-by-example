/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.KnasterHyperspace.Compatibility
public import TopologyByExample.OpenProblems.Solutions.KnasterHyperspace.ForwardFibers

/-!
# Coordinates on the embedded cone

For each cone parameter, compute its recovered radius, starting angle, and maximum geometric
height. These identities give the retraction onto the cone.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open TopologyByExample Set Topology Filter Function
open scoped NNReal unitInterval
namespace TopologyByExample.OpenProblems.Solutions.Knaster54.SpiralSquare
open Winding (Phase S)
noncomputable section

/-- The cone parametrization inside the hyperspace of the square with the spiral. Positive cone
heights give arcs. Cone height zero gives the entire limit circle. -/
def j (p : S × unitInterval) : Hyp X := embedHyp (Winding.forward p)

lemma jc : Continuous j := embedHyp_closed.continuous.comp Winding.forward_cont

/-- The angular projection of a member of the cone family is the arc with the prescribed initial
angle and length. -/
lemma ef (p : S × unitInterval) : P (j p) = param (Winding.arcParams p) := by
  rw [j, P_emb]
  exact Subtype.ext (Subtype.ext (Winding.projected_forward p))

lemma R_j (p : S × unitInterval) : R (j p) = p.2 := by
  apply Subtype.ext
  rw [R_of_param (ef p)]
  change 1 - (1 - (p.2 : ℝ)) = _
  ring

lemma A_j (p : S × unitInterval) (hp : p.2 ≠ 0) :
    A ⟨j p, fun e => hp ((R_j p).symm.trans e)⟩ =
      Winding.θ p.1 + ((((p.2 : ℝ)⁻¹ - 1) : ℝ) : Phase) := by
  rw [A_of_param (ef p)]
  have hpos : 0 < (p.2 : ℝ) := p.2.property.1.lt_of_ne' (fun e => hp (Subtype.ext e))
  change turns.symm (turns (Winding.θ p.1 + ((max 0 ((p.2 : ℝ)⁻¹ - 1) : ℝ) : Phase))) = _
  rw [turns.symm_apply_apply, max_eq_right (sub_nonneg.mpr ((one_le_inv₀ hpos).mpr p.2.property.2))]

/-! ### The maximal height of a cone member -/

/-- At positive cone height the maximal height of the trace occurs at its initial point. -/
lemma high_j (p : S × unitInterval) (hp : p.2 ≠ 0) :
    high (j p) = Winding.H p.1 / (1 + ((p.2 : ℝ)⁻¹ - 1) * Winding.H p.1) := by
  have hpos : 0 < (p.2 : ℝ) := p.2.property.1.lt_of_ne' (fun e => hp (Subtype.ext e))
  have he (s : unitInterval) :
      ht (fromSpiral (Winding.trace p s)) = Winding.H (Winding.trace p s) :=
    rfl
  have ht0 : (Winding.offset p.2 0 : ℝ) = (p.2 : ℝ)⁻¹ - 1 := by
    rw [Winding.offset_pos_height _ _ hpos]
    simp
  have hg : IsGreatest (ht '' (j p).val.val) (Winding.H (Winding.trace p 0)) := by
    change IsGreatest (ht '' (fromSpiral '' (Winding.forward p).val.val)) _
    rw [Winding.forward, ite_eq_right hp]
    constructor
    · exact ⟨_, ⟨_, mem_range_self 0, rfl⟩, he 0⟩
    · rintro _ ⟨_, ⟨_, ⟨s, rfl⟩, rfl⟩, rfl⟩
      exact Winding.H_trace_le_zero p s
  unfold high
  rw [hg.csSup_eq, Winding.trace, Winding.advance_H, ht0]

end
end TopologyByExample.OpenProblems.Solutions.Knaster54.SpiralSquare
