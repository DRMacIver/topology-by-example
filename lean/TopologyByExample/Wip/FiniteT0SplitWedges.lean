/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastDirectWedge
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart07
public import TopologyByExample.Wip.FiniteT0JoinedRow
public import TopologyByExample.Wip.FiniteT0KleinMarked
public import TopologyByExample.Wip.FiniteT0SplitMarked
public import TopologyByExample.Wip.FiniteT0SplitJoinedRows
public import TopologyByExample.Wip.FiniteT0CompactPart8
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Rigid wedges of the split Seifert and Klein bottle orders

The two summands have different sizes. Their largest principal ideals
become a single strictly largest ideal. Deleting its maximum leaves the
larger summand connected, which rules out exchanging any of its branches.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.FixedWedge

open PerfectWedge FiniteT0

/-- Wedge of two rigid, semiregular orders of Euler characteristic zero. -/
def splitWedge {a b : Code} {u v w : ℕ} (ha : a.RealisesWord32 u) (hb : b.RealisesWord32 v)
    (x : a.Space) (y : b.Space) (cut : Uncut x)
    (ta : a.tallest x.val = true) (tb : b.tallest y.val = true)
    (rig : u.testBit 6 = true ∧ v.testBit 6 = true ∧
      u.testBit 10 = true ∧ v.testBit 10 = true ∧ b.n < a.n)
    (hc : u.testBit 13 = true ∧ v.testBit 13 = true ∧ v.testBit 19 = true ∧
      u.testBit 12 = false ∧ u.testBit 31 = true ∧ v.testBit 31 = true)
    (tf tf' perfect : Bool) (hv : (values tf perfect).Agrees a.Space)
    (hv' : (values tf' perfect).Agrees b.Space)
    (hw : ∀ i : Fin 32,
      markedProfile (values (tf && tf') perfect) false true true true (u.testBit 19) true i =
        wordRow32 w i) : {z : Certified w // eulerNumber z.model.carrier = -1} := by
  obtain ⟨ca, cb, fb, hd, ea, eb⟩ := hc
  have : PathConnectedSpace a.Space := by
    have : Nonempty a.Space := ⟨x⟩
    have := FiniteT0.pathPreconnectedSpace_iff_preconnectedSpace.mpr
      (show PreconnectedSpace a.Space from (ha 13).mpr ca)
    exact PathPreconnectedSpace.pathConnectedSpace
  have := connected hb cb fb
  let l := Model.ofCode a
  let r := Model.ofCode b
  have both : (joined l r x y).Realises w ∧ eulerNumber (axes x y) = -1 := by
    obtain ⟨hx, dx, lx⟩ := Code.tallest_sound (x := x) ta
    obtain ⟨hy, dy, ly⟩ := Code.tallest_sound (x := y) tb
    obtain ⟨ht, wide, U, V, p, h, ⟨f⟩, ⟨g⟩⟩ :=
      axes_data hx hy (fun d ↦ Bool.false_ne_true (hd.symm.trans ((ha 12).mp d)))
    have := t0Space_of_isUpperSet (α := axes x y)
    have : PathConnectedSpace (joined l r x y).carrier := ht
    have number : eulerNumber (axes x y) = -1 := by
      rw [PerfectWedge.euler h f g,
        (eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero _).mp ((ha 31).mpr ea),
        (eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero _).mp ((hb 31).mpr eb)]
      decide
    refine ⟨?_, number⟩
    unfold Model.Realises
    rw [← funext hw]
    refine prepared_agrees (joined l r x y) wide
      ((fixed_iff h f g).trans
        ⟨fun d ↦ (ha 19).mp d.1, fun d ↦ ⟨(ha 19).mpr d, (hb 19).mpr fb⟩⟩)
      (PerfectWedge.agrees h f g hv hv') rfl ?_ true fun _ ↦ ?_
    · change EulerCharacteristicZeroSpace (axes x y) ↔ _
      rw [eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero, number]
      decide
    obtain ⟨ra, rb, sa, sb, big⟩ := rig
    change RigidSpace (axes x y) ∧ SemiregularSpace (axes x y)
    constructor
    · exact rigidSpace_iff.mpr (rigidAxes hx hy dx dy lx ly cut (sizeObstruction ha hb big)
        (rigidSpace_iff.mp ((ha 6).mpr ra)) (rigidSpace_iff.mp ((hb 6).mpr rb)))
    apply semiregularSpace_iff_common_upper_bounds.mpr
    intro i j hj
    by_cases hu : j ∈ U
    · exact Code.semi_side h ((Homeomorph.semiregularSpace_iff f).mpr ((ha 10).mpr sa)) i j hu hj
    · exact Code.semi_side h.symm ((Homeomorph.semiregularSpace_iff g).mpr ((hb 10).mpr sb)) i j
        (h.mem_right_of_notMem_left hu) hj
  exact ⟨⟨joined l r x y, both.1⟩, both.2⟩

/-- A 226-point rigid wedge with torsion-free homology. -/
def freeNegative : {z : Certified 1687692480 // eulerNumber z.model.carrier = -1} :=
  splitWedge SplitMarked.row3835176128 SplitRows.row3835176128
    ⟨81, by decide +kernel⟩ ⟨81, by decide +kernel⟩
    (Code.uncut_sound _ ⟨0, by decide +kernel⟩ 3 (by decide +kernel) (by decide +kernel))
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    true true true
    SplitMarked.row3835176128.data.agrees SplitRows.row3835176128.data.agrees
    (by decide +kernel)

/-- A 326-point rigid wedge with torsion in homology. -/
def torsionNegative : {z : Certified 1150821568 // eulerNumber z.model.carrier = -1} :=
  splitWedge SplitJoinedRows.row3298305216 SplitRows.row3835176128
    ⟨81, by decide +kernel⟩ ⟨81, by decide +kernel⟩
    (Code.uncut_sound _ ⟨0, by decide +kernel⟩ 7 (by decide +kernel) (by decide +kernel))
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    false true true
    SplitJoinedRows.row3298305216.data.agrees SplitRows.row3835176128.data.agrees
    (by decide +kernel)

/-- Add a singleton to a connected order of Euler characteristic minus one. -/
def withIsolated {u w : ℕ} (z : {b : Certified u // eulerNumber b.model.carrier = -1})
    (hc : u.testBit 13 = true ∧ u.testBit 0 = false ∧ u.testBit 4 = false)
    (hw : ∀ i, FastSum.pairRow (wordRow32 u) (wordRow32 2147483627) true i = wordRow32 w i) :
    Certified w := by
  let b := z.val
  let c := Witnesses.w156
  have h := b.correct
  have : Nonempty c.Space := ⟨⟨0, by decide +kernel⟩⟩
  have : PreconnectedSpace b.model.carrier := (h 13).mpr hc.1
  refine ⟨b.model.sum (Model.ofCode c), ?_⟩
  unfold Model.Realises
  rw [← funext hw]
  refine FastSum.pair_agrees_of_nonempty (X := b.model.carrier) (Y := c.Space)
    h ReducedPointComponents.row2147483627 ⟨hc.2.1, .inr hc.2.2⟩ (.inl ?_) ?_
  · apply FastSum.invariant_of_larger
    rw [Code.natCard_space, show c.n = 1 by decide +kernel]
    apply lt_of_not_ge
    intro le
    have := Finite.card_le_one_iff_subsingleton.mp le
    exact Bool.false_ne_true (hc.2.1.symm.trans
      ((h 0).mp (inferInstanceAs (DiscreteTopology b.model.carrier))))
  · rw [show eulerNumber b.model.carrier = -1 from z.property, Code.eulerNumber_space]
    decide +kernel

/-- The wedge with torsion-free homology. -/
def splitFree : Certified 1687692480 := freeNegative.val

/-- The wedge with homology torsion. -/
def splitTorsion : Certified 1150821568 := torsionNegative.val

/-- The wedge with torsion-free homology and one isolated point. -/
def isolatedFree : Certified 3836740800 :=
  withIsolated freeNegative (by decide +kernel) (by decide +kernel)

/-- The wedge with homology torsion and one isolated point. -/
def isolatedTorsion : Certified 3299869888 :=
  withIsolated torsionNegative (by decide +kernel) (by decide +kernel)

/-- A 66-point rigid wedge of two weak Klein bottle models. -/
def kleinNegative : {z : Certified 77079744 // eulerNumber z.model.carrier = -1} :=
  splitWedge KleinMarked.row2224563392 SmallKlein.row2224563392
    ⟨22, by decide +kernel⟩ ⟨22, by decide +kernel⟩
    (Code.uncut_sound _ ⟨0, by decide +kernel⟩ 4 (by decide +kernel) (by decide +kernel))
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    false false false
    KleinMarked.row2224563392.data.agrees SmallKlein.row2224563392.data.agrees
    (by decide +kernel)

/-- The Klein bottle wedge with nontrivial first homology. -/
def splitKlein : Certified 77079744 := kleinNegative.val

/-- A rigid wedge retracting onto the cylinder with a fixed-point-free map. -/
def splitMoving : Certified 1150297280 :=
  (splitWedge (w := 1150297280) JoinedRow.row3297780928 SplitRows.row3835176128
    ⟨75, by decide +kernel⟩ ⟨81, by decide +kernel⟩
    (Code.uncut_sound _ ⟨0, by decide +kernel⟩ 7 (by decide +kernel) (by decide +kernel))
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    false true true
    JoinedRow.row3297780928.data.agrees SplitRows.row3835176128.data.agrees
    (by decide +kernel)).val

assert_standard_axioms splitMoving
assert_standard_axioms splitKlein
assert_standard_axioms isolatedFree
assert_standard_axioms isolatedTorsion
assert_standard_axioms splitFree
assert_standard_axioms splitTorsion

end TopologyByExample.FinitePoset.FixedWedge
