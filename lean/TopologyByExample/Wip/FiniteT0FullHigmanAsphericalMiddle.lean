/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.PromotedCorePart01
public import TopologyByExample.Wip.FiniteT0FullHigmanAsphericalPieces

/-!
# Two blocks of the Higman model

The union of two consecutive blocks of the 161-point Higman model, in the opposite order
(`xaCode`, 86 points), is two copies of the opposite block glued along a six-point circle: the
base circle of the second block, which is the loop of the first block carrying `s`. With the
labelling `xaLabel` with values in `Triple = BS(1, 2) *_ℤ BS(1, 2)` (`s` of the first copy
identified with `b` of the second), which is the labelling of the block on each copy, this
file proves:

* `bijective_xa`: the holonomy is an isomorphism `π₁(xa) ≅ Triple` at every point;
* `asphericalSpace_xa`: the union of two blocks is aspherical.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open CategoryTheory Function Set

namespace TopologyByExample.FinitePoset.HigmanAspherical

open AsphericalUnion EdgePath Pi1Cert GroupCert GroupCert.Examples GroupTheory
  GroupTheory.BaumslagSolitar12

/-! ### Values in amalgamated products -/

section Sides

variable {K H : Type*} [Group K] [Group H] {φ : Bool → H →* K}

/-- The values `of false g, of true g` for each `g` in `l`, in order: code `2 j + i` is the
image of the `j`th value in the copy `i`. -/
def sides (l : List K) : List (Monoid.PushoutI φ) :=
  l.flatMap fun g ↦ [Monoid.PushoutI.of false g, Monoid.PushoutI.of true g]

theorem sides_getD (l : List K) (j : ℕ) (i : Bool) :
    (sides (φ := φ) l).getD (2 * j + bif i then 1 else 0) 1 =
      Monoid.PushoutI.of i (l.getD j 1) := by
  induction l generalizing j with
  | nil => simp [sides]
  | cons a l ih =>
    cases j with
    | zero => cases i <;> simp [sides]
    | succ j =>
      have : 2 * (j + 1) + (bif i then 1 else 0) = (2 * j + bif i then 1 else 0) + 2 := by
        omega
      rw [this]
      simpa [sides] using ih j

theorem sides_getD_false (l : List K) (j : ℕ) :
    (sides (φ := φ) l).getD (2 * j) 1 = Monoid.PushoutI.of false (l.getD j 1) := by
  simpa using sides_getD l j false

theorem sides_getD_true (l : List K) (j : ℕ) :
    (sides (φ := φ) l).getD (2 * j + 1) 1 = Monoid.PushoutI.of true (l.getD j 1) := by
  simpa using sides_getD l j true

end Sides

/-! ### The labelling -/

/-- The values of the labelling of `xaCode`. -/
def triVals : List Triple := sides bsVals

/-- The labelling of the union of two blocks, with values in `Triple`. -/
def xaLabel : Edge xaCode.Space → Triple :=
  codeLabel xaCode (packedLabel triVals xaTabs 4)

theorem blockXA0_check : mapCheck blockOpCode xaCode blockXA0 = true := by decide +kernel

theorem blockXA1_check : mapCheck blockOpCode xaCode blockXA1 = true := by decide +kernel

theorem circleXA_check : mapCheck circle6Code xaCode circleXA = true := by decide +kernel

/-- The two blocks. -/
def blockXA (i : Bool) : blockOpCode.Space ↪o xaCode.Space :=
  bif i then tableEmb blockXA1_check else tableEmb blockXA0_check

/-- The circle along which the blocks are glued. -/
def circleXAEmb : circle6Code.Space ↪o xaCode.Space := tableEmb circleXA_check

theorem of_true_b_inv : Monoid.PushoutI.of (φ := tripleφ) true b⁻¹ =
    Monoid.PushoutI.of false s⁻¹ := by
  rw [map_inv, map_inv, Triple.of_true_b]
  rfl

theorem pullLabel_blockXA (i : Bool) :
    pullLabel (blockXA i) xaLabel =
      mapLabel (Monoid.PushoutI.of (φ := tripleφ) i) blockOpLabel := by
  cases i
  · refine pullLabel_tableEmb_eq blockXA0_check
      (rel := pairRel [(0, 0), (2, 1), (4, 2), (6, 3), (8, 4)]) (by decide +kernel) _
      (pairRel_sound ?_)
    simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
    refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> rfl
  · refine pullLabel_tableEmb_eq blockXA1_check
      (rel := pairRel [(0, 0), (1, 0), (3, 1), (5, 2), (6, 4), (7, 3), (9, 4)])
      (by decide +kernel) _ (pairRel_sound ?_)
    simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · simp [triVals, sides, bsVals]
    · rfl
    · rfl
    · rfl
    · exact of_true_b_inv.symm
    · rfl
    · rfl

