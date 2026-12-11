/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0ReductionQuillenCertificates
public import TopologyByExample.Slices.FiniteT0.DismantleCode

/-!
# The 29-to-28-point cover contraction

In the 29-point model encountered by the witness search, vertex 15 covers
vertex 1. The five changed principal lower fibres of the contraction each
have checked dismantlings to a point. The new order is isomorphic to the
28-point code in the witness search. Thus the two codes agree in their
weak homotopy coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology ContinuousMap
open TopologyByExample.McCord.Realization

namespace TopologyByExample.FinitePoset.QuillenExample

/-- The 29-point code before the contraction. -/
def parent : Code :=
  ⟨[1, 2, 4, 8, 16, 32, 67, 161, 289, 530, 1036, 2088, 4099, 8212, 16432, 32778, 65548,
    131120, 279283, 660147, 1290559, 2228276, 4259868, 8421418, 23265340, 35785788, 71387196,
    142783551, 276947327], by decide +kernel⟩

/-- The canonically relabelled 28-point code after the contraction. -/
def child : Code :=
  ⟨[1, 2, 4, 8, 16, 49, 81, 134, 276, 522, 1048, 2052, 4102, 8216, 18437, 34828, 67604,
    139290, 266254, 526341, 1454110, 2236830, 4461854, 8440893, 17344573, 34093663, 67709599,
    134307423], by decide +kernel⟩

private def lo : parent.Space := ⟨1, by decide +kernel⟩
private def hi : parent.Space := ⟨15, by decide +kernel⟩

/-- The strict order inherits decidability from the checked specialization order. -/
local instance : DecidableLT parent.Space := fun _ _ ↦
  decidable_of_iff _ lt_iff_le_not_ge.symm

private theorem cover : lo ⋖ hi := by
  refine ⟨by decide +kernel, ?_⟩
  have hh : ∀ z : parent.Space, lo < z → ¬ z < hi := by decide +kernel
  intro z
  exact hh z

private def ups : List ℕ :=
  [404492737, 412914242, 527508484, 533826568, 528376336, 532564384, 268697664, 786560,
    269484288, 786944, 167773184, 100665344, 135794688, 403709952, 335822848, 412123136,
    357629952, 188350464, 262144, 524288, 1048576, 52428800, 88080384, 411041792, 16777216,
    33554432, 67108864, 134217728, 268435456]

private theorem ups_ok : parent.upsOK ups = true := by decide +kernel

private def maskOrderIso (y : parent.Space) :
    ↑(parent.maskSet (parent.row y.val ||| parent.row hi.val)) ≃o
      ↑(Iic y ∪ Iic hi) where
  toFun x := ⟨x.val, by
    simpa only [Code.mem_maskSet, Nat.testBit_lor, Bool.or_eq_true, mem_union, mem_Iic,
      Code.le_iff_testBit] using x.property⟩
  invFun x := ⟨x.val, by
    simpa only [Code.mem_maskSet, Nat.testBit_lor, Bool.or_eq_true, mem_union, mem_Iic,
      Code.le_iff_testBit] using x.property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  map_rel_iff' := Iff.rfl

private theorem contractible_fibre (y p : parent.Space) (l : List (ℕ × ℕ))
    (h : parent.checkDismantle ups (parent.row y.val ||| parent.row hi.val) l (2 ^ p.val)
      = true) : ContractibleSpace (OfFinite ↑(Iic y ∪ Iic hi)) := by
  let S := parent.maskSet (parent.row y.val ||| parent.row hi.val)
  have hd : Dismantles S {p} :=
    parent.maskSet_two_pow p ▸ parent.dismantles_of_checkDismantle ups_ok
      l (parent.row y.val ||| parent.row hi.val) (2 ^ p.val) h
  have hS : ContractibleSpace S := Dismantles.contractibleSpace hd
  have hw : ContractibleSpace (WithUpperSet S) :=
    (Homeomorph.contractibleSpace_iff
      (Topology.IsUpperSet.WithUpperSetHomeomorph (α := ↑S))).mpr hS
  let : Fintype S := Fintype.ofFinite ↑S
  exact (Homeomorph.contractibleSpace_iff (ofFiniteCongr (maskOrderIso y))).mp
    contractibleSpace_of_upperSet

