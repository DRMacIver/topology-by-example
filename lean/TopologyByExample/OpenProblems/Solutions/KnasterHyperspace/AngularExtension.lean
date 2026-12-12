/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.KnasterHyperspace.SpiralEmbedding
public import TopologyByExample.OpenProblems.Solutions.KnasterHyperspace.HyperBridge
public import TopologyByExample.OpenProblems.Solutions.KnasterHyperspace.CircleArcs

/-!
# Extending the angular projection

On subcontinua of the spiral take their angular images. Send every subcontinuum containing the
limit circle to the full circle. The disk extension theorem makes these prescriptions
continuous on the entire hyperspace.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open TopologyByExample Set Topology Filter Function
open TopologyByExample.OpenProblems
open scoped NNReal unitInterval
namespace TopologyByExample.OpenProblems.Solutions.Knaster54.SpiralSquare
open Winding (Phase S)
noncomputable section

/-- The angular projection of the circle with a spiral, measured in turns before the rotation
used in the square model. -/
def angle : S → UnitAddCircle := turns ∘ Winding.θ

lemma continuous_angle : Continuous angle := turns.continuous.comp Winding.θc

/-- The full circle as an element of its hyperspace of subcontinua. -/
def full : Hyp UnitAddCircle := param (((0 : ℝ) : UnitAddCircle), 1)

lemma val_full : full.val.val = univ := param_full 0

/-- The map of hyperspaces induced by the inclusion of the circle with a spiral into the square
with a spiral. -/
def embedHyp := hypMap fromSpiral continuous_fromSpiral

lemma embedHyp_closed : IsClosedEmbedding embedHyp :=
  closedEmbedding_hypMap closedEmbedding_fromSpiral

/-! ### Extending the angular image of a subcontinuum -/

/-- Angular projection extends continuously to the entire hyperspace, with prescribed value the
full circle on every continuum containing the limit circle. The two prescriptions agree on their
intersection, and the target is homeomorphic to a closed disk. -/
theorem exists_angle_extension :
    ∃ P : Hyp X → Hyp UnitAddCircle, Continuous P ∧
    (∀ K : Hyp S, P (embedHyp K) = hypMap angle continuous_angle K) ∧
    (∀ K : Hyp X, limitCircle ⊆ K.val.val → P K = full) := by
  classical
  let _ : TietzeExtension.{0} Disk := Set.instTietzeExtensionUnitClosedBall (𝕜 := ℝ)
  let _ : TietzeExtension.{0} (Hyp UnitAddCircle) := .of_homeo circleHypDisk
  let v : C(Hyp S, Hyp UnitAddCircle) := ⟨_, continuous_hypMap continuous_angle⟩
  obtain ⟨f, hf⟩ := v.exists_extension' embedHyp_closed
  have he (K : Hyp S) : f (embedHyp K) = hypMap angle continuous_angle K := congrFun hf K
  let F := {K : Hyp X | limitCircle ⊆ K.val.val}
  have hF : IsClosed F := closed_contains _
  have compat (K : Hyp S) (hK : embedHyp K ∈ F) : hypMap angle continuous_angle K = full := by
    apply Subtype.ext
    apply Subtype.ext
    rw [val_full, eq_univ_iff_forall]
    intro a
    let p := Winding.edge (turns.symm a)
    have hp : fromSpiral p ∈ limitCircle := range_circX ▸ mem_range_self (phi (turns.symm a))
    obtain ⟨y, hy, hey⟩ := hK hp
    have eq := injective_fromSpiral hey
    exact ⟨p, eq ▸ hy, turns.apply_symm_apply a⟩
  let r : Hyp X → Hyp UnitAddCircle := fun x => if x ∈ F then full else f x
  have hrc (x) (hx : x ∈ F) : r x = full := ite_eq_left hx
  have hre (K : Hyp S) : r (embedHyp K) = hypMap angle continuous_angle K := by
    by_cases hK : embedHyp K ∈ F
    · exact (hrc _ hK).trans (compat K hK).symm
    · exact (ite_eq_right hK).trans (he K)
  have hr1 : ContinuousOn r (range embedHyp) := f.continuous.continuousOn.congr (by
    rintro _ ⟨K, rfl⟩; exact (hre K).trans (he K).symm)
  have hr2 : ContinuousOn r F := continuousOn_const.congr hrc
  let D := range embedHyp ∪ F
  have hD : ContinuousOn r D := hr1.union_of_isClosed hr2 embedHyp_closed.isClosed_range hF
  let u : C(D, Hyp UnitAddCircle) := ⟨_, hD.domRestrict⟩
  obtain ⟨g, hg⟩ := u.exists_restrict_eq (embedHyp_closed.isClosed_range.union hF)
  have hgu (K : Hyp X) (hK : K ∈ D) : g K = r K := DFunLike.congr_fun hg ⟨K, hK⟩
  exact ⟨g, g.continuous, fun K => (hgu _ (Or.inl (mem_range_self _))).trans (hre K),
    fun K hK => (hgu _ (Or.inr hK)).trans (hrc _ hK)⟩

end
end TopologyByExample.OpenProblems.Solutions.Knaster54.SpiralSquare