theorem pullLabel_circleXA :
    pullLabel circleXAEmb xaLabel = mapLabel (zpowersHom Triple Triple.v) circle6Label := by
  refine pullLabel_tableEmb_eq circleXA_check (rel := pairRel [(0, 1), (6, 0)])
    (by decide +kernel) _ (pairRel_sound ?_)
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
  refine ⟨?_, ?_⟩
  · simp [triVals, sides, bsVals, circVals]
  · change Monoid.PushoutI.of false s⁻¹ = zpowersHom Triple Triple.v (Multiplicative.ofAdd (-1))
    simp [Triple.v]

theorem mem_range_blockXA (i : Bool) (y : xaCode.Space) :
    y ∈ range (blockXA i) ↔ (bif i then blockXA1Mask else blockXA0Mask).testBit y.val = true := by
  cases i
  · exact mem_range_tableEmb blockXA0_check (inv := blockXA0Inv) (by decide +kernel) y
  · exact mem_range_tableEmb blockXA1_check (inv := blockXA1Inv) (by decide +kernel) y

theorem mem_range_circleXA (y : xaCode.Space) :
    y ∈ range circleXAEmb ↔ circleXAMask.testBit y.val = true :=
  mem_range_tableEmb circleXA_check (inv := circleXAInv) (by decide +kernel) y

theorem upper_blockXA (i : Bool) (a b : xaCode.Space) (hab : a ≤ b)
    (ha : a ∈ range (blockXA i)) : b ∈ range (blockXA i) := by
  rw [mem_range_blockXA] at ha ⊢
  have check : xaCode.upperMask (bif i then blockXA1Mask else blockXA0Mask) = true := by
    cases i <;> decide +kernel
  have up := Code.isUpperSet_of_upperMask check
  simpa only [Finset.mem_coe, Code.mem_maskSet] using
    up hab (by simpa only [Finset.mem_coe, Code.mem_maskSet] using ha)

theorem cover_blockXA (a : xaCode.Space) :
    a ∈ range (blockXA false) ∨ a ∈ range (blockXA true) := by
  rw [mem_range_blockXA, mem_range_blockXA]
  have h : ∀ a : xaCode.Space, blockXA0Mask.testBit a.val = true ∨
      blockXA1Mask.testBit a.val = true := by decide +kernel
  exact h a

theorem isCocycle_xaLabel : IsCocycle xaLabel :=
  isCocycle_of_charts isCocycle_blockOpLabel blockXA (fun i ↦ Monoid.PushoutI.of (φ := tripleφ) i)
    pullLabel_blockXA upper_blockXA fun a ↦ (cover_blockXA a).elim (⟨false, ·⟩) (⟨true, ·⟩)

theorem v_not_isOfFinOrder : ¬ IsOfFinOrder Triple.v :=
  isMulTorsionFree_iff_not_isOfFinOrder.1 inferInstance Triple.v_ne_one

/-- The union of two blocks, glued along a circle. -/
def xaGlue : Glue isCocycle_blockOpLabel isCocycle_circle6Label isCocycle_xaLabel where
  f := blockXA
  g := circleXAEmb
  ψ := zpowersHom Triple Triple.v
  ψ_injective := injective_zpow_iff_not_isOfFinOrder.2 v_not_isOfFinOrder
  φ_injective := Triple.tripleφ_injective
  pull_f := pullLabel_blockXA
  pull_g := pullLabel_circleXA
  isOpen i := Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun _ _ hab ha ↦
    upper_blockXA i _ _ hab ha
  cover := eq_univ_of_forall cover_blockXA
  inter := by
    ext y
    rw [mem_inter_iff, mem_range_blockXA, mem_range_blockXA, mem_range_circleXA]
    have h : ∀ y : xaCode.Space, (blockXA0Mask.testBit y.val = true ∧
        blockXA1Mask.testBit y.val = true) ↔ circleXAMask.testBit y.val = true := by
      decide +kernel
    exact h y

theorem circle6_hol_gen' : zpowersHom Triple Triple.v (loopHom (holonomy isCocycle_circle6Label)
    (TreeData.rootPoint circle6Tree_check) (circle6Pi1.symm (free1.elem [0]))) =
      Monoid.PushoutI.base tripleφ (Multiplicative.ofAdd 1) := by
  rw [circle6_hol_gen, ← Monoid.PushoutI.of_apply_eq_base tripleφ false]
  simp [tripleφ, Triple.v]

/-- **The holonomy of the union of two blocks is an isomorphism** onto `Triple`. -/
theorem bijective_xa (x : xaCode.Space) : Bijective (loopHom (holonomy isCocycle_xaLabel) x) :=
  xaGlue.bijective bijective_blockOp (TreeData.rootPoint circle6Tree_check)
    (fun _ : Unit ↦ Multiplicative.ofAdd 1) (fun _ _ h ↦ MonoidHom.ext_mint (h ()))
    (fun _ ↦ ⟨_, circle6_hol_gen'⟩) x

instance : PathConnectedSpace xaCode.Space := xaGlue.pathConnectedSpace

/-- **The union of two blocks is aspherical.** -/
instance asphericalSpace_xa : AsphericalSpace xaCode.Space :=
  xaGlue.asphericalSpace bijective_blockOp bijective_circle6 hurewiczAcyclic

end TopologyByExample.FinitePoset.HigmanAspherical
