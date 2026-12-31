/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Geometry
public import TopologyByExample.Spaces.SmallCover.CubeAspherical
public import TopologyByExample.Spaces.SmallCover.CubeCore

/-!
# Cutting the edge graph of a three-cube

The two sides retract onto squares. Their intersection has the
homotopy type of four points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolygonCover.Core

open CubeManifold (Side Mid Cubes Nbr sg isOpen_side sideEquiv midEquiv)

/-- The three isolated directions of the heptagon after reduction. -/
abbrev B : Set V := {5, 7, 10}

/-- Edge graph of a three-cube. -/
abbrev Y := Cubes graph B

/-- The two enlarged halves. -/
abbrev slab (b : Bool) := Side graph B 10 b

theorem slab_open (b : Bool) : IsOpen (slab b) := isOpen_side _ b

theorem cover : slab false ∪ slab true = Set.univ := by
  refine Set.eq_univ_of_forall fun y ↦ ?_
  change sg false * y.val 10 < 1 / 2 ∨ sg true * y.val 10 < 1 / 2
  simp only [sg, Bool.false_eq_true, ↓reduceIte, one_mul, neg_mul]
  by_contra! h
  linarith

theorem slab_circle (b : Bool) :
    Nonempty (ContinuousMap.HomotopyEquiv (slab b) Circle) := by
  have e : B \ {10} = ({5, 7} : Set V) := Set.ext (by decide +kernel)
  have h := sideEquiv (adj := graph) (S := B) 10 (by decide) b
  rw [e] at h
  exact ⟨h.trans (CubeManifold.circleHomeo
    (by decide) (by decide) (by decide)).toHomotopyEquiv⟩

private theorem nbr_empty : Nbr graph B 10 = ∅ := by
  ext i
  change (i ∈ B ∧ i ≠ 10 ∧ graph 10 i) ↔ False
  revert i
  decide +kernel

private abbrev EndSigns := CubeManifold.Signs graph B 10

private theorem allowed : ∀ i : V, i ∉ B \ {10} ∨ graph 10 i ↔ i ≠ 5 ∧ i ≠ 7 := by
  decide +kernel

private def signAt (d : Bool × Bool) (i : V) : ℝ :=
  if i = 5 then sg d.1 else if i = 7 then sg d.2 else 1

private theorem signs_mem (d : Bool × Bool) : signAt d ∈ CubeManifold.Signs graph B 10 := by
  refine ⟨fun i ↦ ?_, fun i hi ↦ ?_⟩
  · unfold signAt
    split_ifs <;> simp
  · obtain ⟨h₅, h₇⟩ := (allowed i).mp hi
    simp [signAt, h₅, h₇]

private def signEquiv : EndSigns ≃ Bool × Bool where
  toFun v := (decide (v.val 5 = -1), decide (v.val 7 = -1))
  invFun d := ⟨signAt d, signs_mem d⟩
  left_inv v := by
    have h (i : V) : sg (decide (v.val i = -1)) = v.val i := by
      rcases (abs_eq zero_le_one).mp (v.property.1 i) with e | e <;> norm_num [e, sg]
    apply Subtype.ext
    funext i
    by_cases h₅ : i = 5
    · simpa [signAt, h₅] using h 5
    by_cases h₇ : i = 7
    · simpa [signAt, h₇] using h 7
    exact (show signAt _ i = 1 by simp [signAt, h₅, h₇]).trans
      (v.property.2 i ((allowed i).mpr ⟨h₅, h₇⟩)).symm
  right_inv d := by
    rcases d with ⟨a, b⟩
    cases a <;> cases b <;> norm_num [signAt, sg]

/-- A finite model of the overlap. -/
abbrev Middle := Cubes graph (Nbr graph B 10) × CubeManifold.Signs graph B 10

private abbrev unique_empty : Unique (Cubes graph (Nbr graph B 10)) := by
  let a : Cubes graph (Nbr graph B 10) := ⟨1, CubeManifold.one_mem⟩
  exact ⟨⟨a⟩, fun x ↦ Subtype.ext (funext fun i ↦ x.property.2.1 i (by rw [nbr_empty]; simp))⟩

theorem middle_finite : Finite Middle := by
  have := unique_empty
  infer_instance

theorem middle_count : Nat.card Middle = 4 := by
  have := unique_empty
  rw [Nat.card_prod, Nat.card_unique, Nat.card_congr signEquiv]
  simp

/-- The middle portion is homotopy equivalent to four signs. -/
def middleEquiv :
    ContinuousMap.HomotopyEquiv (slab false ∩ slab true : Set Y) Middle :=
  midEquiv (fun _ _ ↦ graph_symm) 10 (by decide)

end TopologyByExample.PolygonCover.Core
