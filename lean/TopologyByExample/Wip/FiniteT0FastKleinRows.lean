/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastPerfectRows
public import TopologyByExample.Wip.FiniteT0FastKlein
public import TopologyByExample.Slices.FiniteT0.FixedPointModelsPart02

/-!
# A free involution with torsion in homology and nonzero Euler characteristic

Flipping the low bit pairs the points of the Klein bottle model. Attach
two more copies at exchanged maxima. The resulting 46-point space has
Euler characteristic −2 and inherits a free involution. For the rigid
variant we need only two copies joined at one point. The projection
onto one copy obstructs the fixed-point property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.PerfectWedge

open Pi1Cert.Examples FiniteT0 SphereProduct

theorem klein : Piece kleinQuotientCode.Space false 0 false := by
  refine ⟨kleinQuotient_pathConnectedSpace, FastKlein.kleinQuotientData.agrees, ?_, ?_⟩
  · rw [Code.eulerNumber_space]
    decide +kernel
  · rw [← Code.checkDimAtMostOne_eq_true_iff]
    decide +kernel

/-- Flip the low bit in the sixteen-point model. -/
@[expose] def freeKlein : Free false 0 false := by
  let flip (x : kleinQuotientCode.Space) : kleinQuotientCode.Space :=
    ⟨x.val ^^^ 1, (show ∀ i : kleinQuotientCode.Space,
      i.val ^^^ 1 < kleinQuotientCode.n by decide +kernel) x⟩
  have twice : ∀ x, flip (flip x) = x := by decide +kernel
  let p := Model.ofCode kleinQuotientCode
  have : Nonempty p.carrier := klein.connected.nonempty
  refine ⟨p, FixedWedge.firstMax p,
    ⟨flip, flip, twice, twice⟩, klein, ?_, ?_, twice⟩
  · change ∀ x y, flip x ≤ flip y ↔ x ≤ y
    decide +kernel
  · change ∀ x, flip x ≠ x
    decide +kernel

/-- The exchanged copies use the same order as the original. -/
@[expose] def kleinSide : Side false 0 false :=
  ⟨freeKlein.model, freeKlein.anchor, klein.connected, klein.homotopy.aspherical.mpr rfl,
    klein.homotopy.trivialFirstHomology, klein.homotopy.torsionFreeHomology, klein.number⟩

/-- Mark the paired Klein bottle order. -/
@[expose] def kleinRowModel (ab : Bool) :
    Certified (if ab then 75506816 else 75506688) := by
  let a := freeKlein.attachPair kleinSide
  refine ⟨a.connectedModel ab, ?_⟩
  unfold Model.Realises
  have eq : profile (values false false) false ab true =
      wordRow32 (if ab then 75506816 else 75506688) := by
    funext i
    cases ab <;> fin_cases i <;> rfl
  rw [← eq]
  exact a.connected_agrees ab

theorem kleinRow (ab : Bool) :
    wordRow32 (if ab then 75506816 else 75506688) ∈ realisedRows :=
  (kleinRowModel ab).mem

assert_standard_axioms kleinRow

/-- The wedge of two Klein bottles along a maximum. -/
@[expose] def kleinPair : Model :=
  FixedWedge.joined (.ofCode kleinQuotientCode) (.ofCode kleinQuotientCode)
    ⟨12, by decide⟩ ⟨12, by decide⟩

/-- A path through the two summands, passing through the common point. -/
@[expose] def kleinVisits : Fence.Walk kleinPair.carrier 31 :=
  Fence.modelWalk kleinPair
  [0, 4, 1, 5, 8, 2, 10, 6, 3, 7, 9, 11, 13, 14, 15, 12, 16, 20, 17, 21, 24, 18, 26, 22, 19, 23,
    25, 27, 28, 29, 30]
  [0, 1, 1, 0, 2, 2, 2, 3, 3, 3, 3, 3, 5, 11, 4, 16, 16, 17, 17, 16, 18, 18, 18, 19, 19, 19, 19,
    19, 21, 27, 30]
  [0, 2, 5, 8, 1, 3, 7, 9, 4, 10, 6, 11, 15, 12, 13, 14, 16, 18, 21, 24, 17, 19, 23, 25, 20, 26,
    22, 27, 28, 29, 30]
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- The wedge has Euler number minus one and retracts onto a Klein bottle. -/
@[expose] def rigidKleinModel : Certified 76555456 := by
  refine ⟨FixedWedge.fenced kleinPair kleinVisits, ?_⟩
  let c : kleinQuotientCode.Space := ⟨12, by decide⟩
  have hc : IsMax c := by unfold IsMax; decide +kernel
  have := klein.connected
  obtain ⟨ht, wide, U, V, p, hw, ⟨i⟩, ⟨j⟩⟩ := axes_data hc hc klein.wide
  have := t0Space_of_isUpperSet (α := axes c c)
  have : PathConnectedSpace kleinPair.carrier := ht
  have fp : ¬ FixedPointProperty (axes c c) := by
    intro h
    obtain ⟨x, hx⟩ := fixedPointProperty_iff.mp ((FixedWedge.fixed_iff hw i j).mp h).1
      freeKlein.turn (fun _ _ t ↦ (freeKlein.order _ _).mpr t)
    exact freeKlein.moves x hx
  have eu : EulerCharacteristicZeroSpace (axes c c) ↔ false = true := by
    rw [eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero, euler hw i j, klein.number]
    decide
  have proof := FixedWedge.fenced_agrees kleinPair wide (iff_of_false fp Bool.false_ne_true)
    (agrees hw i j klein.homotopy klein.homotopy) rfl eu kleinVisits
  intro k
  refine (proof k).trans ?_
  fin_cases k <;> rfl

theorem rigidKlein : wordRow32 76555456 ∈ realisedRows := rigidKleinModel.mem

assert_standard_axioms rigidKleinModel

end TopologyByExample.FinitePoset.PerfectWedge
