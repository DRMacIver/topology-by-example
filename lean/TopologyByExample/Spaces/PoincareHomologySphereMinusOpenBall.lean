/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.Pi1CertificatesPart01
public import TopologyByExample.Slices.FiniteT0.HomologyCertificatesPart02
public import TopologyByExample.Slices.FiniteT0.McCord
public import TopologyByExample.Slices.FiniteT0.McCordLift

/-!
# Acyclic 2-complex with binary icosahedral fundamental group

The geometric realization of the order complex of the 77-point finite poset
`icosahedralCode` is a compact metrizable 2-dimensional finite simplicial complex
(homotopy equivalent to the Poincaré homology sphere minus an open 3-ball).
Its fundamental group is the binary icosahedral group of order 120, and its
reduced integral singular homology vanishes in every degree.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology CategoryTheory
open TopologyByExample.FinitePoset
open TopologyByExample.FinitePoset.Pi1Cert.Examples
open TopologyByExample.FinitePoset.HomologyCert

namespace TopologyByExample.PoincareMinusBall

/-- The forward label bijection from `icosahedralCode` to `Icosahedral.code`. -/
private def fwdList : List ℕ :=
  [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43,
   10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29,
   30, 31, 32, 33, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59,
   60, 61, 62, 63, 64, 65, 66, 67, 70, 69, 74, 75, 68, 72, 73, 71, 76]

/-- The inverse label bijection from `Icosahedral.code` to `icosahedralCode`. -/
private def invList : List ℕ :=
  [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29,
   30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 10, 11, 12, 13, 14, 15,
   16, 17, 18, 19, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59,
   60, 61, 62, 63, 64, 65, 66, 67, 72, 69, 68, 75, 73, 74, 70, 71, 76]

/-- Boolean check that `fwdList` and `invList` give an order isomorphism between
`icosahedralCode` and `Icosahedral.code`. -/
private def isoCheck : Bool :=
  let n := icosahedralCode.n
  (Icosahedral.code.n == n) &&
  (List.range n).all (fun i ↦
    let fi := fwdList.getD i n
    let gi := invList.getD i n
    (fi < n) && (gi < n) &&
    (invList.getD fi n == i) && (fwdList.getD gi n == i) &&
    (List.range n).all (fun j ↦
      let fj := fwdList.getD j n
      ((icosahedralCode.row j).testBit i == (Icosahedral.code.row fj).testBit fi)))

private theorem isoCheck_eq_true : isoCheck = true := by decide +kernel

private theorem isoCheck_spec :
    (∀ i < icosahedralCode.n,
      fwdList.getD i icosahedralCode.n < Icosahedral.code.n ∧
      invList.getD i icosahedralCode.n < icosahedralCode.n ∧
      invList.getD (fwdList.getD i icosahedralCode.n) icosahedralCode.n = i ∧
      fwdList.getD (invList.getD i icosahedralCode.n) icosahedralCode.n = i ∧
      ∀ j < icosahedralCode.n,
        (icosahedralCode.row j).testBit i =
          (Icosahedral.code.row (fwdList.getD j icosahedralCode.n)).testBit
            (fwdList.getD i icosahedralCode.n)) := by
  have h := isoCheck_eq_true
  simp only [isoCheck, Bool.and_eq_true, beq_iff_eq, List.all_eq_true, List.mem_range,
    decide_eq_true_eq] at h
  obtain ⟨hn, hall⟩ := h
  intro i hi
  obtain ⟨⟨⟨⟨hfi, hgi⟩, hinv⟩, hfwd⟩, hord⟩ := hall i hi
  refine ⟨hn ▸ hfi, hgi, hinv, hfwd, fun j hj ↦ hord j hj⟩

/-- Homeomorphism between the two labelings of the 77-point binary icosahedral poset. -/
private noncomputable def icosahedralCodeHomeomorph :
    icosahedralCode.Space ≃ₜ Icosahedral.code.Space :=
  homeomorphOfOrderEquiv
    { toFun := fun x ↦ ⟨fwdList.getD x.val icosahedralCode.n, (isoCheck_spec x.val x.lt).1⟩
      invFun := fun y ↦
        have hy : y.val < icosahedralCode.n := by
          have : Icosahedral.code.n = icosahedralCode.n := by decide
          exact this ▸ y.lt
        ⟨invList.getD y.val icosahedralCode.n, (isoCheck_spec y.val hy).2.1⟩
      left_inv := fun x ↦ Code.Space.ext (isoCheck_spec x.val x.lt).2.2.1
      right_inv := fun y ↦ by
        have hy : y.val < icosahedralCode.n := by
          have : Icosahedral.code.n = icosahedralCode.n := by decide
          exact this ▸ y.lt
        exact Code.Space.ext (isoCheck_spec y.val hy).2.2.2.1 }
    (fun a b ↦ by
      simp only [Code.le_iff_testBit]
      rw [(isoCheck_spec a.val a.lt).2.2.2.2 b.val b.lt]
      rfl)

/-- The 77-point binary icosahedral finite T₀ space is acyclic. -/
theorem icosahedralCode_acyclic : AcyclicSpace icosahedralCode.Space :=
  (Homeomorph.acyclicSpace_iff icosahedralCodeHomeomorph).mpr
    (Icosahedral.agrees.acyclic.mpr rfl)

/-- The 77-point binary icosahedral finite T₀ space has a finite fundamental group. -/
theorem icosahedralCode_finiteFundamentalGroup :
    FiniteFundamentalGroupSpace icosahedralCode.Space :=
  icosahedral_pi1Values.finiteFundamentalGroup.mpr rfl

