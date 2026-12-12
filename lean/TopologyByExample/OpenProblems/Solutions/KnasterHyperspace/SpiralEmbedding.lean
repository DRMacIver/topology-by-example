/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.KnasterHyperspace.CircleInSquare
public import TopologyByExample.OpenProblems.Solutions.KnasterHyperspace.Forward

/-!
# The spiral as a closed subspace of the continuum

A fixed rotation matches the phase coordinates of the abstract spiral to those of the ray
winding around the square.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open TopologyByExample Set Topology Filter Function
open scoped NNReal unitInterval
namespace TopologyByExample.OpenProblems.Solutions.Knaster54.SpiralSquare
open Winding (Phase S)
noncomputable section

/-! ### Angular coordinates -/

/-- The homeomorphism taking phases measured modulo `2π` to phases measured modulo one turn. -/
def turns : Phase ≃ₜ UnitAddCircle := AddCircle.homeomorphAddCircle _ _ (by positivity) one_ne_zero

lemma turns_coe (s : ℝ) : turns (s : Phase) = turn s := by
  rw [turns, AddCircle.homeomorphAddCircle_apply_mk]
  simp [turn, div_eq_mul_inv]

/-- Conversion from the spiral model's phase to its angle in the square. The embedding adds one
radian before converting to turns. -/
def phi (a : Phase) : UnitAddCircle := turns (a + ((1 : ℝ) : Phase))

lemma phi_cont : Continuous phi := turns.continuous.comp (continuous_id.add continuous_const)

lemma phi_real (s : ℝ) : phi (s : Phase) = turn (s + 1) := by
  change turns (((s + 1 : ℝ) : Phase)) = _
  exact turns_coe _

lemma phi_injective : Injective phi := fun _ _ h => add_right_cancel (turns.injective h)

/-! ### The inclusion of the spiral compactification -/

/-- The inclusion of the circle with a spiral into the square with a spiral. It preserves height
and uses the rotated angular coordinates in the square. -/
def fromSpiral (u : S) : X :=
  ⟨(u.val.1, circSq (phi u.val.2)), by
    rcases u.property with h | h
    · exact Or.inl h
    · apply Or.inr
      rw [h, phi_real, sub_add_cancel, circSq_turn]⟩

lemma continuous_fromSpiral : Continuous fromSpiral :=
  ((continuous_fst.comp continuous_subtypeVal).prodMk
    (continuous_circSq.comp (phi_cont.comp Winding.θc))).subtype_mk _

lemma injective_fromSpiral : Injective fromSpiral := by
  intro x y h
  apply Subtype.ext
  exact Prod.ext (congrArg (fun x : X => x.val.1) h)
    (phi_injective (circSq_injective (congrArg (fun x : X => x.val.2) h)))

lemma closedEmbedding_fromSpiral : IsClosedEmbedding fromSpiral :=
  continuous_fromSpiral.isClosedEmbedding injective_fromSpiral

lemma fromSpiral_ray (t : ℝ) (ht : 0 ≤ t) : fromSpiral (Winding.ray t ht) = ray ⟨t, ht⟩ := by
  apply Subtype.ext
  apply Prod.ext
  · exact Subtype.ext (by change (1 + t)⁻¹ = (t + 1)⁻¹; rw [add_comm])
  · change circSq (phi (t : Phase)) = circ (t + 1)
    rw [phi_real, circSq_turn]

lemma fromSpiral_edge (a : Phase) : fromSpiral (Winding.edge a) = circX (phi a) := rfl

lemma phi_surjective : Surjective phi := by
  intro u
  exact ⟨turns.symm u - ((1 : ℝ) : Phase), by simp [phi]⟩

lemma limitCircle_subset_range : limitCircle ⊆ range fromSpiral := by
  rw [← range_circX]
  rintro _ ⟨u, rfl⟩
  obtain ⟨a, rfl⟩ := phi_surjective u
  exact ⟨Winding.edge a, rfl⟩

lemma ray_subset_range : range ray ⊆ range fromSpiral := by
  rintro _ ⟨t, rfl⟩
  exact ⟨Winding.ray t t.coe_nonneg, fromSpiral_ray ..⟩

/-- The image of the parametrized compactification is precisely the spiral ray together with its
limit circle. -/
lemma range_fromSpiral : range fromSpiral = range ray ∪ limitCircle := by
  apply subset_antisymm _ (union_subset ray_subset_range limitCircle_subset_range)
  rintro _ ⟨u, rfl⟩
  rcases Winding.casesS u with ⟨a, rfl⟩ | ⟨t, ht, rfl⟩
  · exact Or.inr (range_circX ▸ mem_range_self (phi a))
  · exact Or.inl ⟨⟨t, ht⟩, (fromSpiral_ray ..).symm⟩

end
end TopologyByExample.OpenProblems.Solutions.Knaster54.SpiralSquare
