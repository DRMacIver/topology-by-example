/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HigmanOrderData
public import TopologyByExample.Spaces.HigmanPieces
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.TypeStar

/-!
# Asphericity and fundamental group of the 161-point Higman order

The order `xaCode` is the union of two opposite blocks along a six-point
circle. Its fundamental group is the amalgamated product of two copies of
`BS(1, 2)` identifying the stable letter of the first with the translation
of the second. The order `hopCode` glues two copies of `xaCode` along a
wedge of two circles. Its fundamental group is the amalgam of the two
three-generator groups along a free group of rank two, hence Higman's group.
The edge labellings identify the maps used in both amalgamations and
establish the injectivity needed to pass asphericity to the unions.

These proofs are adapted from `FiniteT0FullHigmanAsphericalMiddle` and
`FiniteT0FullHigmanAsphericalTop`, written by Claude (Anthropic's AI model)
working under the direction of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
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

end Sides

/-! ### Two blocks joined along a circle -/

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
    · change Monoid.PushoutI.of (φ := tripleφ) false 1 = Monoid.PushoutI.of (φ := tripleφ) true 1
      simp only [map_one]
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
  · change Monoid.PushoutI.of (φ := tripleφ) false 1 = zpowersHom Triple Triple.v 1
    simp only [map_one]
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

namespace TopologyByExample.FinitePoset.HigmanAspherical

open AsphericalUnion EdgePath Pi1Cert GroupCert GroupCert.Examples GroupTheory
  GroupTheory.BaumslagSolitar12 GroupTheory.Triple GroupTheory.HigmanGroup

/-! ### Four blocks joined along a wedge of circles -/

/-- The values of the labelling of `hopCode`. -/
def higVals : List HigmanModel := sides triVals

/-- The labelling of the opposite Higman model, with values in `HigmanModel`. -/
def hopLabel : Edge hopCode.Space → HigmanModel :=
  codeLabel hopCode (packedLabel higVals hopTabs 5)

theorem wedgeHop_check : mapCheck wedgeCode hopCode wedgeHop = true := by decide +kernel

/-- The wedge along which they are glued. -/
def wedgeHopEmb : wedgeCode.Space ↪o hopCode.Space := tableEmb wedgeHop_check

/-- The labelling of the wedge, seen in `HigmanModel`. -/
def wedgeψ : Triple.F2 →* HigmanModel := (Monoid.PushoutI.of (φ := higmanφ) false).comp embed

theorem pullLabel_xaHop (i : Bool) :
    pullLabel (xaHop i) hopLabel =
      mapLabel (Monoid.PushoutI.of (φ := higmanφ) i) xaLabel := by
  cases i
  · refine pullLabel_tableEmb_eq xaHopA_check
      (rel := pairRel ((List.range 10).map fun k ↦ (2 * k, k))) (by decide +kernel) _
      (pairRel_sound ?_)
    simp only [List.mem_map, List.mem_range, forall_exists_index, and_imp]
    rintro _ k hk rfl
    interval_cases k <;> rfl
  · refine pullLabel_tableEmb_eq xaHopB_check
      (rel := pairRel [(0, 1), (1, 0), (2, 0), (3, 1), (5, 2), (7, 3), (9, 4), (11, 5),
        (13, 6), (14, 8), (15, 7), (16, 7), (17, 8), (19, 9)]) (by decide +kernel) _
      (pairRel_sound ?_)
    simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · change Monoid.PushoutI.of (φ := higmanφ) false (Monoid.PushoutI.of (φ := tripleφ) false 1) =
        Monoid.PushoutI.of (φ := higmanφ) true (Monoid.PushoutI.of (φ := tripleφ) true 1)
      simp only [map_one]
    · rfl
    · change Monoid.PushoutI.of (φ := higmanφ) false (Monoid.PushoutI.of (φ := tripleφ) true 1) =
        Monoid.PushoutI.of (φ := higmanφ) true (Monoid.PushoutI.of (φ := tripleφ) false 1)
      simp only [map_one]
    · rfl
    · rfl
    · rfl
    · rfl
    · rfl
    · rfl
    · change Monoid.PushoutI.of false (Monoid.PushoutI.of true s⁻¹) =
        Monoid.PushoutI.of (φ := higmanφ) true (Monoid.PushoutI.of (φ := tripleφ) false b⁻¹)
      rw [map_inv, map_inv, map_inv, map_inv]
      exact congrArg (·⁻¹) of_false_w
    · rfl
    · change Monoid.PushoutI.of false (Monoid.PushoutI.of false b⁻¹) =
        Monoid.PushoutI.of (φ := higmanφ) true (Monoid.PushoutI.of (φ := tripleφ) true s⁻¹)
      rw [map_inv, map_inv, map_inv, map_inv]
      exact congrArg (·⁻¹) of_false_u
    · rfl
    · rfl

theorem F2of_neg (i : Bool) :
    F2of i (Multiplicative.ofAdd (-1)) = (F2of i (Multiplicative.ofAdd 1))⁻¹ := by
  rw [← map_inv]
  rfl

theorem pullLabel_wedgeHop : pullLabel wedgeHopEmb hopLabel = mapLabel wedgeψ wedgeLabel := by
  refine pullLabel_tableEmb_eq wedgeHop_check
    (rel := pairRel [(0, 1), (2, 4), (14, 3), (16, 0)]) (by decide +kernel) _ (pairRel_sound ?_)
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
  refine ⟨?_, ?_, ?_, ?_⟩
  · change Monoid.PushoutI.of (φ := higmanφ) false (Monoid.PushoutI.of (φ := tripleφ) false 1) =
      wedgeψ (F2of false 1)
    simp only [map_one]
  · change Monoid.PushoutI.of (φ := higmanφ) false (Monoid.PushoutI.of (φ := tripleφ) true 1) =
      wedgeψ (F2of true 1)
    simp only [map_one]
  · change Monoid.PushoutI.of false (Monoid.PushoutI.of true s⁻¹) =
      wedgeψ (F2of true (Multiplicative.ofAdd (-1)))
    rw [F2of_neg, map_inv wedgeψ, show F2of true (Multiplicative.ofAdd 1) = e₁ from rfl, wedgeψ,
      MonoidHom.comp_apply, embed_e₁, w, map_inv, map_inv]
  · change Monoid.PushoutI.of false (Monoid.PushoutI.of false b⁻¹) =
      wedgeψ (F2of false (Multiplicative.ofAdd (-1)))
    rw [F2of_neg, map_inv wedgeψ, show F2of false (Multiplicative.ofAdd 1) = e₀ from rfl, wedgeψ,
      MonoidHom.comp_apply, embed_e₀, u, map_inv, map_inv]

theorem mem_range_wedgeHop (y : hopCode.Space) :
    y ∈ range wedgeHopEmb ↔ wedgeHopMask.testBit y.val = true :=
  mem_range_tableEmb wedgeHop_check (inv := wedgeHopInv) (by decide +kernel) y

theorem isCocycle_hopLabel : IsCocycle hopLabel :=
  isCocycle_of_charts isCocycle_xaLabel xaHop (fun i ↦ Monoid.PushoutI.of (φ := higmanφ) i)
    pullLabel_xaHop upper_xaHop fun a ↦ (cover_xaHop a).elim (⟨false, ·⟩) (⟨true, ·⟩)

/-- The opposite Higman model, glued from two unions of two blocks along a wedge. -/
def hopGlue : Glue isCocycle_xaLabel isCocycle_wedgeLabel isCocycle_hopLabel where
  f := xaHop
  g := wedgeHopEmb
  ψ := wedgeψ
  ψ_injective := (Monoid.PushoutI.of_injective higmanφ_injective false).comp embed_injective
  φ_injective := higmanφ_injective
  pull_f := pullLabel_xaHop
  pull_g := pullLabel_wedgeHop
  isOpen i := Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun _ _ hab ha ↦
    upper_xaHop i _ _ hab ha
  cover := eq_univ_of_forall cover_xaHop
  inter := by
    ext y
    rw [mem_inter_iff, mem_range_xaHop, mem_range_xaHop, mem_range_wedgeHop]
    have h : ∀ y : hopCode.Space, (xaHopAMask.testBit y.val = true ∧
        xaHopBMask.testBit y.val = true) ↔ wedgeHopMask.testBit y.val = true := by
      decide +kernel
    exact h y

theorem wedgeψ_eq_base (y : Triple.F2) : wedgeψ y = Monoid.PushoutI.base higmanφ y :=
  Monoid.PushoutI.of_apply_eq_base higmanφ false y

/-- **The holonomy of the opposite Higman model is an isomorphism** onto `HigmanModel`. -/
theorem bijective_hop (x : hopCode.Space) :
    Bijective (loopHom (holonomy isCocycle_hopLabel) x) :=
  hopGlue.bijective bijective_xa (TreeData.rootPoint wedgeTree_check)
    (fun i : Bool ↦ bif i then e₁ else e₀) (fun _ _ h ↦ F2_hom_ext (h false) (h true))
    (fun i ↦ by
      cases i
      · exact ⟨_, (congrArg wedgeψ wedge_hol_e₀).trans (wedgeψ_eq_base _)⟩
      · exact ⟨_, (congrArg wedgeψ wedge_hol_e₁).trans (wedgeψ_eq_base _)⟩) x

instance : PathConnectedSpace hopCode.Space := hopGlue.pathConnectedSpace

/-- **The fundamental group of the opposite Higman model is Higman's group.** -/
noncomputable def hopPi1 (x : hopCode.Space) : FundamentalGroup hopCode.Space x ≃* HigmanGroup :=
  (MulEquiv.ofBijective _ (bijective_hop x)).trans higmanEquiv.symm

/-- **The opposite Higman model is aspherical.** -/
instance asphericalSpace_hop : AsphericalSpace hopCode.Space :=
  hopGlue.asphericalSpace bijective_xa bijective_wedge hurewiczAcyclic

end TopologyByExample.FinitePoset.HigmanAspherical
