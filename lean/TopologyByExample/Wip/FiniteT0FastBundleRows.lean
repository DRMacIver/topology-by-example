/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastBundleTransfer
public import TopologyByExample.Wip.FiniteT0FastBundleMaps
public import TopologyByExample.Wip.FiniteT0FastBundleHomology
public import TopologyByExample.Wip.FiniteT0SmallBundle
public import TopologyByExample.Wip.FiniteT0FastPerfectModel
public import TopologyByExample.Wip.FiniteT0FastAcyclicCollapse
public import TopologyByExample.Wip.FiniteT0Concrete
public import TopologyByExample.Wip.FiniteT0FastRigidSemi
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A rationally acyclic aspherical order with perfect fundamental group

Attach an acyclic Higman model to the seventy-point bundle along its
section. The section splits and the other map is injective on fundamental
groups. The resulting cylinder is aspherical. Its beat core has 167 points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

namespace TopologyByExample.FinitePoset.BundleAttachment

open DoubleCylinder SmallOrders Pi1Cert.Examples HigmanAspherical CWComplexes FiniteT0

set_option maxRecDepth 16000

private abbrev Joint := DoubleCylinder bundleCircle FreeSeam.attachment

private def number : Joint → raw.Space
  | left x => ⟨x.val, Nat.lt_trans x.lt (by decide : bundle.n < raw.n)⟩
  | right y => ⟨70 + y.val, Nat.lt_trans (Nat.add_lt_add_left y.lt 70)
      (by decide : 70 + hopCode.n < raw.n)⟩
  | mid a => ⟨231 + a.val, Nat.add_lt_add_left a.lt 231⟩

private theorem reflects (x y : Joint) : number x ≤ number y ↔ x ≤ y := by
  have hl : ∀ a : bundle.Space, raw.row a.val = bundle.row a.val := by decide +kernel
  have hr : ∀ a : hopCode.Space, raw.row (70 + a.val) = hopCode.row a.val <<< 70 := by
    decide +kernel
  cases x <;> cases y <;>
    simp only [show ∀ a b : Joint, a ≤ b ↔ rel a b from fun _ _ ↦ Iff.rfl, rel]
  · simp only [Code.le_iff_testBit, number, hl]
  · rename_i x y
    have hx : x.val < 70 := x.lt
    simp only [Code.le_iff_testBit, number, hr, Nat.testBit_shiftLeft, hx.not_ge]
    simp
  · decide +revert +kernel
  · rename_i x y
    have h : ∀ a : bundle.Space, bundle.row a.val < 2 ^ 70 := by decide +kernel
    rw [Code.le_iff_testBit]
    simp only [number, hl]
    exact iff_of_false (by rw [Nat.testBit_lt_two_pow
      ((h y).trans_le (Nat.pow_le_pow_right (by decide) (Nat.le_add_right _ _)))]; decide) id
  · simp [Code.le_iff_testBit, number, hr, Nat.testBit_shiftLeft]
  all_goals decide +revert +kernel

private def order : Joint ≃o raw.Space := by
  have inj : Function.Injective number := fun x y e ↦
    le_antisymm ((reflects x y).mp e.le) ((reflects y x).mp e.ge)
  have surj : Function.Surjective number := by
    intro i
    by_cases h : i.val < 70
    · exact ⟨left ⟨i.val, h⟩, rfl⟩
    by_cases k : i.val < 231
    · refine ⟨right ⟨i.val - 70, show i.val - 70 < 161 by omega⟩, Code.Space.ext ?_⟩
      change 70 + (i.val - 70) = i.val
      omega
    have hi : i.val < 235 := i.lt
    refine ⟨mid ⟨i.val - 231, show i.val - 231 < 4 by omega⟩, Code.Space.ext ?_⟩
    change 231 + (i.val - 231) = i.val
    omega
  exact ⟨Equiv.ofBijective number ⟨inj, surj⟩, reflects _ _⟩

