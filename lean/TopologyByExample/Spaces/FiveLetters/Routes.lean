/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiveLetters.Double

/-!
# Reaching each lifted core

Starting at the chosen basepoint of the double, enter the spine
along the page cylinder and then follow the radial spoke at angle
zero to the core. Neither part changes the sheet label.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Equiv Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.FiveLetters

open CWOctagon CWOctagon.Bridge CWOctagon.Spine

variable (b : Bool) (i : Fin 3)

/-- The spine vertex reached from the basepoint of the double. -/
def innerPoint : Double := right ⟨b, left (left ())⟩

/-- Zero angle on a core circle. -/
def outerPoint : Double := right ⟨b, right ⟨i, 0⟩⟩

/-- The path down the page cylinder. -/
def enter : Path origin (innerPoint b) where
  toFun t := Pages.collar id b (t, polePoint)
  continuous_toFun := by fun_prop
  source' := Pages.collar_zero _ _ _
  target' := Pages.collar_one _ _ _

/-- The spoke from the spine vertex to a core. -/
def radial : Path (innerPoint b) (outerPoint b i) where
  toFun t := Pages.endMap id b (spoke (mult b) i (t, 0))
  continuous_toFun := by fun_prop
  source' := by rw [spoke_zero, gamma_zero]; rfl
  target' := by rw [spoke_one, wind_zero]; rfl

/-- The class of the composite path to the core. -/
def route : Path.Homotopic.Quotient origin (outerPoint b i) :=
  (Path.Homotopic.Quotient.mk (enter b)).trans (.mk (radial b i))

/-- Inclusion of one lifted spine. -/
def intoHouse : C(Frame b, House) :=
  (last common (family lifted)).comp (summand Frame b)

/-- The sheet at a lifted spine vertex. -/
def innerLift (s : Letter) : houseProj ⁻¹' {innerPoint b} :=
  ⟨intoHouse b (left ⟨s, left ()⟩), rfl⟩

/-- The sheet at a lifted core vertex. -/
def outerLift (s : Letter) : houseProj ⁻¹' {outerPoint b i} :=
  ⟨intoHouse b (coreAt b i (left s)), rfl⟩

theorem project_spine (z : Frame b) :
    houseProj (intoHouse b z) = Pages.endMap id b (frameProj b z) := rfl

/-- The page path on a fixed sheet. -/
def liftedEnter (s : Letter) : C(I, House) :=
  (tube _ _).comp ((ContinuousMap.id I).prodMk (.const _ ⟨b, left ⟨s, left ()⟩⟩))

theorem liftedEnter_apply (s : Letter) (t : I) :
    liftedEnter b s t = line _ _ t ⟨b, left ⟨s, left ()⟩⟩ := rfl

theorem enter_sheet (s : Letter) :
    house_covering.monodromy (.mk (enter b)) (above s) = innerLift b s := by
  have he : houseProj ∘ liftedEnter b s = enter b := by
    funext t
    rw [comp_apply, liftedEnter_apply, houseProj, map_line]
    rfl
  have hz : liftedEnter b s 0 = (above s).val := by rw [liftedEnter_apply, line_zero]; rfl
  refine Subtype.ext ((house_covering.monodromy_eq_apply_one he hz).trans ?_)
  rw [liftedEnter_apply, line_one]
  rfl

theorem radial_sheet (s : Letter) :
    house_covering.monodromy (.mk (radial b i)) (innerLift b s) = outerLift b i s := by
  let F : C(I, House) := (intoHouse b).comp ((band b s i).comp
    ((ContinuousMap.id I).prodMk (.const _ 0)))
  have he : houseProj ∘ F = radial b i := by
    funext t
    change houseProj (intoHouse b (band b s i (t, 0))) = _
    rw [project_spine, frame_band]
    rfl
  have hz : F 0 = (innerLift b s).val := by
    change intoHouse b (band b s i (0, 0)) = _
    rw [band_zero, gamma_zero]
    rfl
  refine Subtype.ext ((house_covering.monodromy_eq_apply_one he hz).trans ?_)
  change intoHouse b (band b s i (1, 0)) = _
  rw [band_one, Circle.spiral_zero]
  rfl

theorem route_sheet (s : Letter) :
    house_covering.monodromy (route b i) (above s) = outerLift b i s := by
  rw [route, IsCoveringMap.monodromy_trans_apply, enter_sheet, radial_sheet]

end TopologyByExample.FiveLetters
