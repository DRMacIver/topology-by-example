/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastCircleProduct
public import TopologyByExample.Wip.FiniteT0FullPi1CertCircle
public import TopologyByExample.Wip.FiniteT0FullAsphericalCertGraph
public import TopologyByExample.Wip.FiniteT0FullCode
public import TopologyByExample.Slices.FiniteT0.Euler
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Products with the four-point circle

The extra homology summand shifts degree by one, so the two contributions to
the Euler characteristic cancel. The first homology gains a free summand.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.FinitePoset.CircleProduct

open Pi1Cert.Examples CWComplexes FiniteT0

private def a : circle4Code.Space := ⟨0, by decide⟩
private def b : circle4Code.Space := ⟨1, by decide⟩

private def overlap : (Ici a ∩ Ici b : Set circle4Code.Space) ≃ₜ Bool where
  toFun x := decide (x.val.val = 3)
  invFun t := if t then ⟨⟨3, by decide⟩, by decide⟩ else ⟨⟨2, by decide⟩, by decide⟩
  left_inv := by
    intro x
    apply Subtype.ext
    apply Code.Space.ext
    have hx : x.val.val = 2 ∨ x.val.val = 3 :=
      (show ∀ i : circle4Code.Space, a ≤ i → b ≤ i → i.val = 2 ∨ i.val = 3 by
        decide +kernel) x.val x.property.1 x.property.2
    rcases hx with h | h <;> simp [h]
  right_inv := by intro t; cases t <;> rfl
  continuous_toFun := by
    refine continuous_def.mpr fun s _ ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr ?_
    intro x y hxy hx
    have he : x = y := Subtype.ext <| Code.Space.ext <|
      (show ∀ i j : circle4Code.Space, a ≤ i → b ≤ i → i ≤ j → i.val = j.val by
        decide +kernel) x.val y.val x.property.1 x.property.2 hxy
    exact he ▸ hx
  continuous_invFun := continuous_of_discreteTopology

private theorem cover : Ici a ∪ Ici b = univ :=
  eq_univ_of_forall (show ∀ i : circle4Code.Space, a ≤ i ∨ b ≤ i by decide +kernel)

private theorem arcOpen (x : circle4Code.Space) : IsOpen (Ici x) :=
  Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)

private instance : ContractibleSpace (Ici a) := contractibleSpace_Ici a
private instance : ContractibleSpace (Ici b) := contractibleSpace_Ici b

/-- First homology of the four-point circle. -/
noncomputable def first (R : Type) [CommRing R] :
    SingularHomology R circle4Code.Space 1 ≃ₗ[R] R :=
  mayerVietorisH1OfBoolInter R (arcOpen a) (arcOpen b) cover overlap.toHomotopyEquiv

theorem higher (R : Type) [CommRing R] (n : ℕ) (hn : 1 ≤ n) :
    Subsingleton (SingularHomology R circle4Code.Space (n + 1)) := by
  have : Subsingleton (SingularHomology R Bool n) :=
    totallyDisconnected_singularHomology_subsingleton R hn
  exact ((mayerVietorisIsoOfContractibleCover R (arcOpen a) (arcOpen b) cover hn).trans
    (homotopyEquivSingularHomologyEquiv R overlap.toHomotopyEquiv n)).toEquiv.subsingleton

/-- The homology splitting for the four-point circle. -/
noncomputable def split (R : Type) [CommRing R] (Y : Type) [TopologicalSpace Y]
    (n : ℕ) : SingularHomology R (circle4Code.Space × Y) (n + 1) ≃ₗ[R]
      SingularHomology R Y (n + 1) × SingularHomology R Y n :=
  circleModelProdSuccEquiv R (arcOpen a) (arcOpen b) cover overlap.toHomotopyEquiv Y n

variable {Y : Type} [TopologicalSpace Y] [PathConnectedSpace Y]

local instance : PathConnectedSpace circle4Code.Space := circle4_pathConnectedSpace

private theorem noZero (R : Type) [CommRing R] [Nontrivial R]
    (h : Subsingleton (SingularHomology R (circle4Code.Space × Y) 1)) : False := by
  let e := split R Y 0
  let f := pathConnectedSingularHomologyZeroEquiv R (X := Y)
  have he := e.symm.injective (h.elim (e.symm (0, f.symm 0)) (e.symm (0, f.symm 1)))
  exact zero_ne_one (f.symm.injective (congrArg Prod.snd he))