private theorem changed_fibres (y : parent.Space) (hy : lo < y) (hb : ¬ hi ≤ y) :
    ContractibleSpace (OfFinite ↑(Iic y ∪ Iic hi)) := by
  have h : ∀ y : parent.Space, lo < y → ¬ hi ≤ y →
      y.val = 6 ∨ y.val = 9 ∨ y.val = 12 ∨ y.val = 18 ∨ y.val = 19 := by decide +kernel
  rcases h y hy hb with he | he | he | he | he
  · obtain rfl : y = ⟨6, by decide +kernel⟩ := Code.Space.ext he
    exact contractible_fibre _ ⟨15, by decide +kernel⟩
      [(0, 6), (3, 15), (6, 1), (1, 15)] (by decide +kernel)
  · obtain rfl : y = ⟨9, by decide +kernel⟩ := Code.Space.ext he
    exact contractible_fibre _ ⟨15, by decide +kernel⟩
      [(3, 15), (4, 9), (9, 1), (1, 15)] (by decide +kernel)
  · obtain rfl : y = ⟨12, by decide +kernel⟩ := Code.Space.ext he
    exact contractible_fibre _ ⟨15, by decide +kernel⟩
      [(0, 12), (3, 15), (12, 1), (1, 15)] (by decide +kernel)
  · obtain rfl : y = ⟨18, by decide +kernel⟩ := Code.Space.ext he
    exact contractible_fibre _ ⟨18, by decide +kernel⟩
      [(3, 15), (6, 18), (0, 7), (7, 5), (5, 14), (9, 18), (4, 14), (14, 18), (15, 1),
        (1, 18)] (by decide +kernel)
  · obtain rfl : y = ⟨19, by decide +kernel⟩ := Code.Space.ext he
    exact contractible_fibre _ ⟨19, by decide +kernel⟩
      [(3, 15), (7, 19), (0, 12), (5, 17), (9, 19), (4, 17), (12, 1), (15, 1), (1, 19),
        (17, 19)] (by decide +kernel)

private def survivingLabel (i : ℕ) : ℕ :=
  [0, 2, 3, 4, 5, 7, 8, 10, 11, 13, 14, 1, 16, 17, 6, 9, 23, 21, 22, 12, 24, 25, 26, 18, 19,
    20, 27, 28].getD i 0

private def newLabel (i : ℕ) : ℕ :=
  [0, 11, 1, 2, 3, 4, 14, 5, 6, 15, 7, 8, 19, 9, 10, 0, 12, 13, 23, 24, 25, 17, 18, 16, 20,
    21, 22, 26, 27].getD i 0

private theorem survivingLabel_valid :
    ∀ i : Fin child.n, survivingLabel i.val < parent.n ∧ survivingLabel i.val ≠ 15 := by
  decide +kernel

private theorem newLabel_valid : ∀ i : Fin parent.n, newLabel i.val < child.n := by
  decide +kernel

private theorem newLabel_inverse :
    ∀ i : Fin child.n, newLabel (survivingLabel i.val) = i.val := by decide +kernel

private theorem survivingLabel_inverse :
    ∀ i : Fin parent.n, i.val ≠ 15 → survivingLabel (newLabel i.val) = i.val := by
  decide +kernel

private theorem label_order : ∀ i j : child.Space, i ≤ j ↔
    (parent.row (survivingLabel j.val)).testBit (survivingLabel i.val) = true ∨
    ((parent.row 15).testBit (survivingLabel i.val) = true ∧
      (parent.row (survivingLabel j.val)).testBit 1 = true) := by
  decide +kernel

private def fromChild (x : child.Space) : CoverContraction cover :=
  ⟨⟨survivingLabel x.val, (survivingLabel_valid ⟨x.val, x.lt⟩).1⟩,
    fun h ↦ (survivingLabel_valid ⟨x.val, x.lt⟩).2 (congrArg Code.Space.val h)⟩

private def toChild (x : CoverContraction cover) : child.Space :=
  ⟨newLabel x.val.val, newLabel_valid ⟨x.val.val, x.val.lt⟩⟩

private def orderIso : child.Space ≃o CoverContraction cover where
  toFun := fromChild
  invFun := toChild
  left_inv x := Code.Space.ext (newLabel_inverse ⟨x.val, x.lt⟩)
  right_inv x := Subtype.ext (Code.Space.ext
    (survivingLabel_inverse ⟨x.val.val, x.val.lt⟩ (fun h ↦ x.property (Code.Space.ext h))))
  map_rel_iff' {x y} := (label_order x y).symm

/-- The 29-point and 28-point codes have homotopy-equivalent order realizations. -/
def realizationEquiv : OfFinite parent.Space ≃ₕ OfFinite child.Space :=
  (CoverContraction.homotopyEquivOfContractibleChangedLower cover changed_fibres).trans
    (ofFiniteCongr orderIso).symm.toHomotopyEquiv

/-- The actual two codes agree in every weak homotopy coordinate. -/
theorem same_coordinates : SameWeakHomotopyCoordinates parent.Space child.Space := by
  apply (SameWeakHomotopyCoordinates.of_homeomorph
    (Topology.IsUpperSet.WithUpperSetHomeomorph (α := parent.Space)).symm).trans
  exact (sameWeakHomotopyCoordinates_of_homotopyEquiv_realizations realizationEquiv).trans
    (SameWeakHomotopyCoordinates.of_homeomorph (Topology.IsUpperSet.WithUpperSetHomeomorph
      (α := child.Space)))

assert_standard_axioms realizationEquiv
assert_standard_axioms same_coordinates

end TopologyByExample.FinitePoset.QuillenExample
