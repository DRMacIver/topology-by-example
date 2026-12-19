/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWFrameRelation
public import TopologyByExample.Spaces.CWFrameStageList

/-!
# Four products attached in the four sphere directions

The resulting finite order is simply connected. Its positive homology
has ranks three and four in degrees two and four, respectively, and
vanishes elsewhere. Both axes of each distinguished product induce the
same map in degree two, with the directions satisfying a weighted relation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWFrame

open FinitePoset DoubleCylinder

/-- The list of the four attachments, read from the right. -/
def directions : List (Fin 4) := [0, 1, 2, 3]

theorem mem_directions (i : Fin 4) : i ∈ directions := by
  revert i
  decide

/-- The finite order obtained by attaching all four products. -/
abbrev P := (Stage.build directions).B

instance : Fintype P := Fintype.ofFinite _
instance : T0Space P := t0Space_of_isUpperSet

/-- The four sphere directions after the attachments. -/
def dir (i : Fin 4) : S →o P := (Stage.build directions).incl.comp (v i)

/-- The inclusion of the product in the given direction. -/
def μ (i : Fin 4) : S × S →o P := (Stage.build directions).square i

/-- All four attachments preserve simple connectivity. -/
theorem simpleP : SimplyConnectedSpace P := Stage.simple simpleZ directions

private theorem cylinder_card {C X Y : Type} [PartialOrder C] [PartialOrder X] [PartialOrder Y]
    [Finite C] [Finite X] [Finite Y] (f : C →o X) (g : C →o Y) :
    Nat.card (DoubleCylinder f g) = Nat.card X + (Nat.card Y + Nat.card C) := by
  let e : DoubleCylinder f g ≃ X ⊕ Y ⊕ C :=
    { toFun := fun
        | .left x => .inl x
        | .right y => .inr (.inl y)
        | .mid c => .inr (.inr c)
      invFun := Sum.elim left (Sum.elim right mid)
      left_inv := by rintro (x | y | c) <;> rfl
      right_inv := by rintro (x | y | c) <;> rfl }
  rw [Nat.card_congr e, Nat.card_sum, Nat.card_sum]

private theorem stage_card (l : List (Fin 4)) :
    Nat.card (Stage.build l).B = 28 + 49 * l.length := by
  have hs : Nat.card S = 6 := Code.natCard_space
  have ha : Nat.card A = 13 := by
    rw [cylinder_card, hs, Nat.card_eq_fintype_card, Fintype.card_unit]
  induction l with
  | nil =>
    change Nat.card Z = 28 + 49 * 0
    have hy : Nat.card Y = 9 := Code.natCard_space
    rw [cylinder_card, hy, hs, ha]
  | cons i l ih =>
    change Nat.card (Step ((Stage.build l).incl.comp (v i))) = _
    rw [cylinder_card, Nat.card_prod, hs, ih, ha, List.length_cons]
    omega

/-- The initial 28 points gain four copies of the 36-point product and 13-point barbell. -/
theorem cardP : Nat.card P = 224 := stage_card directions

variable (R : Type) [CommRing R]

/-- Identify second homology using the original three coordinates. -/
def secondP : SingularHomology R P 2 ≃ₗ[R] (Fin 3 → SingularHomology R S 2) :=
  (LinearEquiv.ofBijective
    (singularHomologyMap R (continuousMap (Stage.build directions).incl) 2).hom
    (Stage.second R directions)).symm.trans (secondZ R)

/-- One product summand for each of the four directions. -/
def fourthP : SingularHomology R P 4 ≃ₗ[R] (Fin 4 → R) :=
  Stage.fourth R (vanishZ R 4 (by decide) (by decide)) directions

/-- The remaining positive homology groups are zero. -/
theorem vanishP (n : ℕ) (hn : 1 ≤ n) (h₂ : n ≠ 2) (h₄ : n ≠ 4) :
    Subsingleton (SingularHomology R P n) :=
  Stage.vanish R directions n hn h₂ h₄ (vanishZ R n hn h₂)

/-- The first axis gives the indicated direction in degree two. -/
theorem μ_axis₁ (i : Fin 4) (x : SingularHomology R S 2) :
    singularHomologyMap R (continuousMap (μ i)) 2
      (singularHomologyMap R (continuousMap axis₁) 2 x) =
      singularHomologyMap R (continuousMap (dir i)) 2 x := by
  rw [dir, Stage.map_comp]
  exact Stage.square_axis R directions i (mem_directions i) axis₁ (.inl rfl) x

/-- The second axis gives the same direction in degree two. -/
theorem μ_axis₂ (i : Fin 4) (x : SingularHomology R S 2) :
    singularHomologyMap R (continuousMap (μ i)) 2
      (singularHomologyMap R (continuousMap axis₂) 2 x) =
      singularHomologyMap R (continuousMap (dir i)) 2 x := by
  rw [dir, Stage.map_comp]
  exact Stage.square_axis R directions i (mem_directions i) axis₂ (.inr rfl) x

/-- The four directions retain their coordinates after the attachments. -/
theorem secondP_dir (i : Fin 4) (x : SingularHomology R S 2) :
    secondP R (singularHomologyMap R (continuousMap (dir i)) 2 x) =
      secondZ R (singularHomologyMap R (continuousMap (v i)) 2 x) := by
  rw [dir, Stage.map_comp, secondP, LinearEquiv.trans_apply]
  congr 1
  exact LinearEquiv.symm_apply_apply _ _

theorem secondP_dir0 (x : SingularHomology R S 2) :
    secondP R (singularHomologyMap R (continuousMap (dir 0)) 2 x) = Pi.single 0 x := by
  rw [secondP_dir, secondZ_v0]

theorem secondP_dir1 (x : SingularHomology R S 2) :
    secondP R (singularHomologyMap R (continuousMap (dir 1)) 2 x) = Pi.single 1 x := by
  rw [secondP_dir, secondZ_v1]

/-- The third direction is the negative sum of the first two and twice the fourth. -/
theorem secondP_dir2 (x : SingularHomology R S 2) :
    secondP R (singularHomologyMap R (continuousMap (dir 2)) 2 x) = ![-x, -x, -x - x] := by
  rw [secondP_dir, secondZ_v2]

theorem secondP_dir3 (x : SingularHomology R S 2) :
    secondP R (singularHomologyMap R (continuousMap (dir 3)) 2 x) = Pi.single 2 x := by
  rw [secondP_dir, secondZ_v3]

end TopologyByExample.CWFrame
