/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastCylinderGlue
public import TopologyByExample.Wip.FiniteT0FastPerfectRows
public import TopologyByExample.Wip.FiniteT0FullAsphericalTorsionFinite
public import TopologyByExample.Wip.FiniteT0FastRationalEuler
public import TopologyByExample.Wip.FiniteT0FastDoubleTransfer
public import TopologyByExample.Wip.FiniteT0FastDoubleMaps
public import TopologyByExample.Wip.FiniteT0FastSeparate
import TopologyByExample.Slices.FiniteT0.DimensionRules
import TopologyByExample.Slices.FiniteT0.VanKampenCover
import TopologyByExample.Crosswalk.AssertDecl

/-!
# An aspherical homology two-sphere with a free involution

Glue two acyclic Higman spaces by a double mapping cylinder over a circle.
Both attaching maps are injective on fundamental groups, so the union is
aspherical. Mayer-Vietoris shifts the homology of the circle up one degree.
Precomposing the second map with a half-turn lets the involution exchange
the ends and act freely on the central circle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.DoubleCylinder.HigmanDouble

open Pi1Cert.Examples HigmanAspherical FreeSeam SphereProduct PerfectWedge
open FiniteT0 CWComplexes UpperBound CrossMV

/-- Half-turn of the attaching circle. -/
@[expose] def halfTurn : circle4Code.Space →o circle4Code.Space :=
  ⟨circleFrame.swap, fun _ _ h ↦ (circleFrame.order _ _).mpr h⟩

/-- The second copy receives the reversed pair of points at each level. -/
@[expose] def other := attachment.comp halfTurn

/-- The central circle and the two ends. -/
abbrev Space := DoubleCylinder attachment other

local instance : PathConnectedSpace circle4Code.Space := circle4_pathConnectedSpace
local instance : PathConnectedSpace Space := connected _ _

private theorem asp : AsphericalSpace Space := by
  have : AsphericalSpace circle4Code.Space := asphericalSpace_of_heightAtMostOne (by decide +kernel)
  let a := Classical.arbitrary circle4Code.Space
  let e : circle4Code.Space ≃o circle4Code.Space :=
    ⟨⟨circleFrame.swap, circleFrame.swap, circleFrame.twice, circleFrame.twice⟩,
      circleFrame.order _ _⟩
  let h := homeomorphOfOrderIso e
  let m := Homeomorph.fundamentalGroupMulEquiv h a
  refine aspherical _ _ a (attachment_injective a) ?_
  have eq (x : FundamentalGroup circle4Code.Space a) :
      FundamentalGroup.map (continuousMap other) a x =
        FundamentalGroup.map (continuousMap attachment) (h a) (m x) := by
    change _ = FundamentalGroup.map (continuousMap attachment) (h a)
      (FundamentalGroup.mapOfEq h.toContinuousMap
      (rfl : h.toContinuousMap a = h a) x)
    rw [FundamentalGroup.mapOfEq_apply]
    obtain ⟨q⟩ := x
    refine Quotient.inductionOn q fun γ ↦ ?_
    rfl
  intro x y he
  rw [eq, eq] at he
  exact m.injective (attachment_injective _ he)

