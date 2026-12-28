/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Assembly
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# The free half-turn of the octagon

Exchange both copies of every left and right page. The two boundary
identifications on the left differ by the free surface involution, so
the permutation extends over the central product and has no fixed point
there either.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

open Bridge

/-- Exchange the two copies of every page in the book. -/
def bookOther : C(Book, Book) :=
  Hub.reindex (walls Side) (fun j ↦ attaching j.1) other

theorem bookOther_mid (t : Ioo (0 : I) 1) (i : Side) (x : Surface) :
    bookOther (mid t ⟨i, x⟩) = mid t ⟨other i, x⟩ := by
  unfold bookOther
  erw [Hub.reindex_mid]

theorem bookOther_twice (x : Book) : bookOther (bookOther x) = x := by
  rcases x with x | ⟨⟨a, c⟩, x⟩ | ⟨t, i, x⟩
  · rfl
  · cases c <;> rfl
  rw [bookOther_mid, bookOther_mid, other_other]

theorem bookOther_side (i : Side) (x : Double) :
    bookOther (side i x) = side (other i) x := by
  rcases x with x | ⟨b, x⟩ | ⟨t, b, x⟩
  · rfl
  · rcases i with ⟨a, c⟩
    cases a <;> cases c <;> cases b <;> rfl
  unfold side
  erw [Hub.reindex_mid, Hub.reindex_mid, Hub.reindex_mid, adjacent_other]

theorem other_leftAttach (i : Side) (x : Surface) :
    leftAttach (other i) (Surface.tau x) = leftAttach i x :=
  congrArg (attaching i.1) (modify_opposite i.2 x)

namespace Octagon

/-- The rotation on the central product. -/
def centerTurn : C(Surface × Book, Surface × Book) := Surface.tau.prodMap bookOther

/-- The same rotation on the disjoint family of boundary products. -/
def faceTurn : C((Σ _ : Side, Surface × Double), (Σ _ : Side, Surface × Double)) :=
  collect fun i ↦ (summand (fun _ ↦ Surface × Double) (other i)).comp
    (Surface.tau.prodMap (.id _))

/-- On each spine the rotation only changes the page label. -/
def spineTurn : C((Σ i : Side, Core i.1 × Double), (Σ i : Side, Core i.1 × Double)) :=
  collect fun i ↦ summand (fun j ↦ Core j.1 × Double) (other i)

theorem turn_inner (p : Σ _ : Side, Surface × Double) :
    centerTurn (collect inner p) = collect inner (faceTurn p) := by
  obtain ⟨i, x, y⟩ := p
  exact Prod.ext rfl (bookOther_side i y)

theorem turn_outer (p : Σ _ : Side, Surface × Double) :
    spineTurn (family outer p) = family outer (faceTurn p) := by
  obtain ⟨i, x, y⟩ := p
  exact congrArg (Sigma.mk (other i)) (Prod.ext (other_leftAttach i x).symm rfl)

/-- The rotation on the glued octagon. -/
def turn : C(Octagon, Octagon) :=
  Bridge.map centerTurn spineTurn faceTurn turn_inner turn_outer

theorem turn_left (x : Surface) (y : Book) :
    turn (left (x, y)) = left (Surface.tau x, bookOther y) := rfl

theorem turn_right (i : Side) (z : Core i.1 × Double) :
    turn (right ⟨i, z⟩) = right ⟨other i, z⟩ := rfl

theorem turn_mid (t : Ioo (0 : I) 1) (i : Side) (x : Surface) (y : Double) :
    turn (mid t ⟨i, x, y⟩) = mid t ⟨other i, Surface.tau x, y⟩ := by
  rw [turn, map_mid]
  rfl

theorem turn_twice (z : Octagon) : turn (turn z) = z := by
  rcases z with ⟨x, y⟩ | ⟨⟨a, c⟩, z⟩ | ⟨t, i, x, y⟩
  · rw [turn_left, turn_left, Surface.tau_tau, bookOther_twice]
  · cases c <;> rfl
  rw [turn_mid, turn_mid, other_other, Surface.tau_tau]

theorem turn_free (z : Octagon) : turn z ≠ z := by
  intro he
  rcases z with ⟨x, y⟩ | ⟨i, z⟩ | ⟨t, i, x, y⟩
  · rw [turn_left] at he
    exact Surface.tau_free x (congrArg Prod.fst (left.inj he))
  · rw [turn_right] at he
    exact other_ne i (congrArg Sigma.fst (right.inj he))
  rw [turn_mid] at he
  exact other_ne i (congrArg Sigma.fst (mid.inj he).2)

/-- The fixed-point-free homeomorphism. -/
def rotation : Octagon ≃ₜ Octagon where
  toFun := turn
  invFun := turn
  left_inv := turn_twice
  right_inv := turn_twice
  continuous_toFun := turn.continuous
  continuous_invFun := turn.continuous

theorem not_homeomorphismFixedPointProperty : ¬ HomeomorphismFixedPointProperty Octagon := by
  intro h
  obtain ⟨z, hz⟩ := h.out rotation
  exact turn_free z hz

end Octagon

end TopologyByExample.CWOctagon
