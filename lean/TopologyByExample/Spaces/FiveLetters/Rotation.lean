/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiveLetters.LiftTurn

/-!
# The induced free involution of the surface bundle

Apply the lifted half-turn in the first factor and keep the surface
tuple unchanged. The projection to the double shows that the resulting
orbit is well defined and that the operation is involutive. Its action
on the octagon rules out fixed points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function Topology
open scoped ContinuousMap

namespace TopologyByExample.FiveLetters

open CWComplexes CWOctagon FlatBundle

theorem turn_orbit (g : BaseGroup) (u : PathCover base) (y : Fibre) :
    mk BaseGroup (liftedTurn (g • u), g • y) = mk BaseGroup (liftedTurn u, y) := by
  rw [← mk_smul g (liftedTurn u, y)]
  apply same_orbit (v := g • liftedTurn u)
  · rw [liftedTurn_proj, base_cover.map_smul, base_cover.map_smul, liftedTurn_proj]
  rw [tracePath_liftedTurn, tracePath_smul, tracePath_smul, tracePath_liftedTurn]

/-- The half-turn induced on the total space. -/
def turn : C(Space, Space) where
  toFun := Quotient.lift (fun x ↦ mk BaseGroup (liftedTurn x.1, x.2)) (by
    rintro x y ⟨g, rfl⟩
    exact turn_orbit g y.1 y.2)
  continuous_toFun := by
    have hp := cover (F := Fibre) base_cover
    apply hp.toIsQuotientMap.continuous_iff.mpr
    exact hp.continuous.comp ((liftedTurn.continuous.comp continuous_fst).prodMk continuous_snd)

theorem turn_mk (u : PathCover base) (y : Fibre) :
    turn (mk BaseGroup (u, y)) = mk BaseGroup (liftedTurn u, y) := rfl

theorem turn_twice (z : Space) : turn (turn z) = z := by
  obtain ⟨⟨u, y⟩, rfl⟩ := (cover (F := Fibre) base_cover).surjective z
  rw [turn_mk, turn_mk]
  apply same_orbit
  · rw [liftedTurn_proj, liftedTurn_proj, Octagon.turn_twice]
  rw [tracePath_liftedTurn, tracePath_liftedTurn]

theorem turn_free (z : Space) : turn z ≠ z := by
  obtain ⟨⟨u, y⟩, rfl⟩ := (cover (F := Fibre) base_cover).surjective z
  rw [turn_mk]
  intro h
  obtain ⟨g, hg⟩ := mk_eq.mp h
  have he : g • u = liftedTurn u := congrArg Prod.fst hg
  apply Octagon.turn_free u.proj
  rw [← liftedTurn_proj, ← he, base_cover.map_smul]

/-- A fixed-point-free involution covering the half-turn of the octagon. -/
def rotation : Space ≃ₜ Space where
  toFun := turn
  invFun := turn
  left_inv := turn_twice
  right_inv := turn_twice
  continuous_toFun := turn.continuous
  continuous_invFun := turn.continuous

theorem not_homeomorphismFixedPointProperty : ¬ HomeomorphismFixedPointProperty Space := by
  intro h
  obtain ⟨z, hz⟩ := h.out rotation
  exact turn_free z hz

end TopologyByExample.FiveLetters