private theorem homology : TrivialFirstHomologySpace Space ∧ TorsionFreeHomologySpace Space := by
  let e := homeomorphOfOrderIso (overlap attachment other)
  have := pathConnectedSpace_of_homotopyEquiv e.symm.toHomotopyEquiv
  have hu := open_left attachment other
  have hv := open_right attachment other
  have hc := cover attachment other
  have a := (acyclicSpace_iff_of_homotopyEquiv (first attachment other).equiv).mpr hop_acyclic
  have b := (acyclicSpace_iff_of_homotopyEquiv (second attachment other).equiv).mpr hop_acyclic
  have := a.vanish 1 le_rfl
  have := b.vanish 1 le_rfl
  have h1 : Subsingleton (SingularHomology ℤ Space 1) :=
    vanish hu hv hc 0 (injective_zero ℤ) (fun y ↦ ⟨0, Subsingleton.elim _ y⟩)
  refine ⟨⟨h1⟩, ⟨fun n x k hk h ↦ ?_⟩⟩
  have aux (f : SingularHomology ℤ Space n ≃ₗ[ℤ] ℤ) : x = 0 := by
    apply f.injective
    have hz := congrArg f h
    rw [map_nsmul, map_zero, nsmul_eq_mul] at hz
    exact ((mul_eq_zero.mp hz).resolve_left (by exact_mod_cast hk)).trans (map_zero f).symm
  match n with
  | 0 => exact aux (pathConnectedSingularHomologyZeroEquiv ℤ)
  | 1 => exact h1.elim _ _
  | n + 2 =>
    have := a.vanish (n + 1) (by omega)
    have := b.vanish (n + 1) (by omega)
    have := a.vanish (n + 2) (by omega)
    have := b.vanish (n + 2) (by omega)
    let f := (shift (R := ℤ) hu hv hc (n + 1)).trans
      (homotopyEquivSingularHomologyEquiv ℤ e.symm.toHomotopyEquiv _)
    cases n with
    | zero => exact aux (f.trans (CircleProduct.first ℤ))
    | succ n =>
      have := CircleProduct.higher ℤ (n + 1) (by omega)
      exact f.injective (Subsingleton.elim _ _)

theorem piece : PerfectWedge.Piece Space true 2 := by
  have := asp
  have := t0Space_of_isUpperSet (α := Space)
  have eu : eulerNumber Space = 2 := by
    have := hop_acyclic
    have he : eulerNumber hopCode.Space = 1 := JoinRows.rational_euler acyclic_rationallyAcyclic
    rw [DoubleCylinder.euler, he, Code.eulerNumber_space]
    decide +kernel
  obtain ⟨h1, tf⟩ := homology
  have nq : ¬ RationallyAcyclicSpace Space := fun h ↦ by
    have := JoinRows.rational_euler h
    omega
  have nh : ¬ AcyclicSpace Space := fun _ ↦ nq acyclic_rationallyAcyclic
  have ns : ¬ SimplyConnectedSpace Space :=
    fun _ ↦ nh (TopologyByExample.acyclic_of_simplyConnected_aspherical asp)
  have nf : ¬ FiniteFundamentalGroupSpace Space :=
    fun _ ↦ ns simplyConnectedSpace_of_aspherical_of_finiteFundamentalGroup
  have na : ¬ AbelianFundamentalGroupSpace Space :=
    fun _ ↦ nf finiteFundamentalGroup_of_abelian_of_trivialFirstHomology
  refine ⟨inferInstance, ?_, eu, fun _ ↦ na
    (dimAtMostOneSpace_trivialFirstHomology_abelianFundamentalGroup
      doubleOverlapCoverFreeFundamentalGroup)⟩
  exact ⟨iff_of_false ns Bool.false_ne_true, iff_of_true asp rfl,
    iff_of_false na Bool.false_ne_true,
    iff_of_false nf Bool.false_ne_true,
    iff_of_true torsionFreeFundamentalGroupSpace_of_aspherical rfl,
    iff_of_false nh Bool.false_ne_true, iff_of_false nq Bool.false_ne_true,
    iff_of_true tf rfl, iff_of_true h1 rfl⟩

assert_standard_axioms piece

open DoubleCylinder

set_option maxRecDepth 16000

private def number : Space → raw.Space
  | left x => ⟨x.val, Nat.lt_trans x.lt (by decide : hopCode.n < raw.n)⟩
  | right y => ⟨161 + y.val, Nat.lt_trans (Nat.add_lt_add_left y.lt 161)
      (by decide : 161 + hopCode.n < raw.n)⟩
  | mid a => ⟨322 + a.val, Nat.add_lt_add_left a.lt 322⟩

