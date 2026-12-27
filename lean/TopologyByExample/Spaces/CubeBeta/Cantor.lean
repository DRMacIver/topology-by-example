/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CubeBeta.Symmetry
public import TopologyByExample.Theorems.CantorCubeSequences
public import TopologyByExample.Theorems.PseudoRelative

/-!
# The labelled space of a Cantor cube

Coordinate tests suffice. Bit flips and transpositions give transitivity on
the two kinds of data and a list of five orbit representatives. Sequential
compactness detects the obstruction to pseudoradiality.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function Cardinal

namespace TopologyByExample.CubeBeta

open CardinalCharacteristics Space

/-- Test both possible values at each coordinate. -/
def cube (J : Type) : Diagram (J → Bool) (J × Bool) where
  test p := {x | x p.1 = p.2}
  clopen p := (isClopen_discrete ({p.2} : Set Bool)).preimage (continuous_apply p.1)
  complements := by
    rintro ⟨j, b⟩
    refine ⟨(j, !b), ?_⟩
    ext x
    change x j = (!b) ↔ ¬x j = b
    cases x j <;> cases b <;> simp
  separates x y h := by
    obtain ⟨j, hj⟩ := ne_iff.mp h
    exact ⟨(j, x j), rfl, Ne.symm hj⟩

variable {J : Type}

/-- Independently flip each bit of the binary cube. -/
def bitChange (x : J → Bool) : Equiv.Perm (J → Bool) where
  toFun y j := xor (x j) (y j)
  invFun y j := xor (x j) (y j)
  left_inv := by intro y; ext j; dsimp; cases x j <;> cases y j <;> rfl
  right_inv := by intro y; ext j; dsimp; cases x j <;> cases y j <;> rfl

/-- Act on labels with the same flips and coordinate permutation. -/
def moveLabel (x : J → Bool) (p : Equiv.Perm J) : Equiv.Perm (J × Bool) where
  toFun a := (p a.1, xor (x a.1) a.2)
  invFun a := (p.symm a.1, xor (x (p.symm a.1)) a.2)
  left_inv := by
    rintro ⟨j, b⟩
    simp only [Equiv.symm_apply_apply]
    cases x j <;> cases b <;> rfl
  right_inv := by
    rintro ⟨j, b⟩
    simp only [Equiv.apply_symm_apply]
    cases x (p.symm j) <;> cases b <;> rfl

/-- Interchange coordinates and independently flip bits. -/
def signedPerm (x : J → Bool) (p : Equiv.Perm J) : Symmetry (cube J) where
  move := (bitChange x).trans (Equiv.arrowCongr p (Equiv.refl Bool))
  labels := moveLabel x p
  compat := by
    rintro ⟨j, b⟩ y
    change xor (x (p.symm (p j))) (y (p.symm (p j))) = xor (x j) b ↔ y j = b
    rw [Equiv.symm_apply_apply]
    cases x j <;> cases y j <;> cases b <;> simp

theorem move_zero (x : J → Bool) :
    (signedPerm x (Equiv.refl J)).move x = fun _ ↦ false := by
  ext i
  change xor (x i) (x i) = false
  cases x i <;> rfl

theorem move_label (j : J) (l : J × Bool) :
    ∃ a : Symmetry (cube J), a.labels l = (j, false) := by
  classical
  refine ⟨signedPerm (fun _ ↦ l.2) (Equiv.swap l.1 j), ?_⟩
  change (Equiv.swap l.1 j l.1, xor l.2 l.2) = _
  rw [Equiv.swap_apply_left]
  cases l.2 <;> rfl

theorem cube_few (J : Type) [Nonempty J] : Few (cube J) := by
  obtain ⟨j⟩ := ‹Nonempty J›
  exact ⟨{fun _ ↦ false}, {(j, false)}, finite_singleton _, finite_singleton _,
    fun x ↦ ⟨_, move_zero x⟩, move_label j⟩

theorem cube_orbits (J : Type) [Nonempty J] :
    #(Quotient (homeoOrbitSetoid (Space (cube J)))) ≤ 5 := by
  obtain ⟨j⟩ := ‹Nonempty J›
  let k := (j, false)
  let q := Quotient.mk (homeoOrbitSetoid (Space (cube J)))
  let r (i : Fin 5) := q <| match i with
    | 0 => hub
    | 1 => tip
    | 2 => leaf k
    | 3 => joint k
    | _ => core (fun _ ↦ false)
  have hs : Surjective r := by
    intro z
    induction z using Quotient.inductionOn with
    | _ t =>
      cases t with
      | hub => exact ⟨0, rfl⟩
      | tip => exact ⟨1, rfl⟩
      | leaf l =>
        obtain ⟨a, ha⟩ := move_label j l
        refine ⟨2, Eq.symm (Quotient.sound (s := homeoOrbitSetoid _) ⟨a.homeo, ?_⟩)⟩
        exact congrArg leaf ha
      | joint l =>
        obtain ⟨a, ha⟩ := move_label j l
        refine ⟨3, Eq.symm (Quotient.sound (s := homeoOrbitSetoid _) ⟨a.homeo, ?_⟩)⟩
        exact congrArg joint ha
      | core x =>
        exact ⟨4, Eq.symm (Quotient.sound (s := homeoOrbitSetoid _)
          ⟨(signedPerm x (Equiv.refl J)).homeo, congrArg core (move_zero x)⟩)⟩
  simpa using mk_le_of_surjective hs

theorem cube_not_pseudo (h : splittingNumber ≤ #J) : ¬RadialMore.Pseudo (J → Bool) := by
  intro hp
  exact h.not_gt ((seqCompactSpace_cantorCube_iff J).mp RadialMore.Pseudo.seqCompactSpace)

end TopologyByExample.CubeBeta