theorem core_aspherical : AsphericalSpace core.Space := by
  have := circle4_pathConnectedSpace
  have := Bundle.aspherical
  have : AsphericalSpace circle4Code.Space := asphericalSpace_of_heightAtMostOne (by decide)
  let x := Classical.arbitrary circle4Code.Space
  have ha : AsphericalSpace Joint :=
    DoubleCylinder.aspherical _ _ x (bundleCircle_injective x) (FreeSeam.attachment_injective x)
  obtain ⟨e⟩ := hom
  exact (asphericalSpace_iff_of_homotopyEquiv
    (e.trans (homeomorphOfOrderIso order).symm.toHomotopyEquiv)).mpr ha

assert_standard_axioms core_aspherical

open HomologyCert.BundleCone CategoryTheory McCord

private abbrev K := Cone bundleCircle

private def idx : K → code.Space
  | left x => ⟨x.val, Nat.lt_trans x.lt (by decide : bundle.n < code.n)⟩
  | right _ => ⟨70, by decide⟩
  | mid a => ⟨71 + a.val, Nat.add_lt_add_left a.lt 71⟩

private def coneOrder : K ≃o code.Space := by
  have hr (x y : K) : idx x ≤ idx y ↔ x ≤ y := by
    cases x <;> cases y <;>
      simp only [show ∀ a b : K, a ≤ b ↔ rel a b from fun _ _ ↦ Iff.rfl, rel] <;>
      decide +revert +kernel
  have inj : Function.Injective idx := fun x y e ↦ le_antisymm ((hr x y).mp e.le) ((hr y x).mp e.ge)
  have surj : Function.Surjective idx := by
    intro i
    have h : ∀ j : code.Space, (∃ x, idx (left x) = j) ∨
        idx (right PUnit.unit) = j ∨ ∃ a, idx (mid a) = j := by decide +kernel
    rcases h i with ⟨x, hx⟩ | he | ⟨a, ha⟩
    · exact ⟨_, hx⟩
    · exact ⟨_, he⟩
    · exact ⟨_, ha⟩
  exact ⟨Equiv.ofBijective idx ⟨inj, surj⟩, hr _ _⟩

private def jointEquiv : ContinuousMap.HomotopyEquiv w000.Space Joint :=
  hom.some.trans (homeomorphOfOrderIso order).symm.toHomotopyEquiv

private def compare (R : Type) [CommRing R]
    (hv : ∀ n, 1 ≤ n → Subsingleton (SingularHomology R hopCode.Space n)) (n : ℕ) :
    SingularHomology R w000.Space n ≃ₗ[R] SingularHomology R code.Space n := by
  let f := collapse bundleCircle FreeSeam.attachment
  have := (quasiIso_concreteSingularChainMap_iff R f).mp (collapse_iso _ _ R hv) n
  exact (homotopyEquivSingularHomologyEquiv R jointEquiv n).trans
    ((asIso (singularHomologyMap R f n)).toLinearEquiv.trans
      (homotopyEquivSingularHomologyEquiv R (homeomorphOfOrderIso coneOrder).toHomotopyEquiv n))