private theorem reflects (x y : Space) : number x ≤ number y ↔ x ≤ y := by
  have hl : ∀ a : hopCode.Space, raw.row a.val = hopCode.row a.val := by decide +kernel
  have hr : ∀ a : hopCode.Space, raw.row (161 + a.val) = hopCode.row a.val <<< 161 := by
    decide +kernel
  cases x <;> cases y <;>
    simp only [show ∀ a b : Space, a ≤ b ↔ rel a b from fun _ _ ↦ Iff.rfl, rel]
  · simp only [Code.le_iff_testBit, number, hl]
  · rename_i x y
    have hx : x.val < 161 := x.lt
    simp only [Code.le_iff_testBit, number, hr, Nat.testBit_shiftLeft, hx.not_ge]
    simp
  · decide +revert +kernel
  · rename_i x y
    have h : ∀ a : hopCode.Space, hopCode.row a.val < 2 ^ 161 := by decide +kernel
    rw [Code.le_iff_testBit]
    simp only [number, hl]
    exact iff_of_false (by rw [Nat.testBit_lt_two_pow
      ((h y).trans_le (Nat.pow_le_pow_right (by decide) (Nat.le_add_right _ _)))]; decide) id
  · simp [Code.le_iff_testBit, number, hr, Nat.testBit_shiftLeft]
  all_goals decide +revert +kernel

private noncomputable def order : Space ≃o raw.Space := by
  have inj : Function.Injective number := fun x y e ↦
    le_antisymm ((reflects x y).mp e.le) ((reflects y x).mp e.ge)
  have surj : Function.Surjective number := by
    intro i
    by_cases h : i.val < 161
    · exact ⟨left ⟨i.val, h⟩, rfl⟩
    by_cases k : i.val < 322
    · refine ⟨right ⟨i.val - 161, show i.val - 161 < 161 by omega⟩, Code.Space.ext ?_⟩
      change 161 + (i.val - 161) = i.val
      omega
    have hi : i.val < 326 := i.lt
    refine ⟨mid ⟨i.val - 322, show i.val - 322 < 4 by omega⟩, Code.Space.ext ?_⟩
    change 322 + (i.val - 322) = i.val
    omega
  exact ⟨Equiv.ofBijective number ⟨inj, surj⟩, reflects _ _⟩


theorem realises : w000.RealisesWord32 1686118528 := by
  let e : ContinuousMap.HomotopyEquiv w000.Space Space :=
    hom.some.trans (homeomorphOfOrderIso order).symm.toHomotopyEquiv
  exact Code.realisesWord32_of_realisesWord w000_realises rfl rfl
    (piece.homotopy.of_homotopyEquiv e) rfl

/-- The reduced double with its free involution. -/
@[expose] def witnessModel : Certified 1686118528 := .ofCode realises

theorem witness : wordRow32 1686118528 ∈ realisedRows := witnessModel.mem

assert_standard_axioms witness

open MapSearch MapSearch.Problem Rigidify FastCap Decoration

theorem alternatives (f : Equiv.Perm w000.Space) (hf : PreservesOrder f) :
    (∀ x, f x = x) ∨ ∀ x, (f x).val = getL w000Moving x.val := by
  obtain ⟨g, hg, he⟩ := exists_accepted_of_run w000_autRun
    (isModel_of_matches w000_autMatches) rfl rfl hf
  have acc : w000Aut.accepted = [List.range 190, w000Moving] := by decide +kernel
  rw [acc, List.mem_cons, List.mem_singleton] at hg
  rcases hg with rfl | rfl
  · have hi : ∀ a : w000.Space, getL (List.range 190) a.val = a.val := by decide +kernel
    exact Or.inl fun a ↦ Code.Space.ext ((he a).trans (hi a))
  · exact Or.inr he

theorem freeMark :
    ∃ m : Marking w000.Space false [], ∀ x, (m.e x).val = getL w000Moving x.val := by
  have hn : ¬ OrderAutomorphismFixedPointProperty w000.Space :=
    fun h ↦ w000_hfpp (homeomorphismFixedPointProperty_iff.mpr h)
  unfold OrderAutomorphismFixedPointProperty at hn
  push Not at hn
  obtain ⟨e, he, free⟩ := hn
  have mov := (alternatives e he).resolve_left (fun h ↦ free ⟨0, by decide⟩ (h _))
  have twice : ∀ a : w000.Space, getL w000Moving (getL w000Moving a.val) = a.val := by
    decide +kernel
  refine ⟨⟨e, he, fun a ↦ Code.Space.ext ?_, fun a ↦ iff_of_false (free a) Bool.false_ne_true,
    by simp, ?_⟩, mov⟩
  · rw [mov, mov, twice]
  intro f hf _ a
  exact (alternatives f hf).imp (fun h ↦ h a)
    (fun h ↦ Code.Space.ext ((h a).trans (mov a).symm))