/-- The 77-point binary icosahedral finite T₀ space is not simply connected. -/
theorem icosahedralCode_not_simplyConnected :
    ¬ SimplyConnectedSpace icosahedralCode.Space :=
  fun h ↦ Bool.false_ne_true (icosahedral_pi1Values.simplyConnected.mp h)

/-- The 77-point binary icosahedral finite T₀ space has a nonabelian fundamental group. -/
theorem icosahedralCode_not_abelianFundamentalGroup :
    ¬ AbelianFundamentalGroupSpace icosahedralCode.Space :=
  fun h ↦ Bool.false_ne_true (icosahedral_pi1Values.abelianFundamentalGroup.mp h)

/-- A homeomorphism induces an isomorphism of fundamental groups at corresponding basepoints. -/
noncomputable def homeomorphFundamentalGroupMulEquiv {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) (x : X) :
    FundamentalGroup X x ≃* FundamentalGroup Y (e x) where
  toFun := FundamentalGroup.map e.toContinuousMap x
  invFun := FundamentalGroup.mapOfEq e.symm.toContinuousMap (e.symm_apply_apply x)
  left_inv := fun ⟨q⟩ ↦ by
    refine Quotient.inductionOn q fun γ ↦ ?_
    erw [FundamentalGroup.mapOfEq_apply]
    apply congrArg End.of
    apply Quotient.sound
    refine ⟨(Path.Homotopy.refl γ).cast ?_ rfl⟩
    ext t
    exact (e.symm_apply_apply (γ t)).symm
  right_inv := fun ⟨q⟩ ↦ by
    refine Quotient.inductionOn q fun γ ↦ ?_
    change FundamentalGroup.map e.toContinuousMap x
      (FundamentalGroup.mapOfEq e.symm.toContinuousMap (e.symm_apply_apply x)
        (.of (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)))) = _
    erw [FundamentalGroup.mapOfEq_apply]
    apply congrArg End.of
    apply Quotient.sound
    refine ⟨(Path.Homotopy.refl γ).cast ?_ rfl⟩
    ext t
    exact (e.apply_symm_apply (γ t)).symm
  map_mul' := map_mul (FundamentalGroup.map e.toContinuousMap x)

/-- The geometric realization of the order complex of `icosahedralCode`, a compact
2-dimensional simplicial complex whose fundamental group is the binary icosahedral group
and whose reduced integral homology vanishes in all degrees. -/
abbrev Space : Type := FiniteT0.OrderRealization icosahedralCode.Space

/-- `Space` is path connected. -/
instance : PathConnectedSpace Space := by
  have := icosahedral_pathConnectedSpace
  exact FiniteT0.orderRealization_pathConnected icosahedralCode.Space

/-- `Space` is acyclic. -/
theorem acyclic : AcyclicSpace Space := by
  refine ⟨inferInstance, fun n hn ↦ ?_⟩
  have := icosahedralCode_acyclic.vanish n hn
  let e := FiniteT0.singularHomologyOrderRealizationEquiv icosahedralCode.Space ℤ n
  exact e.toEquiv.subsingleton

/-- The fundamental group of `Space` at any basepoint is isomorphic to the fundamental group
of `icosahedralCode.Space` at the corresponding image point. -/
noncomputable def fundamentalGroupMulEquiv (w : Space) :
    FundamentalGroup Space w ≃*
      FundamentalGroup icosahedralCode.Space
        (Topology.IsUpperSet.WithUpperSetHomeomorph (α := icosahedralCode.Space)
          (@McCord.Realization.comparison icosahedralCode.Space
            (specializationOrder icosahedralCode.Space)
            (Fintype.ofFinite icosahedralCode.Space) w)) := by
  let : PartialOrder icosahedralCode.Space := specializationOrder icosahedralCode.Space
  let : Fintype icosahedralCode.Space := Fintype.ofFinite icosahedralCode.Space
  let : Topology.IsUpperSet icosahedralCode.Space :=
    FiniteT0.isUpperSet_specializationOrder icosahedralCode.Space
  let e := Topology.IsUpperSet.WithUpperSetHomeomorph (α := icosahedralCode.Space)
  exact (@McCord.Realization.fundamentalGroupMulEquiv icosahedralCode.Space
    (specializationOrder icosahedralCode.Space)
    (Fintype.ofFinite icosahedralCode.Space) w).trans
    (homeomorphFundamentalGroupMulEquiv e _)

/-- `Space` has a finite fundamental group (isomorphic to the binary icosahedral group). -/
theorem finiteFundamentalGroup : FiniteFundamentalGroupSpace Space := by
  refine ⟨fun w ↦ ?_⟩
  have := icosahedralCode_finiteFundamentalGroup.out
    (Topology.IsUpperSet.WithUpperSetHomeomorph (α := icosahedralCode.Space)
      (@McCord.Realization.comparison icosahedralCode.Space
        (specializationOrder icosahedralCode.Space)
        (Fintype.ofFinite icosahedralCode.Space) w))
  exact Finite.of_equiv _ (fundamentalGroupMulEquiv w).symm.toEquiv

/-- `Space` is not simply connected. -/
theorem not_simplyConnected : ¬ SimplyConnectedSpace Space := by
  intro h
  have := icosahedral_pathConnectedSpace
  obtain ⟨w⟩ := (inferInstance : Nonempty Space)
  have hsub := (Pi1Cert.simplyConnectedSpace_iff_of_mulEquiv (fundamentalGroupMulEquiv w)).mp h
  exact icosahedralCode_not_simplyConnected
    ((Pi1Cert.simplyConnectedSpace_iff_of_mulEquiv (MulEquiv.refl _)).mpr hsub)

end TopologyByExample.PoincareMinusBall