theorem torsionFree : TorsionFreeHomologySpace (circle4Code.Space × Y) ↔
    TorsionFreeHomologySpace Y := by
  constructor
  · intro h
    constructor
    intro n x k hk hx
    let e := split ℤ Y n
    have hz : k • e.symm (0, x) = 0 := by
      rw [← map_nsmul, Prod.smul_mk, smul_zero, hx]
      exact map_zero e.symm
    have hh := h.out _ _ k hk hz
    rw [← map_zero e.symm] at hh
    exact congrArg Prod.snd (e.symm.injective hh)
  · intro h
    constructor
    intro n x k hk hx
    cases n with
    | zero =>
      let e := pathConnectedSingularHomologyZeroEquiv ℤ (X := circle4Code.Space × Y)
      have hz := congrArg e hx
      rw [map_nsmul, map_zero, nsmul_eq_mul] at hz
      exact e.injective (((mul_eq_zero.mp hz).resolve_left (by exact_mod_cast hk)).trans
        (map_zero e).symm)
    | succ n =>
      let e := split ℤ Y n
      have hz := congrArg e hx
      rw [map_nsmul, map_zero] at hz
      apply e.injective
      rw [map_zero]
      exact Prod.ext (h.out _ _ k hk (congrArg Prod.fst hz))
        (h.out _ _ k hk (congrArg Prod.snd hz))

theorem values {v : HomotopyValues} (h : v.Agrees Y) :
    (⟨false, v.aspherical, v.abelianFundamentalGroup, false, v.torsionFreeFundamentalGroup,
      false, false, v.torsionFreeHomology, false⟩ : HomotopyValues).Agrees
      (circle4Code.Space × Y) := by
  have sp := circle4_pi1Values
  have asp : AsphericalSpace circle4Code.Space :=
    asphericalSpace_of_heightAtMostOne (by decide +kernel)
  exact ⟨prod_simplyConnected_iff.trans
      (by rw [sp.simplyConnected]; simp),
    prod_aspherical_iff.trans ((and_iff_right asp).trans h.aspherical),
    prod_abelianFundamentalGroup_iff.trans
      ((and_iff_right (sp.abelianFundamentalGroup.mpr rfl)).trans h.abelianFundamentalGroup),
    prod_finiteFundamentalGroup_iff.trans (by rw [sp.finiteFundamentalGroup]; simp),
    prod_torsionFreeFundamentalGroup_iff.trans
      ((and_iff_right (sp.torsionFreeFundamentalGroup.mpr rfl)).trans
        h.torsionFreeFundamentalGroup),
    iff_of_false (fun x ↦ noZero ℤ (x.vanish 1 (by decide))) Bool.false_ne_true,
    iff_of_false (fun x ↦ noZero ℚ (x.vanish 1 (by decide))) Bool.false_ne_true,
    torsionFree.trans h.torsionFreeHomology,
    iff_of_false (fun x ↦ noZero ℤ x.out) Bool.false_ne_true⟩

open Module

theorem euler [Finite Y] [T0Space Y] : eulerNumber (circle4Code.Space × Y) = 0 := by
  let N := Nat.card (circle4Code.Space × Y) + Nat.card Y
  have hN : Nat.card Y ≤ N := by unfold N; omega
  have hP : Nat.card (circle4Code.Space × Y) ≤ 1 + N := by unfold N; omega
  have h0 := ((pathConnectedSingularHomologyZeroEquiv ℚ (X := circle4Code.Space × Y)).trans
    (pathConnectedSingularHomologyZeroEquiv ℚ (X := Y)).symm).finrank_eq
  have h1 (n : ℕ) : finrank ℚ (SingularHomology ℚ (circle4Code.Space × Y) (1 + n)) =
      finrank ℚ (SingularHomology ℚ Y (1 + n)) + finrank ℚ (SingularHomology ℚ Y n) := by
    have := moduleFinite_ratHomology (X := Y) n
    have := moduleFinite_ratHomology (X := Y) (n + 1)
    rw [add_comm 1 n, (split ℚ Y n).finrank_eq, Module.finrank_prod]
  calc
    _ = ratEulerSum (circle4Code.Space × Y) (1 + N) := (ratEulerSum_eq_eulerNumber hP).symm
    _ = ratEulerSum Y (1 + N) - ratEulerSum Y N := by
      unfold ratEulerSum
      rw [Finset.sum_range_add, Finset.sum_range_add _ 1 N, add_sub_assoc,
        ← Finset.sum_sub_distrib]
      congr 1
      · simp [h0]
      refine Finset.sum_congr rfl fun n _ ↦ ?_
      rw [h1, Nat.cast_add, mul_add, pow_add]
      ring
    _ = _ := by rw [ratEulerSum_eq_eulerNumber (by omega : Nat.card Y ≤ 1 + N),
      ratEulerSum_eq_eulerNumber hN, sub_self]

assert_standard_axioms values
assert_standard_axioms euler

end TopologyByExample.FinitePoset.CircleProduct