theorem realises : w000.RealisesWord32 1419256000 := by
  have := circle4_pathConnectedSpace
  have := hop_acyclic
  have := connected bundleCircle FreeSeam.attachment
  have := pathConnectedSpace_of_homotopyEquiv jointEquiv
  have ha : AsphericalSpace w000.Space := core_aspherical
  let e := compare ℤ hop_acyclic.vanish
  have hq : RationallyAcyclicSpace w000.Space := by
    refine ⟨inferInstance, fun n hn ↦ ?_⟩
    have := (agrees.rationallyAcyclic.mpr rfl).vanish n hn
    exact (compare ℚ (acyclic_rationallyAcyclic (h := hop_acyclic)).vanish n).injective.subsingleton
  have h1 : TrivialFirstHomologySpace w000.Space := by
    have := (agrees.trivialFirstHomology.mpr rfl).out
    exact ⟨(e 1).injective.subsingleton⟩
  have nt : ¬ TorsionFreeHomologySpace w000.Space := by
    intro h
    apply Bool.false_ne_true
    apply agrees.torsionFreeHomology.mp
    refine ⟨fun n y k hk hky ↦ ?_⟩
    have h0 : k • (e n).symm y = 0 := by rw [← map_nsmul, hky, map_zero]
    exact (e n).symm.injective (by rw [map_zero]; exact h.out n _ k hk h0)
  have nh : ¬ AcyclicSpace w000.Space := fun _ ↦ nt acyclic_torsionFreeHomology
  have ns : ¬ SimplyConnectedSpace w000.Space := fun _ ↦
    nh (TopologyByExample.acyclic_of_simplyConnected_aspherical ha)
  have nf : ¬ FiniteFundamentalGroupSpace w000.Space :=
    fun _ ↦ ns simplyConnectedSpace_of_aspherical_of_finiteFundamentalGroup
  have na : ¬ AbelianFundamentalGroupSpace w000.Space :=
    fun _ ↦ nf finiteFundamentalGroup_of_rationallyAcyclic_of_abelian
  have h : (⟨false, true, false, false, true, false, true, false, true⟩ :
      HomotopyValues).Agrees w000.Space :=
    ⟨iff_of_false ns Bool.false_ne_true, iff_of_true ha rfl,
      iff_of_false na Bool.false_ne_true, iff_of_false nf Bool.false_ne_true,
      iff_of_true torsionFreeFundamentalGroupSpace_of_aspherical rfl,
      iff_of_false nh Bool.false_ne_true, iff_of_true hq rfl,
      iff_of_false nt Bool.false_ne_true, iff_of_true h1 rfl⟩
  exact Code.realisesWord32_of_realisesWord
    (w000_realises (fixedPointProperty_of_rationallyAcyclicSpace _)) rfl rfl h rfl

/-- The rigid, nonsemiregular core, with no auxiliary marking points. -/
@[expose] def witnessModel : Certified 1419256000 := .ofCode realises

theorem witness : wordRow32 1419256000 ∈ realisedRows := witnessModel.mem

assert_standard_axioms witness

open Rigidify FastCap Decoration

theorem noBeat : ∀ x : w000.Space, IsMax x → ¬ IsDownBeatPoint x := by
  have hb := Code.hasNoBeatPointIn_of_coreCheck w000_ups
    (t := 2 ^ w000.n - 1) (by decide +kernel)
  rw [Code.maskSet_full] at hb
  exact fun x _ h ↦ hb x (Finset.mem_univ x) (Or.inl ((isDownBeatPointIn_univ_iff x).mpr h))

/-- The beat core needs only upper leaves to make it semiregular. -/
@[expose] def semiModel : Certified 1419257024 := by
  let p := FinitePoset.Model.ofCode w000
  refine ⟨p.decorate {x | ¬ IsMax x} (fun x ↦ @instDecidableNot _ (p.maxDec x)), ?_⟩
  let m : Marking w000.Space true [] :=
    ⟨Equiv.refl _, fun _ _ ↦ Iff.rfl, fun _ ↦ rfl, fun _ ↦ iff_of_true rfl rfl,
      by simp, fun f hf _ x ↦ Or.inl (rigidSpace_iff.mp w000_rigid f hf x)⟩
  let final := m.semi noBeat
  let S := {x : w000.Space | ¬ IsMax x}
  have rig : OrderRigid (Decoration w000.Space S) := fun e he x ↦
    (final.orbit e he (by simp) x).elim id (fun h ↦ h.trans ((final.fixed x).mpr rfl))
  have fp : OrderAutomorphismFixedPointProperty (Decoration w000.Space S) :=
    fun e he ↦ ⟨of ⟨0, by decide⟩, rig e he _⟩
  have h := decorated (S := S) (rig := true) (ab := true) (semi := true) (hf := true)
    (r := wordRow32 1419256000) realises rfl rfl (iff_of_true rig rfl)
    (iff_of_true final.commutes rfl) (iff_of_true (Decoration.semiregularSpace fun _ ↦ Iff.rfl) rfl)
    (iff_of_true fp rfl)
  rw [semi_eq] at h
  exact h

theorem semi : wordRow32 1419257024 ∈ realisedRows := semiModel.mem

assert_standard_axioms semi

end TopologyByExample.FinitePoset.BundleAttachment
