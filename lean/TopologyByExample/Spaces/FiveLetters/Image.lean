/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiveLetters.Routes

/-!
# The permutations realised by based loops

The path out to a core preserves the sheet label and the circular path
changes it by the prescribed permutation. Returning along the same
route leaves the new label unchanged. Two cores of the first page
therefore supply the two permutations needed for three-fold transitivity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Equiv Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.FiveLetters

open CWOctagon CWOctagon.Bridge

variable (b : Bool) (i : Fin 3)

/-- Once around the indicated core, with positive orientation. -/
def around : Path (outerPoint b i) (outerPoint b i) where
  toFun t := Pages.endMap id b (Spine.core (mult b) i (wrap t.val))
  continuous_toFun := by fun_prop
  source' := by simp [outerPoint]
  target' := by simp [outerPoint]

theorem around_sheet (s : Letter) :
    house_covering.monodromy (.mk (around b i)) (outerLift b i s) =
      outerLift b i (corePerm b i s) := by
  let g := corePerm b i
  let F : C(I, House) := (intoHouse b).comp ((coreAt b i).comp
    ((Circle.walk g s).comp ⟨Subtype.val, continuous_subtypeVal⟩))
  have he : houseProj ∘ F = around b i := by
    funext t
    change Pages.endMap id b (Spine.core (mult b) i (Circle.proj g
      (Circle.walk g s t.val))) = _
    rw [Circle.proj_walk]
    rfl
  have hz : F 0 = (outerLift b i s).val := by
    change intoHouse b (coreAt b i (Circle.walk g s 0)) = _
    rw [Circle.walk_zero]
    rfl
  refine Subtype.ext ((house_covering.monodromy_eq_apply_one he hz).trans ?_)
  change intoHouse b (coreAt b i (Circle.walk g s 1)) = _
  rw [Circle.walk_one]
  rfl

/-- Move from the chosen basepoint to the core, travel once around and return. -/
def circuit : FundamentalGroup Double origin :=
  FundamentalGroup.fromPath (((route b i).trans (.mk (around b i))).trans (route b i).symm)

theorem circuit_image : representation (circuit b i) = corePerm b i := by
  apply Equiv.ext
  intro s
  apply above_bijective.1
  rw [representation_apply]
  change house_covering.monodromy
    (((route b i).trans (.mk (around b i))).trans (route b i).symm) (above s) = _
  rw [IsCoveringMap.monodromy_trans_apply, IsCoveringMap.monodromy_trans_apply,
    route_sheet, around_sheet, ← route_sheet, ← IsCoveringMap.monodromy_trans_apply,
    Path.Homotopic.Quotient.trans_symm, IsCoveringMap.monodromy_refl]
  rfl

theorem rich : Rich representation :=
  ⟨⟨circuit false 2, circuit_image false 2⟩, ⟨circuit false 1, circuit_image false 1⟩⟩

end TopologyByExample.FiveLetters