theorem beatFree (x : w000.Space) : ¬ IsBeatPoint x := by
  have hb := Code.hasNoBeatPointIn_of_coreCheck w000_ups
    (t := 2 ^ w000.n - 1) (by decide +kernel)
  rw [Code.maskSet_full] at hb
  exact fun h ↦ hb x (Finset.mem_univ x) ((isBeatPointIn_univ_iff x).mpr h)

theorem noBeat (x : w000.Space) (_ : IsMax x) : ¬ IsDownBeatPoint x :=
  fun h ↦ beatFree x (Or.inl h)

/-- Completing the core with upper leaves preserves its free symmetry. -/
@[expose] def semiModel : Certified 1686119552 := by
  let p := FinitePoset.Model.ofCode w000
  refine ⟨p.decorate {x | ¬ IsMax x} (fun x ↦ @instDecidableNot _ (p.maxDec x)), ?_⟩
  obtain ⟨m, _⟩ := freeMark
  let a := m.semi noBeat
  let S := {x : w000.Space | ¬ IsMax x}
  have nr : ¬ OrderRigid (Decoration w000.Space S) := fun h ↦
    Bool.false_ne_true ((a.fixed _).mp (h a.e a.order (of ⟨0, by decide⟩)))
  have nf : ¬ OrderAutomorphismFixedPointProperty (Decoration w000.Space S) := by
    intro h
    obtain ⟨x, hx⟩ := h a.e a.order
    exact Bool.false_ne_true ((a.fixed x).mp hx)
  have eq : decoratedRow (wordRow32 1686118528) false true true false = wordRow32 1686119552 := by
    funext i
    fin_cases i <;> rfl
  unfold FinitePoset.Model.Realises
  rw [← eq]
  exact decorated (S := S) (rig := false) (ab := true) (semi := true) (hf := false)
    (r := wordRow32 1686118528) realises rfl rfl (iff_of_false nr Bool.false_ne_true)
    (iff_of_true a.commutes rfl) (iff_of_true (Decoration.semiregularSpace fun _ ↦ Iff.rfl) rfl)
    (iff_of_false nf Bool.false_ne_true)

theorem semi : wordRow32 1686119552 ∈ realisedRows := semiModel.mem

/-- Select the lower numbered member of each orbit. -/
@[expose] def chosen (x : w000.Space) : Bool := decide (x.val < getL w000Moving x.val)

/-- Mark half the points before completing the order to break the involution. -/
@[expose] def separateModel : Certified 1687168192 := by
  let p := FinitePoset.Model.ofCode w000
  refine ⟨Separate.model p {x | chosen (OrderDual.ofDual x) = true}
    (fun x ↦ inferInstanceAs (Decidable (chosen (OrderDual.ofDual x) = true))), ?_⟩
  obtain ⟨m, move⟩ := freeMark
  have hs : ∀ x : w000.Space, chosen (m.e x) = true ↔ chosen x ≠ true := by
    intro x
    unfold chosen
    rw [move]
    revert x
    decide +kernel
  have pc : PreconnectedSpace w000.Space := (realises 13).mpr rfl
  unfold FinitePoset.Model.Realises
  rw [show wordRow32 1687168192 = decoratedRow (wordRow32 1686118528) true true true true by
    funext i
    fin_cases i <;> rfl]
  exact Separate.agrees (S := {x | chosen (OrderDual.ofDual x) = true})
    (r := wordRow32 1686118528) realises rfl rfl rfl m (fun x ↦ hs (OrderDual.ofDual x))
    noBeat (fun x _ h ↦ beatFree (OrderDual.ofDual x) (Or.inr h))

theorem separate : wordRow32 1687168192 ∈ realisedRows := separateModel.mem

assert_standard_axioms semi
assert_standard_axioms separate

end TopologyByExample.FinitePoset.DoubleCylinder.HigmanDouble
