/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Slices.FiniteT0.BundlePart01
public import TopologyByExample.Slices.FiniteT0.BundlePart02
public import TopologyByExample.Slices.FiniteT0.BundlePart03
public import TopologyByExample.Slices.FiniteT0.BundlePart04
public import TopologyByExample.Slices.FiniteT0.BundlePart05
public import TopologyByExample.Slices.FiniteT0.BundlePart06
public import TopologyByExample.Slices.FiniteT0.BundlePart07
public import TopologyByExample.Slices.FiniteT0.BundlePart09
public import TopologyByExample.Slices.FiniteT0.BundlePart11
public import TopologyByExample.Slices.FiniteT0.Pi1CertificatesPart01
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart01
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart02
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart03
public import TopologyByExample.Slices.FiniteT0.Witnesses
public import TopologyByExample.Slices.FiniteT0.Witnesses.Batch17
public import TopologyByExample.Theorems.PromotedAsphericalUnion
public import TopologyByExample.Theorems.PromotedAsphericalUnionVanKampen
public import TopologyByExample.Theorems.PromotedGroupTheoryHigman
public import TopologyByExample.Theorems.SparseTwin011
public import TopologyByExample.Theorems.PromotedHurewiczAcyclicProof
public import TopologyByExample.Theorems.HomeomorphInvariance

/-!
# `TopologyByExample.Slices.FiniteT0.BundlePart12`

Consolidated from 4 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Slices.FiniteT0.PromotedCorePart07
section _Consolidated_001

/-!
# `TopologyByExample.Slices.FiniteT0.PromotedCorePart07`

Consolidated from 10 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Wip.FiniteT0FastCircleValues
section _Consolidated_001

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

end

end _Consolidated_001

-- Source: TopologyByExample.Wip.FiniteT0FastSphereProduct
section _Consolidated_002

/-!
# Products with the six-point sphere

The equator is a four-point circle. Two applications of Mayer–Vietoris
give a splitting over any coefficient ring and any path-connected factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set

namespace TopologyByExample.FinitePoset.SphereProduct

open Pi1Cert.Examples

private def a : sphereCode.Space := ⟨0, by decide⟩
private def b : sphereCode.Space := ⟨1, by decide⟩
private abbrev E := (Ici a ∩ Ici b : Set sphereCode.Space)
private def c : E := ⟨⟨2, by decide⟩, by decide⟩
private def d : E := ⟨⟨3, by decide⟩, by decide⟩

private def overlap : (Ici c ∩ Ici d : Set E) ≃ₜ Bool where
  toFun x := decide (x.val.val.val = 5)
  invFun t := if t then ⟨⟨⟨5, by decide⟩, by decide⟩, by decide⟩
    else ⟨⟨⟨4, by decide⟩, by decide⟩, by decide⟩
  left_inv := by
    intro x
    apply Subtype.ext
    apply Subtype.ext
    apply Code.Space.ext
    have hx : x.val.val.val = 4 ∨ x.val.val.val = 5 :=
      (show ∀ i : sphereCode.Space, c.val ≤ i → d.val ≤ i → i.val = 4 ∨ i.val = 5 by
        decide +kernel) x.val.val x.property.1 x.property.2
    rcases hx with h | h <;> simp [h]
  right_inv := by intro t; cases t <;> rfl
  continuous_toFun := by
    refine continuous_def.mpr fun s _ ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr ?_
    intro x y hxy hx
    have he : x = y := Subtype.ext <| Subtype.ext <| Code.Space.ext <|
      (show ∀ i j : sphereCode.Space, c.val ≤ i → d.val ≤ i → i ≤ j → i.val = j.val by
        decide +kernel) x.val.val y.val.val x.property.1 x.property.2 hxy
    exact he ▸ hx
  continuous_invFun := continuous_of_discreteTopology

private theorem cover : Ici a ∪ Ici b = univ :=
  eq_univ_of_forall (show ∀ i : sphereCode.Space, a ≤ i ∨ b ≤ i by decide +kernel)

private theorem arcs : Ici c ∪ Ici d = univ :=
  eq_univ_of_forall fun i ↦
    (show ∀ x : sphereCode.Space, a ≤ x → b ≤ x → c.val ≤ x ∨ d.val ≤ x by
      decide +kernel) i.val i.property.1 i.property.2

private theorem arcOpen {X : Type} [PartialOrder X] [TopologicalSpace X]
    [Topology.IsUpperSet X] (x : X) : IsOpen (Ici x) :=
  Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)

private instance : ContractibleSpace (Ici a) := contractibleSpace_Ici a
private instance : ContractibleSpace (Ici b) := contractibleSpace_Ici b
private instance : ContractibleSpace (Ici c) := contractibleSpace_Ici c
private instance : ContractibleSpace (Ici d) := contractibleSpace_Ici d

private instance : PathConnectedSpace E := by
  have hc : IsPathConnected (Ici c) := isPathConnected_iff_pathConnectedSpace.mpr inferInstance
  have hd : IsPathConnected (Ici d) := isPathConnected_iff_pathConnectedSpace.mpr inferInstance
  apply pathConnectedSpace_iff_univ.mpr
  rw [← arcs]
  exact hc.union hd ⟨(overlap.symm true).val, (overlap.symm true).property⟩

variable (R : Type) [CommRing R] (Y : Type) [TopologicalSpace Y] [PathConnectedSpace Y]

private def shift : ℕ → ModuleCat.{0} R
  | 0 => ModuleCat.of R (Fin 0 → R)
  | n + 1 => SingularHomology R Y n

private def equatorSplit (n : ℕ) : ProductSplit R E Y n (shift R Y n) := by
  cases n with
  | succ m =>
    exact coverProdSplit R (arcOpen c) (arcOpen d) arcs overlap.toHomotopyEquiv Y
      (M := SingularHomology R Y) (boolSplit R Y) m
  | zero =>
    let e := (pathConnectedSingularHomologyZeroEquiv R (X := Y)).trans
      (pathConnectedSingularHomologyZeroEquiv R (X := E × Y)).symm
    have : Subsingleton (shift R Y 0) := inferInstanceAs (Subsingleton (Fin 0 → R))
    let f : (SingularHomology R Y 0 × shift R Y 0) ≃ₗ[R] SingularHomology R (E × Y) 0 :=
      { toFun := fun p ↦ e p.1
        invFun := fun z ↦ (e.symm z, 0)
        map_add' := fun p q ↦ e.map_add p.1 q.1
        map_smul' := fun r p ↦ e.map_smul r p.1
        left_inv := fun p ↦ Prod.ext (e.symm_apply_apply _) (Subsingleton.elim _ _)
        right_inv := fun z ↦ e.apply_symm_apply z }
    refine ⟨f, fun x y ↦ ?_⟩
    apply (pathConnectedSingularHomologyZeroEquiv R).injective
    rw [pathConnectedSingularHomologyZeroEquiv_apply, singularHomologyZeroAug_naturality]
    exact (pathConnectedSingularHomologyZeroEquiv R).apply_symm_apply _

private def sphereSplit (n : ℕ) : ProductSplit R sphereCode.Space Y (n + 1) (shift R Y n) :=
  coverProdSplit R (arcOpen a) (arcOpen b) cover (Homeomorph.refl E).toHomotopyEquiv Y
    (M := shift R Y) (equatorSplit R Y) n

/-- Multiplying by the sphere leaves first homology unchanged. -/
def one : SingularHomology R (sphereCode.Space × Y) 1 ≃ₗ[R] SingularHomology R Y 1 := by
  have : Subsingleton (shift R Y 0) := inferInstanceAs (Subsingleton (Fin 0 → R))
  let g : (SingularHomology R Y 1 × shift R Y 0) ≃ₗ[R] SingularHomology R Y 1 :=
        { toFun := Prod.fst
          invFun := fun z ↦ (z, 0)
          map_add' := fun _ _ ↦ rfl
          map_smul' := fun _ _ ↦ rfl
          left_inv := fun p ↦ Prod.ext rfl (Subsingleton.elim _ _)
          right_inv := fun _ ↦ rfl }
  exact (sphereSplit R Y 0).val.symm.trans g

/-- The extra summand has degree shifted by two. -/
def higher (n : ℕ) : SingularHomology R (sphereCode.Space × Y) (n + 2) ≃ₗ[R]
    SingularHomology R Y (n + 2) × SingularHomology R Y n :=
  (sphereSplit R Y (n + 1)).val.symm

assert_standard_axioms one
assert_standard_axioms higher

end TopologyByExample.FinitePoset.SphereProduct

end

end _Consolidated_002

-- Source: TopologyByExample.Wip.FiniteT0FastSphereValues
section _Consolidated_003

/-!
# Homotopy and Euler coordinates after multiplying by a finite two-sphere

The new factor is simply connected. The shifted homology summand doubles the
Euler characteristic and forces nonzero second homology over both coefficient
rings while preserving torsion-freeness in all degrees taken together.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.SphereProduct

open Pi1Cert.Examples CWComplexes FiniteT0

variable {Y : Type} [TopologicalSpace Y] [PathConnectedSpace Y]

local instance : PathConnectedSpace sphereCode.Space := sphere_pathConnectedSpace

private theorem noZero (R : Type) [CommRing R] [Nontrivial R]
    (h : Subsingleton (SingularHomology R (sphereCode.Space × Y) 2)) : False := by
  let e := higher R Y 0
  let f := pathConnectedSingularHomologyZeroEquiv R (X := Y)
  have he := e.symm.injective (h.elim (e.symm (0, f.symm 0)) (e.symm (0, f.symm 1)))
  exact zero_ne_one (f.symm.injective (congrArg Prod.snd he))

theorem first : TrivialFirstHomologySpace (sphereCode.Space × Y) ↔
    TrivialFirstHomologySpace Y := by
  constructor
  · intro h
    have := h.out
    exact ⟨(one ℤ Y).symm.toEquiv.subsingleton⟩
  · intro h
    have := h.out
    exact ⟨(one ℤ Y).toEquiv.subsingleton⟩

theorem torsionFree : TorsionFreeHomologySpace (sphereCode.Space × Y) ↔
    TorsionFreeHomologySpace Y := by
  constructor
  · intro h
    constructor
    intro n x k hk hx
    let e := higher ℤ Y n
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
      let e := pathConnectedSingularHomologyZeroEquiv ℤ (X := sphereCode.Space × Y)
      have hz := congrArg e hx
      rw [map_nsmul, map_zero, nsmul_eq_mul] at hz
      exact e.injective (((mul_eq_zero.mp hz).resolve_left (by exact_mod_cast hk)).trans
        (map_zero e).symm)
    | succ n =>
      cases n with
      | zero =>
        let e := one ℤ Y
        apply e.injective
        rw [map_zero]
        exact h.out _ _ k hk (by rw [← map_nsmul, hx, map_zero])
      | succ n =>
        let e := higher ℤ Y n
        have hz := congrArg e hx
        rw [map_nsmul, map_zero] at hz
        apply e.injective
        rw [map_zero]
        exact Prod.ext (h.out _ _ k hk (congrArg Prod.fst hz))
          (h.out _ _ k hk (congrArg Prod.snd hz))

theorem values {v : HomotopyValues} (h : v.Agrees Y) (ha : v.aspherical = false) :
    ({v with acyclic := false, rationallyAcyclic := false} : HomotopyValues).Agrees
      (sphereCode.Space × Y) := by
  have sp := sphere_pi1Values
  have no : ¬ AsphericalSpace (sphereCode.Space × Y) := fun hp ↦
    Bool.false_ne_true (ha.symm.trans (h.aspherical.mp (prod_aspherical_iff.mp hp).2))
  exact ⟨prod_simplyConnected_iff.trans
      ((and_iff_right (sp.simplyConnected.mpr rfl)).trans h.simplyConnected),
    iff_of_false no (by simp [ha]),
    prod_abelianFundamentalGroup_iff.trans
      ((and_iff_right (sp.abelianFundamentalGroup.mpr rfl)).trans h.abelianFundamentalGroup),
    prod_finiteFundamentalGroup_iff.trans
      ((and_iff_right (sp.finiteFundamentalGroup.mpr rfl)).trans h.finiteFundamentalGroup),
    prod_torsionFreeFundamentalGroup_iff.trans
      ((and_iff_right (sp.torsionFreeFundamentalGroup.mpr rfl)).trans
        h.torsionFreeFundamentalGroup),
    iff_of_false (fun x ↦ noZero ℤ (x.vanish 2 (by decide))) Bool.false_ne_true,
    iff_of_false (fun x ↦ noZero ℚ (x.vanish 2 (by decide))) Bool.false_ne_true,
    torsionFree.trans h.torsionFreeHomology, first.trans h.trivialFirstHomology⟩

open Module

theorem euler [Finite Y] [T0Space Y] :
    eulerNumber (sphereCode.Space × Y) = eulerNumber Y + eulerNumber Y := by
  let N := Nat.card (sphereCode.Space × Y) + Nat.card Y
  have hN : Nat.card Y ≤ N := by unfold N; omega
  have hP : Nat.card (sphereCode.Space × Y) ≤ 2 + N := by unfold N; omega
  have h0 := ((pathConnectedSingularHomologyZeroEquiv ℚ (X := sphereCode.Space × Y)).trans
    (pathConnectedSingularHomologyZeroEquiv ℚ (X := Y)).symm).finrank_eq
  have h1 := (one ℚ Y).finrank_eq
  have h2 (n : ℕ) : finrank ℚ (SingularHomology ℚ (sphereCode.Space × Y) (2 + n)) =
      finrank ℚ (SingularHomology ℚ Y (2 + n)) + finrank ℚ (SingularHomology ℚ Y n) := by
    have := moduleFinite_ratHomology (X := Y) n
    have := moduleFinite_ratHomology (X := Y) (n + 2)
    rw [add_comm 2 n, (higher ℚ Y n).finrank_eq, Module.finrank_prod]
  calc
    _ = ratEulerSum (sphereCode.Space × Y) (2 + N) := (ratEulerSum_eq_eulerNumber hP).symm
    _ = ratEulerSum Y (2 + N) + ratEulerSum Y N := by
      unfold ratEulerSum
      rw [Finset.sum_range_add, Finset.sum_range_add _ 2 N]
      have init : ratEulerSum (sphereCode.Space × Y) 2 = ratEulerSum Y 2 := by
        simp [ratEulerSum, Finset.sum_range_succ, h0, h1]
      rw [show (∑ n ∈ Finset.range 2, (-1 : ℤ) ^ n *
        (finrank ℚ (SingularHomology ℚ (sphereCode.Space × Y) n) : ℤ)) = _ from init,
        add_assoc, ← Finset.sum_add_distrib]
      apply congrArg (ratEulerSum Y 2 + ·)
      refine Finset.sum_congr rfl fun n _ ↦ ?_
      rw [h2, Nat.cast_add, mul_add, pow_add]
      norm_num
    _ = _ := by rw [ratEulerSum_eq_eulerNumber (by omega : Nat.card Y ≤ 2 + N),
      ratEulerSum_eq_eulerNumber hN]

assert_standard_axioms values
assert_standard_axioms euler

end TopologyByExample.FinitePoset.SphereProduct

end

end _Consolidated_003

-- Source: TopologyByExample.Wip.FiniteT0FastSphereRows
section _Consolidated_004

/-!
# Free involutions from a product with a circle or a two-sphere

Exchanging the two points at each height induces a fixed-point-free
involution of the product. Each factor supplies two minimal points below
a common upper bound, and the second factor supplies two more choices
for the second coordinate. Label the orbits to obtain an abelian
automorphism group, or add twins to obtain a nonabelian one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.SphereProduct

open Pi1Cert.Examples FiniteT0 Set

/-- A pair of minima and a pair of maxima witnessing branching, with a free involution. -/
structure Frame (A : Type) [PartialOrder A] where
  /-- First minimal point. -/
  a : A
  /-- Second minimal point. -/
  b : A
  /-- Common upper bound of the two minima, maximal in the whole order. -/
  c : A
  /-- Another maximal point above the first minimum. -/
  d : A
  ma : IsMin a
  mb : IsMin b
  mc : IsMax c
  md : IsMax d
  ac : a ≤ c
  ad : a ≤ d
  bc : b ≤ c
  ab : a ≠ b
  cd : c ≠ d
  /-- Fixed-point-free involution. -/
  swap : A → A
  twice : ∀ x, swap (swap x) = x
  free : ∀ x, swap x ≠ x
  order : ∀ x y, swap x ≤ swap y ↔ x ≤ y

/-- A reflection exchanging each pair at a common height of the sphere. -/
@[expose] def sphereFrame : Frame sphereCode.Space := by
  let flip (x : sphereCode.Space) : sphereCode.Space :=
    ⟨x.val ^^^ 1, (show ∀ i : sphereCode.Space, i.val ^^^ 1 < sphereCode.n by decide +kernel) x⟩
  refine ⟨⟨0, by decide⟩, ⟨1, by decide⟩, ⟨4, by decide⟩, ⟨5, by decide⟩,
    ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, flip, ?_, ?_, ?_⟩ <;>
    first | decide +kernel | unfold IsMin | unfold IsMax
  all_goals decide +kernel

/-- A half turn of the four-point circle. -/
@[expose] def circleFrame : Frame circle4Code.Space := by
  let flip (x : circle4Code.Space) : circle4Code.Space :=
    ⟨x.val ^^^ 1, (show ∀ i : circle4Code.Space, i.val ^^^ 1 < circle4Code.n by decide +kernel) x⟩
  refine ⟨⟨0, by decide⟩, ⟨1, by decide⟩, ⟨2, by decide⟩, ⟨3, by decide⟩,
    ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, flip, ?_, ?_, ?_⟩ <;>
    first | decide +kernel | unfold IsMin | unfold IsMax
  all_goals decide +kernel

variable {Y : Type} [PartialOrder Y] [TopologicalSpace Y] [Topology.IsUpperSet Y] [Finite Y]
variable {A : Type} [PartialOrder A] [TopologicalSpace A] [Topology.IsUpperSet A] [Finite A]

theorem constraints (F : Frame A) (hn : ¬ NormalSpace Y) :
    ¬ NormalSpace (A × Y) ∧ ¬ ExtremallyDisconnected (A × Y) ∧
      ¬ DimAtMostOneSpace (A × Y) := by
  rw [normalSpace_iff_unique_minimum_below] at hn
  push Not at hn
  obtain ⟨y, u, v, mu, mv, uy, vy, uv⟩ := hn
  obtain ⟨a, b, c, d, ma, mb, mc, md, ac, ad, bc, ab, cd, -⟩ := F
  refine ⟨fun h ↦ ?_, fun h ↦ ?_, fun h ↦ ?_⟩
  · exact ab (congrArg Prod.fst (normalSpace_iff_unique_minimum_below.mp h (c, y) _ _
      (ma.prodMk mu) (mb.prodMk mu) ⟨ac, uy⟩ ⟨bc, uy⟩))
  · obtain ⟨m, _, hm⟩ := Finite.exists_le_maximal (p := fun _ : Y ↦ True) (a := y) trivial
    have mm : IsMax m := fun _ h ↦ hm.2 trivial h
    exact cd (congrArg Prod.fst (extremallyDisconnected_iff_unique_maximum_above.mp h (a, m)
      _ _ (mc.prodMk mm) (md.prodMk mm) ⟨ac, le_rfl⟩ ⟨ad, le_rfl⟩))
  · apply (FinitePoset.dimAtMostOneSpace_iff.mp h (c, y)).not_gt
    exact (two_lt_ncard_iff (Set.toFinite _)).mpr ⟨(a, u), (b, u), (a, v),
      ⟨ma.prodMk mu, ac, uy⟩, ⟨mb.prodMk mu, bc, uy⟩, ⟨ma.prodMk mv, ac, vy⟩,
      fun h ↦ ab (congrArg Prod.fst h), fun h ↦ uv (congrArg Prod.snd h),
      fun h ↦ uv (congrArg Prod.snd h)⟩

/-- The free involution determines the fixed point and rigidity coordinates. -/
@[expose] def symmetryRow (conn hs : Bool) (v : HomotopyValues) (eu ab semi : Bool) :
    Slices.Row 32 :=
  ![false, false, false, false, false, false, false, ab, false, false, semi, false,
    false, conn, false, false, false, false, false, false, false, hs,
    v.simplyConnected, v.aspherical, v.abelianFundamentalGroup, v.finiteFundamentalGroup,
    v.torsionFreeFundamentalGroup, v.acyclic, v.rationallyAcyclic, v.torsionFreeHomology,
    v.trivialFirstHomology, eu]

/-- Give an abstract finite order a numbering for existence-only corollaries. -/
@[expose] noncomputable def listed (P : Type) [PartialOrder P] [TopologicalSpace P]
    [Topology.IsUpperSet P] [Finite P] : Model := by
  classical
  let := Fintype.ofFinite P
  let l := Fintype.equivFin P
  exact { carrier := P
          width := Fintype.card P
          label := l.toEmbedding
          points := List.ofFn l.symm
          nodup := List.nodup_ofFn.mpr l.symm.injective
          complete := fun x ↦ List.mem_ofFn.mpr (l.symm.surjective x)
          compareLE := Classical.decRel _ }

/-- A marked involution for commuting symmetries, twin leaves otherwise. -/
@[expose] def symmetrise (p : Model) (turn : Equiv.Perm p.carrier) (abelian : Bool) : Model :=
  if abelian then Rigidify.semi p turn else p.twins

theorem rawSymmetry (p : Model) [Nonempty p.carrier]
    (n8 : ¬ NormalSpace p.carrier) (n11 : ¬ ExtremallyDisconnected p.carrier)
    (n12 : ¬ DimAtMostOneSpace p.carrier) {v : HomotopyValues} (hh : v.Agrees p.carrier)
    {eu : Bool} (he : EulerCharacteristicZeroSpace p.carrier ↔ eu = true)
    {conn hs : Bool} (hc : PreconnectedSpace p.carrier ↔ conn = true)
    (hx : AdmitsHSpaceStructure p.carrier ↔ hs = true)
    (turn : Equiv.Perm p.carrier) (turn_order : PreservesOrder turn)
    (turn_free : ∀ x, turn x ≠ x) :
    ∃ ab semi, ∀ i, (coordinate i).holds p.carrier ↔
      symmetryRow conn hs v eu ab semi i = true := by
  let P := p.carrier
  classical
  have := t0Space_of_isUpperSet (α := P)
  have nh : ¬ HomeomorphismFixedPointProperty P := by
    intro hp
    obtain ⟨x, hx⟩ := homeomorphismFixedPointProperty_iff.mp hp turn turn_order
    exact turn_free x hx
  have nf : ¬ FixedPointProperty P := by
    intro hp
    obtain ⟨x, hx⟩ := fixedPointProperty_iff.mp hp turn (fun a b ↦ (turn_order a b).mpr)
    exact turn_free x hx
  have nr : ¬ RigidSpace P := fun hp ↦ turn_free (Classical.arbitrary P)
    (rigidSpace_iff.mp hp turn turn_order _)
  let ab := decide (AbelianHomeomorphismGroup P)
  let semi := decide (SemiregularSpace P)
  have hp : ∀ i, (coordinate i).holds P ↔ symmetryRow conn hs v eu ab semi i = true := by
    intro i
    obtain ⟨n0, n1, n2, n3, n4, n5, n9, n14, n15, n16, n17, n18⟩ := FastCap.negative n8 n11
    fin_cases i
    exacts [iff_of_false n0 Bool.false_ne_true, iff_of_false n1 Bool.false_ne_true,
      iff_of_false n2 Bool.false_ne_true,
      iff_of_false n3 Bool.false_ne_true, iff_of_false n4 Bool.false_ne_true,
      iff_of_false n5 Bool.false_ne_true, iff_of_false nr Bool.false_ne_true,
      decide_eq_true_iff.symm, iff_of_false n8 Bool.false_ne_true,
      iff_of_false n9 Bool.false_ne_true,
      decide_eq_true_iff.symm, iff_of_false n11 Bool.false_ne_true,
      iff_of_false n12 Bool.false_ne_true,
      hc, iff_of_false n14 Bool.false_ne_true,
      iff_of_false n15 Bool.false_ne_true, iff_of_false n16 Bool.false_ne_true,
      iff_of_false n17 Bool.false_ne_true, iff_of_false n18 Bool.false_ne_true,
      iff_of_false nf Bool.false_ne_true, iff_of_false nh Bool.false_ne_true,
      hx, hh.simplyConnected, hh.aspherical,
      hh.abelianFundamentalGroup, hh.finiteFundamentalGroup, hh.torsionFreeFundamentalGroup,
      hh.acyclic, hh.rationallyAcyclic, hh.torsionFreeHomology, hh.trivialFirstHomology, he]
  exact ⟨ab, semi, hp⟩

theorem symmetry_agrees (p : Model) [Nonempty p.carrier]
    (n8 : ¬ NormalSpace p.carrier) (n11 : ¬ ExtremallyDisconnected p.carrier)
    (n12 : ¬ DimAtMostOneSpace p.carrier) {v : HomotopyValues} (hh : v.Agrees p.carrier)
    {eu : Bool} (he : EulerCharacteristicZeroSpace p.carrier ↔ eu = true)
    {conn hs : Bool} (hc : PreconnectedSpace p.carrier ↔ conn = true)
    (hx : AdmitsHSpaceStructure p.carrier ↔ hs = true)
    (turn : Equiv.Perm p.carrier) (turn_order : PreservesOrder turn)
    (turn_free : ∀ x, turn x ≠ x) (turn_twice : ∀ x, turn (turn x) = x) (abelian : Bool) :
    ∀ i, (coordinate i).holds (symmetrise p turn abelian).carrier ↔
      symmetryRow conn hs v eu abelian true i = true := by
  obtain ⟨ab, semi, hp⟩ := rawSymmetry p n8 n11 n12 hh he hc hx turn turn_order turn_free
  have eq : FastCap.decoratedRow (symmetryRow conn hs v eu ab semi) false abelian true false =
      symmetryRow conn hs v eu abelian true := by
    funext i
    fin_cases i <;> rfl
  rw [← eq]
  cases abelian with
  | false =>
    exact Twins.twin_agrees (r := symmetryRow conn hs v eu ab semi) hp rfl rfl
  | true =>
    exact Rigidify.semi_agrees p (r := symmetryRow conn hs v eu ab semi) (b := false)
      hp rfl rfl rfl turn turn_order turn_twice
      (fun x ↦ iff_of_false (turn_free x) Bool.false_ne_true)

theorem symmetry_mem {P : Type} [PartialOrder P] [TopologicalSpace P] [Topology.IsUpperSet P]
    [Finite P] [Nonempty P] (n8 : ¬ NormalSpace P) (n11 : ¬ ExtremallyDisconnected P)
    (n12 : ¬ DimAtMostOneSpace P) {v : HomotopyValues} (hh : v.Agrees P)
    {eu : Bool} (he : EulerCharacteristicZeroSpace P ↔ eu = true)
    {conn hs : Bool} (hc : PreconnectedSpace P ↔ conn = true)
    (hx : AdmitsHSpaceStructure P ↔ hs = true)
    (turn : Equiv.Perm P) (turn_order : PreservesOrder turn)
    (turn_free : ∀ x, turn x ≠ x) (turn_twice : ∀ x, turn (turn x) = x) (abelian : Bool) :
    symmetryRow conn hs v eu abelian true ∈ realisedRows := by
  let p := listed P
  have : Nonempty p.carrier := inferInstanceAs (Nonempty P)
  exact ⟨(symmetrise p turn abelian).carrier, inferInstance, inferInstance, inferInstance,
    symmetry_agrees p n8 n11 n12 hh he hc hx turn turn_order turn_free turn_twice abelian⟩

/-- The connected case automatically excludes an H-space structure. -/
@[expose] def profile := symmetryRow true false

theorem free_agrees (p : Model) [PathConnectedSpace p.carrier]
    (n8 : ¬ NormalSpace p.carrier) (n11 : ¬ ExtremallyDisconnected p.carrier)
    (n12 : ¬ DimAtMostOneSpace p.carrier) {v : HomotopyValues} (hh : v.Agrees p.carrier)
    {eu : Bool} (he : EulerCharacteristicZeroSpace p.carrier ↔ eu = true)
    (turn : Equiv.Perm p.carrier) (turn_order : PreservesOrder turn)
    (turn_free : ∀ x, turn x ≠ x) (turn_twice : ∀ x, turn (turn x) = x) (abelian : Bool) :
    ∀ i, (coordinate i).holds (symmetrise p turn abelian).carrier ↔
      profile v eu abelian true i = true := by
  let P := p.carrier
  have := t0Space_of_isUpperSet (α := P)
  have nx : ¬ AdmitsHSpaceStructure P := by
    intro hp
    have := FiniteT0.contractibleSpace_of_admitsHSpaceStructure hp
    obtain ⟨x, hx⟩ := fixedPointProperty_iff.mp UpperBound.fixedPointProperty_of_contractibleSpace
      turn (fun a b ↦ (turn_order a b).mpr)
    exact turn_free x hx
  exact symmetry_agrees p n8 n11 n12 hh he (iff_of_true inferInstance rfl)
    (iff_of_false nx Bool.false_ne_true) turn turn_order turn_free turn_twice abelian

theorem free_mem {P : Type} [PartialOrder P] [TopologicalSpace P] [Topology.IsUpperSet P]
    [Finite P] [PathConnectedSpace P] (n8 : ¬ NormalSpace P) (n11 : ¬ ExtremallyDisconnected P)
    (n12 : ¬ DimAtMostOneSpace P) {v : HomotopyValues} (hh : v.Agrees P)
    {eu : Bool} (he : EulerCharacteristicZeroSpace P ↔ eu = true)
    (turn : Equiv.Perm P) (turn_order : PreservesOrder turn)
    (turn_free : ∀ x, turn x ≠ x) (turn_twice : ∀ x, turn (turn x) = x) (abelian : Bool) :
    profile v eu abelian true ∈ realisedRows := by
  let p := listed P
  have : PathConnectedSpace p.carrier := inferInstanceAs (PathConnectedSpace P)
  exact ⟨(symmetrise p turn abelian).carrier, inferInstance, inferInstance, inferInstance,
    free_agrees p n8 n11 n12 hh he turn turn_order turn_free turn_twice abelian⟩

/-- Product enumeration, varying the second label fastest. -/
@[expose] def product (a y : Model) : Model where
  carrier := a.carrier × y.carrier
  width := a.width * y.width
  label := (a.label.prodMap y.label).trans finProdFinEquiv.toEmbedding
  maxDec := fun x ↦ by
    letI := a.maxDec x.1
    letI := y.maxDec x.2
    exact decidable_of_iff _ Prod.isMax_iff.symm
  points := a.points ×ˢ y.points
  nodup := a.nodup.product y.nodup
  complete x := List.mem_product.mpr ⟨a.complete x.1, y.complete x.2⟩
  compareLE := fun x y ↦ decidable_of_iff (x.1 ≤ y.1 ∧ x.2 ≤ y.2) Prod.mk_le_mk.symm

/-- Act on just the first coordinate. -/
@[expose] def turnFirst (a y : Model) (F : Frame a.carrier) :
    Equiv.Perm (product a y).carrier :=
  Equiv.prodCongr (⟨F.swap, F.swap, F.twice, F.twice⟩ : Equiv.Perm a.carrier)
    (Equiv.refl y.carrier)

/-- The concrete product followed by the chosen decoration. -/
@[expose] def build (a y : Model) (F : Frame a.carrier) (abelian : Bool) : Model :=
  symmetrise (product a y) (turnFirst a y F) abelian

private theorem combine (a y : Model) [PathConnectedSpace a.carrier] [PathConnectedSpace y.carrier]
    (F : Frame a.carrier) (nn : ¬ NormalSpace y.carrier) {v : HomotopyValues}
    (hh : v.Agrees (a.carrier × y.carrier)) {eu : Bool}
    (he : EulerCharacteristicZeroSpace (a.carrier × y.carrier) ↔ eu = true) (abelian : Bool) :
    ∀ i, (coordinate i).holds (build a y F abelian).carrier ↔
      profile v eu abelian true i = true := by
  let P := a.carrier × y.carrier
  let turn : Equiv.Perm P := turnFirst a y F
  have turn_order : PreservesOrder turn := fun x y ↦ and_congr (F.order x.1 y.1) Iff.rfl
  have turn_free (x : P) : turn x ≠ x := fun h ↦ F.free x.1 (congrArg Prod.fst h)
  have turn_twice (x : P) : turn (turn x) = x := Prod.ext (F.twice _) rfl
  obtain ⟨n8, n11, n12⟩ := constraints F nn
  have : PathConnectedSpace (product a y).carrier := inferInstanceAs (PathConnectedSpace P)
  exact free_agrees (product a y) n8 n11 n12 hh he turn turn_order turn_free turn_twice abelian

/-- The sphere retains the Euler bit. The circle makes the Euler characteristic zero. -/
@[expose] def word (circle abelian : Bool) (w : ℕ) :=
  (if abelian then 9344 else 9216) |||
    (if circle then 2147483648 ||| (629145600 &&& w) else 3879731200 &&& w)

/-- Choose the four-point circle or the six-point sphere as first factor. -/
@[expose] def factor (circle abelian : Bool) (y : Model) : Model :=
  if circle then build (.ofCode circle4Code) y circleFrame abelian
  else build (.ofCode sphereCode) y sphereFrame abelian

private theorem transfer {p : Model} {t u : Slices.Row 32}
    (ht : ∀ i, (coordinate i).holds p.carrier ↔ t i = true) (h : t = u) :
    ∀ i, (coordinate i).holds p.carrier ↔ u i = true := h ▸ ht

theorem product_agrees (circle abelian : Bool) {w v : ℕ} (p : Model)
    (h : p.Realises w)
    (hc : w.testBit 8 = false ∧ w.testBit 13 = true ∧ (circle = true ∨ w.testBit 23 = false) ∧
      word circle abelian w = v) :
    (factor circle abelian p).Realises v := by
  let Y := p.carrier
  let r := wordRow32 w
  have nn : ¬ NormalSpace Y := fun hp ↦ Bool.false_ne_true (hc.1.symm.trans ((h 8).mp hp))
  have : Nonempty Y := by
    by_contra! hem
    exact nn inferInstance
  have : PreconnectedSpace Y := (h 13).mpr hc.2.1
  have : PathPreconnectedSpace Y := FiniteT0.pathPreconnectedSpace_iff_preconnectedSpace.mpr this
  have : PathConnectedSpace Y := PathPreconnectedSpace.pathConnectedSpace
  have hv : (⟨r 22, r 23, r 24, r 25, r 26, r 27, r 28, r 29, r 30⟩ :
      HomotopyValues).Agrees Y := ⟨h 22, h 23, h 24, h 25, h 26, h 27, h 28, h 29, h 30⟩
  rw [← hc.2.2.2]
  cases circle with
  | true =>
    have : PathConnectedSpace (Model.ofCode circle4Code).carrier := circle4_pathConnectedSpace
    have he : EulerCharacteristicZeroSpace (circle4Code.Space × Y) ↔ true = true :=
      iff_of_true ((eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero _).mpr
        CircleProduct.euler) rfl
    have hr := combine (.ofCode circle4Code) p circleFrame nn (CircleProduct.values hv) he abelian
    apply transfer (p := factor true abelian p) hr
    funext i
    unfold word wordRow32
    simp only [ite_true, Nat.testBit_or, Nat.testBit_and]
    cases abelian <;> fin_cases i <;> rfl
  | false =>
    have : PathConnectedSpace (Model.ofCode sphereCode).carrier := sphere_pathConnectedSpace
    have ha : r 23 = false := hc.2.2.1.resolve_left Bool.false_ne_true
    have he : EulerCharacteristicZeroSpace (sphereCode.Space × Y) ↔ r 31 = true := by
      apply Iff.trans _ (show EulerCharacteristicZeroSpace Y ↔ _ from h 31)
      rw [eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero,
        eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero, euler]
      omega
    have hr := combine (.ofCode sphereCode) p sphereFrame nn (values hv ha) he abelian
    apply transfer (p := factor false abelian p) hr
    funext i
    unfold word wordRow32
    simp only [Bool.false_eq_true, ite_false, Nat.testBit_or, Nat.testBit_and]
    cases abelian <;> fin_cases i <;> first | rfl | exact ha

private theorem product_mem (circle abelian : Bool) {w v : ℕ} (hw : wordRow32 w ∈ realisedRows)
    (hc : w.testBit 8 = false ∧ w.testBit 13 = true ∧ (circle = true ∨ w.testBit 23 = false) ∧
      word circle abelian w = v) :
    wordRow32 v ∈ realisedRows := by
  obtain ⟨Y, _, _, _, h⟩ := hw
  let : PartialOrder Y := specializationOrder Y
  let : Topology.IsUpperSet Y := FiniteT0.isUpperSet_specializationOrder Y
  let p := listed Y
  exact ⟨(factor circle abelian p).carrier, inferInstance, inferInstance, inferInstance,
    product_agrees circle abelian p h hc⟩

/-- An executable decorated sphere or circle product with a certified row. -/
@[expose] def certified (circle abelian : Bool) {w v : ℕ} (h : Certified w)
    (hc : w.testBit 8 = false ∧ w.testBit 13 = true ∧ (circle = true ∨ w.testBit 23 = false) ∧
      word circle abelian w = v) : Certified v :=
  ⟨factor circle abelian h.model, product_agrees circle abelian h.model h.correct hc⟩

theorem twice (abelian : Bool) {w v : ℕ} (hw : wordRow32 w ∈ realisedRows)
    (hc : w.testBit 8 = false ∧ w.testBit 13 = true ∧ w.testBit 23 = false ∧
      word false abelian w = v) : wordRow32 v ∈ realisedRows :=
  product_mem false abelian hw ⟨hc.1, hc.2.1, Or.inr hc.2.2.1, hc.2.2.2⟩

theorem circle (abelian : Bool) {w v : ℕ} (hw : wordRow32 w ∈ realisedRows)
    (hc : w.testBit 8 = false ∧ w.testBit 13 = true ∧ word true abelian w = v) :
    wordRow32 v ∈ realisedRows :=
  product_mem true abelian hw ⟨hc.1, hc.2.1, Or.inl rfl, hc.2.2⟩

assert_standard_axioms twice
assert_standard_axioms circle

end TopologyByExample.FinitePoset.SphereProduct

end

end _Consolidated_004

-- Source: TopologyByExample.Wip.FiniteT0FastWedge
section _Consolidated_005

/-!
# Homotopy coordinates of wedges with an acyclic summand

For an open wedge with a simply connected right summand, the retraction to
the left summand induces an isomorphism of fundamental groups. The composite
with inclusion acts as the identity on loops in each open set, which suffice
by the generation part of van Kampen.

Without simple connectivity, both summand groups still embed by retraction.
An infinite group in one summand and noncommutativity and torsion in the other
then determine the three group properties. In both cases acyclicity of the
left summand lets us read homology from the right.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open CategoryTheory Set

namespace TopologyByExample.Wedge.IsOpenWedge

variable {X : Type} [TopologicalSpace X] {A B : Set X} {p : X}

private theorem routeIn [PathConnectedSpace A] (hp : p ∈ A) {x : X} (hx : x ∈ A) :
    ∃ γ : Path p x, range γ ⊆ A := by
  refine ⟨(PathConnectedSpace.somePath (⟨p, hp⟩ : A) ⟨x, hx⟩).map continuous_subtypeVal, ?_⟩
  rintro _ ⟨t, rfl⟩
  exact (PathConnectedSpace.somePath (⟨p, hp⟩ : A) ⟨x, hx⟩ t).property

theorem route [PathConnectedSpace A] [PathConnectedSpace B] (h : IsOpenWedge A B p)
    (x : X) : ∃ γ : Path p x, (x ∈ A → range γ ⊆ A) ∧ (x ∈ B → range γ ⊆ B) := by
  by_cases ha : x ∈ A
  · by_cases hb : x ∈ B
    · obtain rfl := h.eq_of_mem_of_mem ha hb
      exact ⟨Path.refl x, fun _ _ ⟨_, e⟩ ↦ e ▸ ha, fun _ _ ⟨_, e⟩ ↦ e ▸ hb⟩
    obtain ⟨γ, hγ⟩ := routeIn h.mem_left ha
    exact ⟨γ, fun _ ↦ hγ, fun hb' ↦ (hb hb').elim⟩
  obtain ⟨γ, hγ⟩ := routeIn h.mem_right (h.mem_right_of_notMem_left ha)
  exact ⟨γ, fun ha' ↦ (ha ha').elim, fun _ ↦ hγ⟩

private theorem liftLoop (hp : p ∈ A) (γ : Path p p) (hγ : range γ ⊆ A) :
    ∃ g : FundamentalGroup A ⟨p, hp⟩, FundamentalGroup.map (incl A) ⟨p, hp⟩ g =
      .of (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)) := by
  let δ : Path (⟨p, hp⟩ : A) ⟨p, hp⟩ :=
    { toFun := fun t ↦ ⟨γ t, hγ ⟨t, rfl⟩⟩
      continuous_toFun := by fun_prop
      source' := Subtype.ext γ.source
      target' := Subtype.ext γ.target }
  refine ⟨FundamentalGroup.fromPath (Path.Homotopic.Quotient.mk δ), ?_⟩
  apply End.ext
  change Path.Homotopic.Quotient.mk (δ.map continuous_subtypeVal) = _
  congr 1

theorem leftInverse_incl (h : IsOpenWedge A B p) (a : A) :
    Function.LeftInverse (FundamentalGroup.mapOfEq h.retraction (h.retraction_incl a))
      (FundamentalGroup.map (incl A) a) := by
  intro ⟨q⟩
  refine Quotient.inductionOn q fun γ ↦ ?_
  erw [FundamentalGroup.mapOfEq_apply]
  apply congrArg End.of
  apply Quotient.sound
  refine ⟨(Path.Homotopy.refl γ).cast ?_ rfl⟩
  ext t
  exact congrArg Subtype.val (h.retraction_incl (γ t)).symm

open CWComplexes

theorem abelian_left (h : IsOpenWedge A B p) (hx : AbelianFundamentalGroupSpace X) :
    AbelianFundamentalGroupSpace A := by
  refine ⟨fun x g k ↦ (h.leftInverse_incl x).injective ?_⟩
  rw [map_mul, map_mul, hx.out]

theorem finite_left (h : IsOpenWedge A B p) (hx : FiniteFundamentalGroupSpace X) :
    FiniteFundamentalGroupSpace A := by
  refine ⟨fun x ↦ ?_⟩
  have := hx.out (incl A x)
  exact Finite.of_injective _ (h.leftInverse_incl x).injective

theorem torsionFree_left (h : IsOpenWedge A B p) (hx : TorsionFreeFundamentalGroupSpace X) :
    TorsionFreeFundamentalGroupSpace A := by
  refine ⟨fun x g n hn hg ↦ (h.leftInverse_incl x).injective ?_⟩
  rw [map_one]
  exact hx.out _ _ n hn (by rw [← map_pow, hg, map_one])

/-- Inclusion of the first summand induces an isomorphism when the second is simply connected. -/
theorem bijective_incl [PathConnectedSpace A] [SimplyConnectedSpace B]
    (h : IsOpenWedge A B p) :
    Function.Bijective (FundamentalGroup.map (incl A) ⟨p, h.mem_left⟩) := by
  let a : A := ⟨p, h.mem_left⟩
  let i : FundamentalGroup A a →* FundamentalGroup X p := FundamentalGroup.map (incl A) a
  let r : FundamentalGroup X p →* FundamentalGroup A a :=
    FundamentalGroup.mapOfEq h.retraction (h.retraction_incl a)
  have left : Function.LeftInverse r i := h.leftInverse_incl a
  have right : i.comp r = MonoidHom.id (FundamentalGroup X p) := by
    apply AsphericalUnion.fundamentalGroup_hom_ext_of_cover h.isOpen_left h.isOpen_right
      h.union_eq h.route
    · intro γ hγ
      obtain ⟨g, hg⟩ := liftLoop h.mem_left γ hγ
      erw [← hg]
      exact congrArg i (left g)
    · intro γ hγ
      obtain ⟨g, hg⟩ := liftLoop h.mem_right γ hγ
      erw [← hg, Subsingleton.elim g 1, map_one, map_one]
  exact ⟨left.injective, fun g ↦ ⟨r g, DFunLike.congr_fun right g⟩⟩

/-- An acyclic left summand does not change the homology of the right one. -/
def homologyRight [PathConnectedSpace X] [PathConnectedSpace B] (h : IsOpenWedge A B p)
    (R : Type) [CommRing R] (vanish : ∀ n, 1 ≤ n → Subsingleton (SingularHomology R A n))
    (n : ℕ) : SingularHomology R X n ≃ₗ[R] SingularHomology R B n := by
  cases n with
  | zero =>
    exact (pathConnectedSingularHomologyZeroEquiv (X := X) R).trans
      (pathConnectedSingularHomologyZeroEquiv (X := B) R).symm
  | succ n =>
    letI : Unique (SingularHomology R A (n + 1)) :=
      ⟨⟨0⟩, fun x ↦ (vanish (n + 1) (Nat.succ_pos n)).elim x _⟩
    exact (h.singularHomologyEquiv R n).symm.trans LinearEquiv.uniqueProd

private theorem torsionFree_of_equiv {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z]
    (e : ∀ n, SingularHomology ℤ Y n ≃ₗ[ℤ] SingularHomology ℤ Z n)
    (hz : TorsionFreeHomologySpace Z) : TorsionFreeHomologySpace Y := by
  refine ⟨fun n x k hk hx ↦ (e n).injective ?_⟩
  rw [map_zero]
  exact hz.out n _ k hk (by rw [← map_nsmul, hx, map_zero])

open FinitePoset FinitePoset.Pi1Cert

/-- Attach the homology calculation to the five homotopy group coordinates. -/
theorem agrees_of_groups [PathConnectedSpace X] [PathConnectedSpace B]
    (h : IsOpenWedge A B p) (hA : AcyclicSpace A)
    {b : HomotopyValues} (hb : b.Agrees B) {sc asp ab fin tf : Bool}
    (hs : SimplyConnectedSpace X ↔ sc = true) (hp : AsphericalSpace X ↔ asp = true)
    (ha : AbelianFundamentalGroupSpace X ↔ ab = true)
    (hf : FiniteFundamentalGroupSpace X ↔ fin = true)
    (ht : TorsionFreeFundamentalGroupSpace X ↔ tf = true) :
    ({ b with
       simplyConnected := sc, aspherical := asp, abelianFundamentalGroup := ab,
       finiteFundamentalGroup := fin, torsionFreeFundamentalGroup := tf } :
        HomotopyValues).Agrees X := by
  let z := h.homologyRight ℤ hA.vanish
  let q := h.homologyRight ℚ (acyclic_rationallyAcyclic (X := A)).vanish
  refine {
    simplyConnected := hs
    aspherical := hp
    abelianFundamentalGroup := ha
    finiteFundamentalGroup := hf
    torsionFreeFundamentalGroup := ht
    acyclic := Iff.trans ?_ hb.acyclic
    rationallyAcyclic := Iff.trans ?_ hb.rationallyAcyclic
    torsionFreeHomology := Iff.trans
      ⟨torsionFree_of_equiv (fun n ↦ (z n).symm), torsionFree_of_equiv z⟩ hb.torsionFreeHomology
    trivialFirstHomology := Iff.trans ?_ hb.trivialFirstHomology }
  · constructor
    · exact fun hx ↦ ⟨inferInstance, fun n hn ↦
        (z n).toEquiv.subsingleton_congr.mp (hx.vanish n hn)⟩
    · exact fun hy ↦ ⟨inferInstance, fun n hn ↦
        (z n).toEquiv.subsingleton_congr.mpr (hy.vanish n hn)⟩
  · constructor
    · exact fun hx ↦ ⟨inferInstance, fun n hn ↦
        (q n).toEquiv.subsingleton_congr.mp (hx.vanish n hn)⟩
    · exact fun hy ↦ ⟨inferInstance, fun n hn ↦
        (q n).toEquiv.subsingleton_congr.mpr (hy.vanish n hn)⟩
  · exact ⟨fun hx ↦ ⟨(z 1).toEquiv.subsingleton_congr.mp hx.out⟩,
      fun hy ↦ ⟨(z 1).toEquiv.subsingleton_congr.mpr hy.out⟩⟩

/-- Combine an acyclic space with a simply connected nonaspherical space. The fundamental
group comes from the first summand, the homology from the second. -/
theorem agrees (h : IsOpenWedge A B p)
    {a b : HomotopyValues} (ha : a.Agrees A) (hb : b.Agrees B)
    (hac : a.acyclic = true) (hsc : b.simplyConnected = true) (hasp : b.aspherical = false) :
    ({ b with
       simplyConnected := a.simplyConnected, aspherical := false,
       abelianFundamentalGroup := a.abelianFundamentalGroup,
       finiteFundamentalGroup := a.finiteFundamentalGroup,
       torsionFreeFundamentalGroup := a.torsionFreeFundamentalGroup } :
        HomotopyValues).Agrees X := by
  have hA := ha.acyclic.mpr hac
  have := hA.pathConnected
  have := hb.simplyConnected.mpr hsc
  have hj (x : X) : Joined p x := ⟨(h.route x).choose⟩
  have : PathConnectedSpace X := ⟨⟨p⟩, fun x y ↦ (hj x).symm.trans (hj y)⟩
  let e := (MulEquiv.ofBijective _ h.bijective_incl).symm
  let f := MulEquiv.refl (FundamentalGroup A ⟨p, h.mem_left⟩)
  apply h.agrees_of_groups hA hb
  · exact (simplyConnectedSpace_iff_of_mulEquiv e).trans
      ((simplyConnectedSpace_iff_of_mulEquiv f).symm.trans ha.simplyConnected)
  · exact iff_of_false (fun _ ↦ Bool.false_ne_true
      (hasp ▸ hb.aspherical.mp h.asphericalSpace_right)) Bool.false_ne_true
  · exact (abelianFundamentalGroupSpace_iff_of_mulEquiv e).trans
      ((abelianFundamentalGroupSpace_iff_of_mulEquiv f).symm.trans ha.abelianFundamentalGroup)
  · exact (finiteFundamentalGroupSpace_iff_of_mulEquiv e).trans
      ((finiteFundamentalGroupSpace_iff_of_mulEquiv f).symm.trans ha.finiteFundamentalGroup)
  · exact (torsionFreeFundamentalGroupSpace_iff_of_mulEquiv e).trans
      ((torsionFreeFundamentalGroupSpace_iff_of_mulEquiv f).symm.trans
        ha.torsionFreeFundamentalGroup)

/-- Both fundamental groups embed. An infinite right group and a nonabelian left
group with torsion supply all the negative group coordinates. -/
theorem agrees_torsion [PathConnectedSpace B] (h : IsOpenWedge A B p)
    {a b : HomotopyValues} (ha : a.Agrees A) (hb : b.Agrees B)
    (hac : a.acyclic = true) (hasp : a.aspherical = false)
    (hab : a.abelianFundamentalGroup = false) (ht : a.torsionFreeFundamentalGroup = false)
    (hi : b.finiteFundamentalGroup = false) :
    ({ b with
       simplyConnected := false, aspherical := false, abelianFundamentalGroup := false,
       finiteFundamentalGroup := false, torsionFreeFundamentalGroup := false } :
        HomotopyValues).Agrees X := by
  have hA := ha.acyclic.mpr hac
  have := hA.pathConnected
  have hj (x : X) : Joined p x := ⟨(h.route x).choose⟩
  have : PathConnectedSpace X := ⟨⟨p⟩, fun x y ↦ (hj x).symm.trans (hj y)⟩
  have na : ¬ AbelianFundamentalGroupSpace X := fun hx ↦
    Bool.false_ne_true (hab.symm.trans (ha.abelianFundamentalGroup.mp (h.abelian_left hx)))
  apply h.agrees_of_groups hA hb
  · exact iff_of_false (fun _ ↦ na ⟨fun _ _ _ ↦ Subsingleton.elim _ _⟩) Bool.false_ne_true
  · exact iff_of_false (fun _ ↦ Bool.false_ne_true
      (hasp.symm.trans (ha.aspherical.mp h.asphericalSpace_left))) Bool.false_ne_true
  · exact iff_of_false na Bool.false_ne_true
  · exact iff_of_false (fun hx ↦ Bool.false_ne_true
      (hi.symm.trans (hb.finiteFundamentalGroup.mp (h.symm.finite_left hx)))) Bool.false_ne_true
  · exact iff_of_false (fun hx ↦ Bool.false_ne_true
      (ht.symm.trans (ha.torsionFreeFundamentalGroup.mp (h.torsionFree_left hx))))
      Bool.false_ne_true

end TopologyByExample.Wedge.IsOpenWedge

namespace TopologyByExample.FinitePoset

namespace Code

variable {c k : Code}

theorem agrees_of_embedding {m : ℕ} {e : List ℕ} (d : ComponentHomotopyData k)
    (he : c.embedCheck k e m = true) : d.values.Agrees (↑(c.maskSet m) : Set c.Space) := by
  obtain ⟨f, hf⟩ := exists_equiv_of_embedCheck he
  exact d.agrees.of_homeomorph ((finsetCoeHomeomorph _).trans (homeomorphOfOrderEquiv f hf).symm)

theorem wedge_of_masks {m n : ℕ} (p : c.Space)
    (hu : c.upperMask m = true) (hv : c.upperMask n = true)
    (hcov : m ||| n = 2 ^ c.n - 1) (hpt : m &&& n = 2 ^ p.val) :
    Wedge.IsOpenWedge (↑(c.maskSet m)) (↑(c.maskSet n)) p := by
  apply Wedge.isOpenWedge_of_isUpperSet (isUpperSet_of_upperMask hu) (isUpperSet_of_upperMask hv)
  · ext x
    have hx : x ∈ c.maskSet (m ||| n) := by rw [hcov, maskSet_full]; exact Finset.mem_univ _
    simpa [mem_maskSet] using hx
  · ext x
    have hx : x ∈ c.maskSet (m &&& n) ↔ x = p := by rw [hpt, maskSet_two_pow]; simp
    simpa [mem_maskSet] using hx

end Code

/-- Reuse both summand certificates to check all nine homotopy coordinates of a wedge. -/
def ComponentHomotopyData.ofWedge {c k l : Code} {m n : ℕ} {e f : List ℕ}
    (a : ComponentHomotopyData k) (b : ComponentHomotopyData l)
    (p : c.Space) (ha : c.embedCheck k e m = true) (hb : c.embedCheck l f n = true)
    (hu : c.upperMask m = true) (hv : c.upperMask n = true)
    (hcov : m ||| n = 2 ^ c.n - 1) (hpt : m &&& n = 2 ^ p.val)
    (hac : a.values.acyclic = true) (hsc : b.values.simplyConnected = true)
    (hasp : b.values.aspherical = false) : ComponentHomotopyData c :=
  ⟨_, (Code.wedge_of_masks p hu hv hcov hpt).agrees (Code.agrees_of_embedding a ha)
    (Code.agrees_of_embedding b hb) hac hsc hasp⟩

end TopologyByExample.FinitePoset

end

end _Consolidated_005

-- Source: TopologyByExample.Wip.FiniteT0FastSemi
section _Consolidated_006

/-!
# Semiregularity of open wedges

In an upper-set topology, a common upper bound of points on different
sides must be the shared point. Use semiregularity on the side of the
second point to detect the order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.FinitePoset.Code

variable {c a b : Code} {p : c.Space} {A B : Set c.Space}

theorem semi_side {T : Type} [PartialOrder T] [TopologicalSpace T] [Topology.IsUpperSet T]
    {A B : Set T} {p : T} (h : Wedge.IsOpenWedge A B p)
    (sa : SemiregularSpace A)
    (x y : T) (hy : y ∈ A) (hc : ∀ z, y ≤ z → ∃ w, x ≤ w ∧ z ≤ w) : x ≤ y := by
  have up := Topology.IsUpperSet.isOpen_iff_isUpperSet.mp h.isOpen_left
  have side (u : A) (hs : ∀ z, y ≤ z → ∃ w, u.val ≤ w ∧ z ≤ w) : u.val ≤ y := by
    apply FiniteT0.semiregularSpace_iff_common_upper_bounds.mp sa u ⟨y, hy⟩
    intro z hz
    obtain ⟨w, hw, hw'⟩ := hs z hz
    exact ⟨⟨w, up hw u.property⟩, hw, hw'⟩
  by_cases hx : x ∈ A
  · exact side ⟨x, hx⟩ hc
  have hb := h.mem_right_of_notMem_left hx
  have hp (z) (hz : y ≤ z) : x ≤ p ∧ z ≤ p := by
    obtain ⟨w, hw, hw'⟩ := hc z hz
    have eq := h.eq_of_mem_of_mem (up (hz.trans hw') hy)
      (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp h.isOpen_right hw hb)
    exact eq ▸ And.intro hw hw'
  exact (hp y le_rfl).1.trans (side ⟨p, h.mem_left⟩ fun z hz ↦ ⟨p, le_rfl, (hp z hz).2⟩)

private theorem semi_embedding {l : List ℕ} {m : ℕ} (he : c.embedCheck a l m = true)
    (hs : SemiregularSpace a.Space) :
    SemiregularSpace (↑(c.maskSet m) : Set c.Space) := by
  obtain ⟨g, hg⟩ := exists_equiv_of_embedCheck he
  exact (Homeomorph.semiregularSpace_iff
    ((homeomorphOfOrderEquiv g hg).trans (finsetCoeHomeomorph _).symm)).mp hs

theorem semi_wedge {m n : ℕ} {l r : List ℕ} (p : c.Space)
    (hea : c.embedCheck a l m = true) (heb : c.embedCheck b r n = true)
    (hu : c.upperMask m = true) (hv : c.upperMask n = true)
    (hcov : m ||| n = 2 ^ c.n - 1) (hpt : m &&& n = 2 ^ p.val)
    (sa : SemiregularSpace a.Space) (sb : SemiregularSpace b.Space) :
    c.checkSemiregular = true := by
  have h := wedge_of_masks p hu hv hcov hpt
  rw [checkSemiregular_eq_true_iff, FiniteT0.semiregularSpace_iff_common_upper_bounds]
  intro x y hy
  by_cases ha : y ∈ c.maskSet m
  · exact semi_side h (semi_embedding hea sa) x y ha hy
  · exact semi_side h.symm (semi_embedding heb sb) x y (h.mem_right_of_notMem_left ha) hy

/-- Check the remaining coordinates when semiregularity is known. -/
def checksExceptSemiregular (c : Code) (w : ℕ) : Bool :=
  c.checkDiscrete == bit w 0 && c.checkIndiscrete == bit w 1 && c.checkEmpty == bit w 2 &&
    c.checkSizeOne == bit w 3 && c.checkAlmostDiscrete == bit w 4 &&
    c.checkUniquelyHomogeneous == bit w 5 && c.checkNormal == bit w 8 &&
    c.checkCompletelyNormal == bit w 9 && true == bit w 10 &&
    c.checkExtremallyDisconnected == bit w 11 && c.checkDimAtMostOne == bit w 12 &&
    c.checkConnected == bit w 13 && c.checkHereditarilyConnected == bit w 14 &&
    c.checkHyperconnected == bit w 15 && c.checkUltraconnected == bit w 16 &&
    c.checkBiconnected == bit w 17 && c.checkDispersionPoint == bit w 18

theorem cheap_of_semi {w : ℕ} (hs : c.checkSemiregular = true)
    (ho : c.checksExceptSemiregular w = true) : c.cheapAgrees w = true := by
  rwa [cheapAgrees, hs]

end TopologyByExample.FinitePoset.Code

end

end _Consolidated_006

-- Source: TopologyByExample.Wip.FiniteT0FastWedgeRow
section _Consolidated_007

/-!
# Certifying rigid wedges

Use the summands' rows to obtain the fixed-point and homotopy information.
Only the order, rigidity and Euler characteristic need checking on the new space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.FinitePoset.Code

variable {c a b : Code} {u v w : ℕ}

/-- The homotopy coordinates contained in a full row. -/
def RealisesWord32.data (h : a.RealisesWord32 u) : ComponentHomotopyData a :=
  ⟨⟨u.testBit 22, u.testBit 23, u.testBit 24, u.testBit 25, u.testBit 26,
    u.testBit 27, u.testBit 28, u.testBit 29, u.testBit 30⟩,
    ⟨h 22, h 23, h 24, h 25, h 26, h 27, h 28, h 29, h 30⟩⟩

private theorem fpp_embedding {e : List ℕ} {m : ℕ} (h : c.embedCheck a e m = true) :
    OrderFixedPointProperty (↑(c.maskSet m) : Set c.Space) ↔ FixedPointProperty a.Space := by
  obtain ⟨f, hf⟩ := exists_equiv_of_embedCheck h
  rw [← fixedPointProperty_iff]
  exact Homeomorph.fixedPointProperty_iff
    ((finsetCoeHomeomorph _).trans (homeomorphOfOrderEquiv f hf).symm)

private theorem cross {A B : Set c.Space} {p : c.Space} (h : Wedge.IsOpenWedge A B p)
    (x : c.Space) (hx : x ∈ A) (y : c.Space) (hy : y ∈ B) (hxy : x ≤ y) :
    x ≤ p ∧ p ≤ y := by
  have hA := Topology.IsUpperSet.isOpen_iff_isUpperSet.mp h.isOpen_left
  have := h.eq_of_mem_of_mem (hA hxy hx) hy
  exact this ▸ And.intro hxy le_rfl

private theorem rigidWedge {m n : ℕ} {e f : List ℕ} (p : c.Space)
    (ha : a.RealisesWord32 u) (hb : b.RealisesWord32 v)
    (hea : c.embedCheck a e m = true) (heb : c.embedCheck b f n = true)
    (hu : c.upperMask m = true) (hv : c.upperMask n = true)
    (hcov : m ||| n = 2 ^ c.n - 1) (hpt : m &&& n = 2 ^ p.val)
    (hac : u.testBit 27 = true) (hB : PathConnectedSpace (↑(c.maskSet n) : Set c.Space))
    {d : HomotopyValues} (hg : d.Agrees c.Space) (hasp : d.aspherical = false)
    (sa : u.testBit 10 = true) (sb : v.testBit 10 = true)
    (ho : c.checksExceptSemiregular w = true) (hr : RigidSpace c.Space)
    (heuler : (c.euler == 0) = bit w 31)
    (hrig : w.testBit 6 = true) (hab : w.testBit 7 = true)
    (hfpp : (u.testBit 19 && v.testBit 19) = w.testBit 19)
    (hhf : w.testBit 20 = true) (hh : w.testBit 21 = false)
    (hw : d.matchesWord w = true) : c.RealisesWord32 w := by
  have h := wedge_of_masks p hu hv hcov hpt
  have hA := (agrees_of_embedding ha.data hea).acyclic.mpr hac
  have : PathConnectedSpace c.Space := by
    rw [pathConnectedSpace_iff_univ, ← h.union_eq]
    exact (isPathConnected_iff_pathConnectedSpace.mpr hA.pathConnected).union
      (isPathConnected_iff_pathConnectedSpace.mpr inferInstance) ⟨p, h.mem_inter⟩
  have hs := semi_wedge p hea heb hu hv hcov hpt ((ha 10).mpr sa) ((hb 10).mpr sb)
  refine c.realisesWord32_of w (cheap_of_semi hs ho) (iff_of_true hr hrig)
    (iff_of_true (UpperBound.abelianHomeomorphismGroup_of_rigidSpace _) hab) ?_
    (iff_of_true (UpperBound.homeomorphismFixedPointProperty_of_rigidSpace _) hhf)
    (iff_of_false ?_ (by simp [hh])) heuler hg hw
  · have hall (x : c.Space) : x ∈ (↑(c.maskSet m) : Set c.Space) ∪ ↑(c.maskSet n) := by
      rw [h.union_eq]
      exact mem_univ _
    rw [fixedPointProperty_wedge_iff h.mem_left h.mem_right
        hall (cross h) (cross h.symm),
      fpp_embedding hea, fpp_embedding heb, ← hfpp, Bool.and_eq_true]
    exact and_congr (ha 19) (hb 19)
  · intro hspace
    have := FiniteT0.contractibleSpace_of_admitsHSpaceStructure hspace
    exact Bool.false_ne_true
      (hasp.symm.trans (hg.aspherical.mp CWComplexes.contractible_aspherical))

/-- A rigid open wedge with an acyclic left summand and simply connected, nonaspherical
right summand. -/
theorem realisesWedge {m n : ℕ} {e f : List ℕ} (p : c.Space)
    (ha : a.RealisesWord32 u) (hb : b.RealisesWord32 v)
    (hea : c.embedCheck a e m = true) (heb : c.embedCheck b f n = true)
    (hu : c.upperMask m = true) (hv : c.upperMask n = true)
    (hcov : m ||| n = 2 ^ c.n - 1) (hpt : m &&& n = 2 ^ p.val)
    (hac : u.testBit 27 = true) (hsc : v.testBit 22 = true) (hasp : v.testBit 23 = false)
    (sa : u.testBit 10 = true) (sb : v.testBit 10 = true)
    (ho : c.checksExceptSemiregular w = true) (hr : RigidSpace c.Space)
    (heuler : (c.euler == 0) = bit w 31)
    (hrig : w.testBit 6 = true) (hab : w.testBit 7 = true)
    (hfpp : (u.testBit 19 && v.testBit 19) = w.testBit 19)
    (hhf : w.testBit 20 = true) (hh : w.testBit 21 = false)
    (hw : (ComponentHomotopyData.ofWedge ha.data hb.data p hea heb hu hv hcov hpt
      hac hsc hasp).values.matchesWord w = true) : c.RealisesWord32 w := by
  have hB := (agrees_of_embedding hb.data heb).simplyConnected.mpr hsc
  exact rigidWedge p ha hb hea heb hu hv hcov hpt hac inferInstance
    (ComponentHomotopyData.ofWedge ha.data hb.data p hea heb hu hv hcov hpt
      hac hsc hasp).agrees rfl sa sb ho hr heuler hrig hab hfpp hhf hh hw

/-- A rigid wedge with nonabelian torsion on the left and an infinite group on the right. -/
theorem realisesTorsionWedge {m n : ℕ} {e f : List ℕ} (p : c.Space)
    (ha : a.RealisesWord32 u) (hb : b.RealisesWord32 v)
    (hea : c.embedCheck a e m = true) (heb : c.embedCheck b f n = true)
    (hu : c.upperMask m = true) (hv : c.upperMask n = true)
    (hcov : m ||| n = 2 ^ c.n - 1) (hpt : m &&& n = 2 ^ p.val)
    (hac : u.testBit 27 = true) (hasp : u.testBit 23 = false)
    (hna : u.testBit 24 = false) (ht : u.testBit 26 = false)
    (hi : v.testBit 25 = false) (hconn : v.testBit 13 = true)
    (sa : u.testBit 10 = true) (sb : v.testBit 10 = true)
    (ho : c.checksExceptSemiregular w = true) (hr : RigidSpace c.Space)
    (heuler : (c.euler == 0) = bit w 31)
    (hrig : w.testBit 6 = true) (hab : w.testBit 7 = true)
    (hfpp : (u.testBit 19 && v.testBit 19) = w.testBit 19)
    (hhf : w.testBit 20 = true) (hh : w.testBit 21 = false)
    (hw : ({ hb.data.values with
      simplyConnected := false, aspherical := false, abelianFundamentalGroup := false,
      finiteFundamentalGroup := false, torsionFreeFundamentalGroup := false } :
        HomotopyValues).matchesWord w = true) : c.RealisesWord32 w := by
  have h := wedge_of_masks p hu hv hcov hpt
  obtain ⟨g, hg⟩ := exists_equiv_of_embedCheck heb
  let j := (homeomorphOfOrderEquiv g hg).trans (finsetCoeHomeomorph _).symm
  have : PreconnectedSpace b.Space := (hb 13).mpr hconn
  have : Nonempty b.Space := ⟨j.symm ⟨p, h.mem_right⟩⟩
  have : PathPreconnectedSpace b.Space :=
    FiniteT0.pathPreconnectedSpace_iff_preconnectedSpace.mpr inferInstance
  have : PathConnectedSpace b.Space := PathPreconnectedSpace.pathConnectedSpace
  have hB := j.surjective.pathConnectedSpace j.continuous
  exact rigidWedge p ha hb hea heb hu hv hcov hpt hac hB
    (h.agrees_torsion (agrees_of_embedding ha.data hea) (agrees_of_embedding hb.data heb)
      hac hasp hna ht hi) rfl sa sb ho hr heuler hrig hab hfpp hhf hh hw

end TopologyByExample.FinitePoset.Code

end

end _Consolidated_007

-- Source: TopologyByExample.Wip.FiniteT0ReductionAsphericalGluing
section _Consolidated_008

/-!
# Asphericity under finite-space gluing

Whitehead's union theorem and its specialization to an open wedge can use the
proved Hurewicz theorem for simply connected acyclic spaces. These forms apply
to finite-space models built by open gluing once the injections on fundamental
groups have been established.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample

/-- A directed open union of aspherical spaces is aspherical. A pair of based cubes and their
basepoint lie in a common member of the cover by compactness. -/
theorem asphericalSpace_of_directed_open_cover
    {X ι : Type*} [TopologicalSpace X] [Nonempty ι]
    (U : ι → Set X) (hU : ∀ i, IsOpen (U i)) (hcover : ⋃ i, U i = univ)
    (hdir : Directed (· ⊆ ·) U) (hasph : ∀ i, AsphericalSpace (U i)) :
    AsphericalSpace X := by
  refine ⟨fun x n hn ↦ ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦ ?_⟩⟩
  let S := range p.val ∪ range q.val ∪ {x}
  have hc : IsCompact S :=
    ((isCompact_range p.val.continuous).union (isCompact_range q.val.continuous)).union
      isCompact_singleton
  obtain ⟨i, hi⟩ := hc.elim_directed_cover U hU (hcover.symm ▸ subset_univ S) hdir
  let xU : U i := ⟨x, hi (Or.inr (mem_singleton x))⟩
  let pU : GenLoop (Fin n) (U i) xU :=
    ⟨⟨fun t ↦ ⟨p.val t, hi (Or.inl (Or.inl (mem_range_self t)))⟩,
      p.val.continuous.subtype_mk _⟩, fun t ht ↦ Subtype.ext (p.property t ht)⟩
  let qU : GenLoop (Fin n) (U i) xU :=
    ⟨⟨fun t ↦ ⟨q.val t, hi (Or.inl (Or.inr (mem_range_self t)))⟩,
      q.val.continuous.subtype_mk _⟩, fun t ht ↦ Subtype.ext (q.property t ht)⟩
  have he : (Quotient.mk' pU : HomotopyGroup.Pi n (U i) xU) = Quotient.mk' qU :=
    (hasph i).out xU n hn |>.elim _ _
  obtain ⟨H⟩ : GenLoop.Homotopic pU qU := Quotient.exact he
  exact Quotient.sound ⟨{
    toContinuousMap := (ContinuousMap.subtypeVal (U i)).comp H.toContinuousMap
    map_zero_left := fun t ↦ congrArg Subtype.val (H.apply_zero t)
    map_one_left := fun t ↦ congrArg Subtype.val (H.apply_one t)
    prop' := fun s t ht ↦ congrArg Subtype.val (H.eq_fst s ht) }⟩

/-- An open wedge of finite spaces is aspherical exactly when its pieces are. -/
theorem Wedge.IsOpenWedge.asphericalSpace_iff_finite
    {X : Type*} [TopologicalSpace X] [Finite X] [T0Space X] [PathConnectedSpace X]
    {U V : Set X} {p : X} (h : Wedge.IsOpenWedge U V p) :
    AsphericalSpace X ↔ AsphericalSpace U ∧ AsphericalSpace V :=
  h.asphericalSpace_iff_of_finite hurewiczAcyclic

/-- Whitehead's theorem for an open union of finite aspherical spaces with an
aspherical intersection and injective maps on fundamental groups. -/
theorem AsphericalUnion.asphericalSpace_finite
    {X : Type*} [TopologicalSpace X] [Finite X] [T0Space X] [PathConnectedSpace X]
    {U V : Set X} (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = univ)
    [AsphericalSpace U] [AsphericalSpace V] [AsphericalSpace (U ∩ V : Set X)]
    (iU : AsphericalUnion.PiOneInjective U) (iV : AsphericalUnion.PiOneInjective V)
    (iUV : AsphericalUnion.PiOneInjective (U ∩ V)) : AsphericalSpace X :=
  AsphericalUnion.asphericalSpace_of_finite hU hV hUV iU iV iUV hurewiczAcyclic

assert_standard_axioms Wedge.IsOpenWedge.asphericalSpace_iff_finite
assert_standard_axioms AsphericalUnion.asphericalSpace_finite
assert_standard_axioms asphericalSpace_of_directed_open_cover

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Wip.FiniteT0FastPerfectWedge
section _Consolidated_009

/-!
# Wedges of finite aspherical spaces with infinite nonabelian fundamental groups

Positive-degree homology splits across an open wedge. The degree-zero
contribution occurs only once. An infinite nonabelian subgroup in one
summand persists by retraction, and both groups stay perfect when both
summands have trivial first homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.PerfectWedge

open Wedge CWComplexes FiniteT0 Module

variable {T X Y : Type} [TopologicalSpace T] [TopologicalSpace X] [TopologicalSpace Y]
    {U V : Set T} {p : T}

/-- An aspherical space with infinite nonabelian group and nontrivial rational
homology in positive degree. Record torsion-freeness of homology and
perfectness of π₁. -/
@[expose] def values (tf : Bool) (perfect : Bool := true) : HomotopyValues :=
  ⟨false, true, false, false, true, false, false, tf, perfect⟩

/-- Positive homology of a wedge, expressed in terms of the original summands. -/
noncomputable def split (h : IsOpenWedge U V p) (a : U ≃ₜ X) (b : V ≃ₜ Y)
    (R : Type) [CommRing R] (n : ℕ) :
    SingularHomology R T (n + 1) ≃ₗ[R]
      SingularHomology R X (n + 1) × SingularHomology R Y (n + 1) :=
  (h.singularHomologyEquiv R n).symm.trans
    ((homotopyEquivSingularHomologyEquiv R a.toHomotopyEquiv _).prodCongr
      (homotopyEquivSingularHomologyEquiv R b.toHomotopyEquiv _))

variable [PathConnectedSpace T] [PathConnectedSpace X] [PathConnectedSpace Y]

theorem torsion (h : IsOpenWedge U V p) (a : U ≃ₜ X) (b : V ≃ₜ Y) :
    TorsionFreeHomologySpace T ↔ TorsionFreeHomologySpace X ∧ TorsionFreeHomologySpace Y := by
  let e := split h a b ℤ
  have zero (Z : Type) [TopologicalSpace Z] [PathConnectedSpace Z]
      (x : SingularHomology ℤ Z 0) (k : ℕ) (hk : k ≠ 0) (hx : k • x = 0) : x = 0 := by
    let f := pathConnectedSingularHomologyZeroEquiv ℤ (X := Z)
    have hz := congrArg f hx
    rw [map_nsmul, map_zero, nsmul_eq_mul] at hz
    exact f.injective (((mul_eq_zero.mp hz).resolve_left (by exact_mod_cast hk)).trans
      (map_zero f).symm)
  constructor
  · intro ht
    have cancel (n : ℕ) (z : SingularHomology ℤ X (n + 1) × SingularHomology ℤ Y (n + 1))
        (k : ℕ) (hk : k ≠ 0) (hz : k • z = 0) : z = 0 := by
      apply (e n).symm.injective
      rw [map_zero]
      exact ht.out _ _ k hk (by rw [← map_nsmul, hz, map_zero])
    constructor
    · constructor
      rintro (_ | n) x k hk hx
      · exact zero X x k hk hx
      exact congrArg Prod.fst (cancel n (x, 0) k hk (by rw [Prod.smul_mk, hx, smul_zero]; rfl))
    · constructor
      rintro (_ | n) x k hk hx
      · exact zero Y x k hk hx
      exact congrArg Prod.snd (cancel n (0, x) k hk (by rw [Prod.smul_mk, hx, smul_zero]; rfl))
  · rintro ⟨hx, hy⟩
    constructor
    rintro (_ | n) z k hk hz
    · exact zero T z k hk hz
    have he := congrArg (e n) hz
    rw [map_nsmul, map_zero] at he
    apply (e n).injective
    rw [map_zero]
    exact Prod.ext (hx.out _ _ k hk (congrArg Prod.fst he))
      (hy.out _ _ k hk (congrArg Prod.snd he))

variable [Finite T] [T0Space T]

theorem agreesRight (h : IsOpenWedge U V p) (a : U ≃ₜ X) (b : V ≃ₜ Y)
    {l r perfect q : Bool} (hx : (values l perfect).Agrees X) (hy : AsphericalSpace Y)
    (h1y : TrivialFirstHomologySpace Y ↔ q = true)
    (ty : TorsionFreeHomologySpace Y ↔ r = true) :
    (values (l && r) (perfect && q)).Agrees T := by
  have hu := hx.of_homotopyEquiv a.toHomotopyEquiv
  have hv := (asphericalSpace_iff_of_homotopyEquiv b.toHomotopyEquiv).mpr hy
  have ha := h.asphericalSpace_iff_finite.mpr
    ⟨hu.aspherical.mpr rfl, hv⟩
  have nab : ¬ AbelianFundamentalGroupSpace T :=
    fun hp ↦ Bool.false_ne_true (hu.abelianFundamentalGroup.mp (h.abelian_left hp))
  have nf : ¬ FiniteFundamentalGroupSpace T :=
    fun hp ↦ Bool.false_ne_true (hu.finiteFundamentalGroup.mp (h.finite_left hp))
  have nq : ¬ RationallyAcyclicSpace T := by
    intro hp
    apply Bool.false_ne_true
    apply hx.rationallyAcyclic.mp
    refine ⟨inferInstance, fun n hn ↦ ?_⟩
    obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n ≠ 0)
    have := hp.vanish (m + 1) hn
    have := (split h a b ℚ m).symm.toEquiv.subsingleton
    exact ⟨fun x y ↦ congrArg Prod.fst (Subsingleton.elim
      ((x, 0) : SingularHomology ℚ X (m + 1) × SingularHomology ℚ Y (m + 1)) (y, 0))⟩
  have h1 : TrivialFirstHomologySpace T ↔ (perfect && q) = true := by
    rw [Bool.and_eq_true]
    constructor
    · intro ht
      have := ht.out
      have := (split h a b ℤ 0).symm.toEquiv.subsingleton
      refine ⟨hx.trivialFirstHomology.mp ?_, h1y.mp ?_⟩
      · exact ⟨⟨fun x y ↦ congrArg Prod.fst (Subsingleton.elim
          ((x, 0) : SingularHomology ℤ X 1 × SingularHomology ℤ Y 1) (y, 0))⟩⟩
      · exact ⟨⟨fun x y ↦ congrArg Prod.snd (Subsingleton.elim
          ((0, x) : SingularHomology ℤ X 1 × SingularHomology ℤ Y 1) (0, y))⟩⟩
    rintro ⟨hp, hq⟩
    have := (hx.trivialFirstHomology.mpr hp).out
    have := (h1y.mpr hq).out
    exact ⟨(split h a b ℤ 0).toEquiv.subsingleton⟩
  exact ⟨iff_of_false (fun _ ↦ nab ⟨fun _ _ _ ↦ Subsingleton.elim _ _⟩) Bool.false_ne_true,
    iff_of_true ha rfl, iff_of_false nab Bool.false_ne_true, iff_of_false nf Bool.false_ne_true,
    iff_of_true torsionFreeFundamentalGroupSpace_of_aspherical rfl,
    iff_of_false (fun _ ↦ nq acyclic_rationallyAcyclic) Bool.false_ne_true,
    iff_of_false nq Bool.false_ne_true,
    (torsion h a b).trans ((and_congr hx.torsionFreeHomology ty).trans
      (by simp [values])), h1⟩

theorem agrees (h : IsOpenWedge U V p) (a : U ≃ₜ X) (b : V ≃ₜ Y)
    {l r perfect : Bool} (hx : (values l perfect).Agrees X) (hy : (values r perfect).Agrees Y) :
    (values (l && r) perfect).Agrees T := by
  simpa only [Bool.and_self] using agreesRight (q := perfect) (r := r) h a b hx
    (hy.aspherical.mpr rfl) hy.trivialFirstHomology hy.torsionFreeHomology

theorem euler [Finite X] [Finite Y] [T0Space X] [T0Space Y]
    (h : IsOpenWedge U V p) (a : U ≃ₜ X) (b : V ≃ₜ Y) :
    eulerNumber T = eulerNumber X + eulerNumber Y - 1 := by
  let n := Nat.card T + Nat.card X + Nat.card Y
  have zero (Z : Type) [TopologicalSpace Z] [PathConnectedSpace Z] :
      finrank ℚ (SingularHomology ℚ Z 0) = 1 :=
    (pathConnectedSingularHomologyZeroEquiv ℚ).finrank_eq.trans (finrank_self ℚ)
  rw [← ratEulerSum_eq_eulerNumber (show Nat.card T ≤ 1 + n by unfold n; omega),
    ← ratEulerSum_eq_eulerNumber (show Nat.card X ≤ 1 + n by unfold n; omega),
    ← ratEulerSum_eq_eulerNumber (show Nat.card Y ≤ 1 + n by unfold n; omega)]
  unfold ratEulerSum
  simp only [Finset.sum_range_add _ 1 n, Finset.sum_range_one, zero, pow_zero,
    Nat.cast_one, one_mul]
  have eq (m : ℕ) : finrank ℚ (SingularHomology ℚ T (1 + m)) =
      finrank ℚ (SingularHomology ℚ X (1 + m)) + finrank ℚ (SingularHomology ℚ Y (1 + m)) := by
    have := moduleFinite_ratHomology (X := X) (m + 1)
    have := moduleFinite_ratHomology (X := Y) (m + 1)
    rw [add_comm 1 m, (split h a b ℚ m).finrank_eq, finrank_prod]
  simp only [eq, Nat.cast_add, mul_add, Finset.sum_add_distrib]
  ring

assert_standard_axioms agrees
assert_standard_axioms euler

end TopologyByExample.FinitePoset.PerfectWedge

end

end _Consolidated_009

-- Source: TopologyByExample.Wip.FiniteT0FastPairedWedge
section _Consolidated_010

/-!
# Attaching summands in pairs

Choose a maximal point and its image under a free involution. Attach one
copy of a second space at each of these two points and exchange the copies.
The resulting involution is still free. This changes the Euler characteristic
by twice the reduced Euler characteristic of the attached space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.PerfectWedge

open Wedge FiniteT0 Set

variable {X Y : Type} [PartialOrder X] [PartialOrder Y] [TopologicalSpace X]
    [TopologicalSpace Y] [Topology.IsUpperSet X] [Topology.IsUpperSet Y]
    [Finite X] [Finite Y] {l r perfect : Bool} {m n : ℤ}

/-- The data retained at each attachment. -/
structure Piece (X : Type) [TopologicalSpace X] [Finite X]
    (tf : Bool) (χ : ℤ) (perfect : Bool := true) : Prop where
  connected : PathConnectedSpace X
  homotopy : (values tf perfect).Agrees X
  number : eulerNumber X = χ
  wide : ¬ DimAtMostOneSpace X

/-- Two axes meeting at the chosen points. -/
@[expose] def axes (x : X) (y : Y) : Set (X × Y) := {z | z.2 = y ∨ z.1 = x}

theorem axes_data [PathConnectedSpace X] [PathConnectedSpace Y] {x : X} {y : Y}
    (hx : IsMax x) (hy : IsMax y) (hd : ¬ DimAtMostOneSpace X) :
    PathConnectedSpace (axes x y) ∧ ¬ DimAtMostOneSpace (axes x y) ∧
      ∃ (A B : Set (axes x y)) (p : axes x y), IsOpenWedge A B p ∧
        Nonempty (A ≃ₜ X) ∧ Nonempty (B ≃ₜ Y) := by
  let A : Set (axes x y) := {z | z.val.2 = y}
  let B : Set (axes x y) := {z | z.val.1 = x}
  let p : axes x y := ⟨(x, y), Or.inl rfl⟩
  have h : IsOpenWedge A B p := by
    apply isOpenWedge_of_isUpperSet
    · intro z w hzw hz
      exact le_antisymm (hy (le_trans (le_of_eq (Eq.symm hz)) hzw.2))
        (le_trans (le_of_eq (Eq.symm hz)) hzw.2)
    · intro z w hzw hz
      exact le_antisymm (hx (le_trans (le_of_eq (Eq.symm hz)) hzw.1))
        (le_trans (le_of_eq (Eq.symm hz)) hzw.1)
    · exact eq_univ_of_forall fun z ↦ z.property
    · exact Set.ext fun z ↦ ⟨fun hz ↦ Subtype.ext (Prod.ext hz.2 hz.1),
        fun hz ↦ (show z = p from hz).symm ▸ (show p ∈ A ∩ B from ⟨rfl, rfl⟩)⟩
  let f : A ≃ₜ X := {
    toFun z := z.val.val.1
    invFun u := ⟨⟨(u, y), Or.inl rfl⟩, rfl⟩
    left_inv z := Subtype.ext (Subtype.ext (Prod.ext rfl (Eq.symm z.property)))
    right_inv _ := rfl
    continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).fst
    continuous_invFun := ((continuous_id.prodMk continuous_const).subtype_mk _).subtype_mk _ }
  let g : B ≃ₜ Y := {
    toFun z := z.val.val.2
    invFun v := ⟨⟨(x, v), Or.inr rfl⟩, rfl⟩
    left_inv z := Subtype.ext (Subtype.ext (Prod.ext (Eq.symm z.property) rfl))
    right_inv _ := rfl
    continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).snd
    continuous_invFun := ((continuous_const.prodMk continuous_id).subtype_mk _).subtype_mk _ }
  have ha : IsPathConnected A := isPathConnected_iff_pathConnectedSpace.mpr
    (f.symm.surjective.pathConnectedSpace f.symm.continuous)
  have hb : IsPathConnected B := isPathConnected_iff_pathConnectedSpace.mpr
    (g.symm.surjective.pathConnectedSpace g.symm.continuous)
  have ht : PathConnectedSpace (axes x y) :=
    pathConnectedSpace_iff_univ.mpr (h.union_eq ▸ ha.union hb ⟨p, h.mem_inter⟩)
  refine ⟨ht, ?_, A, B, p, h, ⟨f⟩, ⟨g⟩⟩
  intro hdim
  apply hd
  apply FinitePoset.dimAtMostOneSpace_iff.mpr
  intro z
  by_cases mz : IsMin z
  · have hs : (minimalBelow z).Subsingleton := fun u hu v hv ↦
      (le_antisymm hu.2 (mz hu.2)).trans (le_antisymm (mz hv.2) hv.2)
    exact (ncard_le_one_iff_subsingleton.mpr hs).trans (by decide)
  let embed (u : X) : axes x y := ⟨(u, y), Or.inl rfl⟩
  refine le_trans ?_ (FinitePoset.dimAtMostOneSpace_iff.mp hdim (embed z))
  refine ncard_le_ncard_of_injOn embed (fun u hu ↦ ⟨?_, hu.2, le_rfl⟩)
    (fun u _ v _ e ↦ congrArg (fun t : axes x y ↦ t.val.1) e)
  intro v hv
  rcases v.property with k | k
  · exact ⟨hu.1 hv.1, le_of_eq (Eq.symm k)⟩
  · have hxu : x ≤ u := (le_of_eq (Eq.symm k)).trans hv.1
    exact (mz ((le_antisymm hu.2 ((hx (hxu.trans hu.2)).trans hxu)) ▸ hu.1)).elim

end TopologyByExample.FinitePoset.PerfectWedge

namespace TopologyByExample.FinitePoset.FixedWedge

open PerfectWedge

/-- The first maximal point in the given enumeration. -/
@[expose] def firstMax (p : Model) [Nonempty p.carrier] : {x : p.carrier // IsMax x} :=
  letI := p.maxDec
  let xs := p.points.filter fun x ↦ decide (IsMax x)
  let ys := xs.attachWith IsMax (fun _ h ↦ of_decide_eq_true (List.mem_filter.mp h).2)
  ys.head (by
    obtain ⟨x⟩ := ‹Nonempty p.carrier›
    obtain ⟨y, _, hy⟩ := Finite.exists_le_maximal (p := fun _ ↦ True) (a := x) trivial
    have hm : IsMax y := fun _ h ↦ hy.2 trivial h
    exact List.ne_nil_of_mem (show (⟨y, hm⟩ : {x // IsMax x}) ∈ ys from
      (List.mem_attachWith _ _).mpr (List.mem_filter.mpr ⟨p.complete _, decide_eq_true hm⟩)))

/-- Enumerate both axes, skipping the common point on the second axis. -/
@[expose] def joined (a b : Model) (x : a.carrier) (y : b.carrier) : Model :=
  letI : DecidableEq b.carrier := fun u v ↦
    decidable_of_iff (b.label u = b.label v) b.label.injective.eq_iff
  let l : a.carrier → axes x y := fun z ↦ ⟨(z, y), Or.inl rfl⟩
  let r : b.carrier → axes x y := fun z ↦ ⟨(x, z), Or.inr rfl⟩
  let part : axes x y ↪ a.carrier ⊕ b.carrier :=
    ⟨fun z ↦ if z.val.2 = y then Sum.inl z.val.1 else Sum.inr z.val.2, by
      apply Function.LeftInverse.injective (g := Sum.elim l r)
      rintro ⟨⟨u, v⟩, h⟩
      change v = y ∨ u = x at h
      by_cases hv : v = y
      · subst v
        simp [l]
      · obtain rfl := h.resolve_left hv
        simp [hv, r]⟩
  { carrier := axes x y
    width := a.width + b.width
    label := part.trans ((a.label.sumMap b.label).trans finSumFinEquiv.toEmbedding)
    points := a.points.map l ++ (b.points.filter fun z ↦ decide (z ≠ y)).map r
    nodup := by
      have hl : Function.Injective l := fun _ _ h ↦ congrArg (fun z ↦ z.val.1) h
      have hr : Function.Injective r := fun _ _ h ↦ congrArg (fun z ↦ z.val.2) h
      refine List.nodup_append.mpr ⟨a.nodup.map hl, (b.nodup.filter _).map hr, ?_⟩
      intro z hz w hz' hzw
      subst w
      obtain ⟨u, _, rfl⟩ := List.mem_map.mp hz
      obtain ⟨v, hv, eq⟩ := List.mem_map.mp hz'
      exact (of_decide_eq_true (List.mem_filter.mp hv).2) (congrArg (fun z ↦ z.val.2) eq)
    complete := by
      rintro ⟨⟨u, v⟩, h⟩
      change v = y ∨ u = x at h
      by_cases hv : v = y
      · subst v
        exact List.mem_append_left _ (List.mem_map_of_mem (f := l) (a.complete u))
      · obtain rfl := h.resolve_left hv
        exact List.mem_append_right _ (List.mem_map_of_mem (f := r)
          (List.mem_filter.mpr ⟨b.complete v, decide_eq_true hv⟩))
    compareLE := fun z w ↦
      decidable_of_iff (z.val.1 ≤ w.val.1 ∧ z.val.2 ≤ w.val.2) Iff.rfl }

end TopologyByExample.FinitePoset.FixedWedge

namespace TopologyByExample.FinitePoset.PerfectWedge

open FiniteT0

/-- Data needed on the attached copies. They may be rationally acyclic. -/
structure Side (r : Bool) (n : ℤ) (perfect : Bool) where
  /-- The enumerated summand. -/
  model : Model
  /-- The point where each copy is attached. -/
  anchor : {x : model.carrier // IsMax x}
  /-- The summand is connected. -/
  connected : PathConnectedSpace model.carrier
  /-- The summand is aspherical. -/
  aspherical : AsphericalSpace model.carrier
  /-- First homology of the summand. -/
  first : TrivialFirstHomologySpace model.carrier ↔ perfect = true
  /-- Torsion in integral homology of the summand. -/
  torsion : TorsionFreeHomologySpace model.carrier ↔ r = true
  /-- Euler characteristic of the summand. -/
  number : eulerNumber model.carrier = n

/-- An enumerated space with the indicated invariants and a free involution. -/
structure Free (tf : Bool) (χ : ℤ) (perfect : Bool := true) where
  /-- The underlying order. -/
  model : Model
  /-- One of the two exchanged attachment points. -/
  anchor : {x : model.carrier // IsMax x}
  /-- The symmetry. -/
  turn : Equiv.Perm model.carrier
  /-- The properties of the underlying order. -/
  piece : Piece model.carrier tf χ perfect
  /-- The symmetry acts by order automorphisms. -/
  order : PreservesOrder turn
  /-- The symmetry acts freely. -/
  moves : ∀ z, turn z ≠ z
  /-- Applying the symmetry twice fixes every point. -/
  twice : ∀ z, turn (turn z) = z

variable {l r perfect : Bool} {m n : ℤ}

theorem attachSide {X : Type} [PartialOrder X] [TopologicalSpace X] [Topology.IsUpperSet X]
    [Finite X] (a : Piece X l m perfect) (b : Side r n perfect) {x : X}
    (hx : IsMax x) : Piece (axes x b.anchor.val) (l && r) (m + n - 1) perfect := by
  have := a.connected
  have := b.connected
  have := t0Space_of_isUpperSet (α := X)
  obtain ⟨ht, hd, A, B, p, h, ⟨f⟩, ⟨g⟩⟩ := axes_data hx b.anchor.property a.wide
  refine ⟨ht, ?_, by rw [euler h f g, a.number, b.number], hd⟩
  simpa using agreesRight h f g a.homotopy b.aspherical b.first b.torsion

/-- Attach two copies at exchanged maximal points and exchange the copies. -/
@[expose] def Free.attachPair (a : Free l m perfect) (b : Side r n perfect) :
    Free (l && r) (m + 2 * (n - 1)) perfect := by
  let e := a.turn
  have c := a.piece
  have ho : PreservesOrder e := a.order
  have hf : ∀ z, e z ≠ z := a.moves
  have ht : ∀ z, e (e z) = z := a.twice
  let x := a.anchor.val
  let y := b.anchor.val
  have hx : IsMax x := a.anchor.property
  have hy : IsMax y := b.anchor.property
  let q : axes x y := ⟨(e x, y), Or.inl rfl⟩
  have hq : IsMax q := fun _ h ↦
    (((Decoration.isMax_apply_iff_of_preservesOrder ho x).mpr hx).prodMk hy) h
  let T := axes q y
  have d : Piece T (l && r) (m + 2 * (n - 1)) perfect := by
    have hh := attachSide (attachSide c b hx) b hq
    rw [show (l && r && r) = (l && r) by cases l <;> cases r <;> rfl,
      show m + n - 1 + n - 1 = m + 2 * (n - 1) by ring] at hh
    exact hh
  have left (z : T) : (e z.val.1.val.1, z.val.2) ∈ axes x y := by
    rcases z.property with h | h
    · exact Or.inl h
    · change z.val.1 = q at h
      rw [h]
      exact Or.inr (ht x)
  let turn (z : T) : T := ⟨(⟨_, left z⟩, z.val.1.val.2), by
    rcases z.val.1.property with h | h
    · exact Or.inl h
    · have hz : z.val.2 = y := by
        rcases z.property with k | k
        · exact k
        · exact (hf x ((congrArg (fun t : axes x y ↦ t.val.1) k).symm.trans h)).elim
      exact Or.inr (Subtype.ext (Prod.ext (congrArg e h) hz))⟩
  have twice (z : T) : turn (turn z) = z :=
    Subtype.ext (Prod.ext (Subtype.ext (Prod.ext (ht _) rfl)) rfl)
  let z : T := ⟨(q, y), Or.inl rfl⟩
  have hz : IsMax z := fun _ h ↦ ⟨hq h.1, hy h.2⟩
  let p := FixedWedge.joined a.model b.model x y
  let u := FixedWedge.joined p b.model q y
  refine ⟨u, ⟨z, hz⟩, ⟨turn, turn, twice, twice⟩, d, ?_, ?_, twice⟩
  · intro u v
    exact ⟨fun h ↦ ⟨⟨(ho _ _).mp h.1.1, h.2⟩, h.1.2⟩,
      fun h ↦ ⟨⟨(ho _ _).mpr h.1.1, h.2⟩, h.1.2⟩⟩
  · exact fun z h ↦ hf _ (congrArg (fun t : T ↦ t.val.1.val.1) h)

assert_standard_axioms Free.attachPair

end TopologyByExample.FinitePoset.PerfectWedge

end

end _Consolidated_010

end _Consolidated_001

-- Source: TopologyByExample.Slices.FiniteT0.Pi1CertificatesPart02
section _Consolidated_002

/-!
# `TopologyByExample.Slices.FiniteT0.Pi1CertificatesPart02`

Consolidated from 2 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Wip.FiniteT0ReducedFreeObstruction
section _Consolidated_001

/-!
# Detecting higher homology in spaces with free fundamental group

An aspherical finite T₀ space with free fundamental group has no homology above degree one.
An integral homology certificate can exhibit a surviving class directly by giving a free
block or a pair with a nonunit coefficient at level three or higher.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.GroupCert

theorem Pres.isFreeGroup_of_rels_eq_nil (P : Pres) (h : P.rels = []) : IsFreeGroup P.Group := by
  let f : P.Group →* FreeGroup (Fin P.gens) :=
    PresentedGroup.toGroup (f := FreeGroup.of) (by
      rintro _ ⟨r, hr, rfl⟩
      simp [h] at hr)
  have hz : ∀ u, f (PresentedGroup.mk P.relSet u) = u := fun u => by
    simp only [f, PresentedGroup.toGroup, PresentedGroup.mk]
    exact congrFun (congrArg DFunLike.coe (FreeGroup.lift_of_eq_id _)) u
  suffices Function.Bijective f from IsFreeGroup.ofMulEquiv (MulEquiv.ofBijective f this).symm
  refine ⟨?_, fun y ↦ ⟨_, hz y⟩⟩
  intro x y hxy
  induction x using PresentedGroup.induction_on with
  | H z =>
    induction y using PresentedGroup.induction_on with
    | H z' =>
      rw [hz, hz] at hxy
      rw [hxy]

end TopologyByExample.GroupCert

namespace TopologyByExample.FinitePoset.HomologyCert

open Code OrderHomologyR

theorem aspherical_iff_false_of_free_of_higher {c : Code} {C : Cert} {T : ℕ}
    {x : c.Space} {P : GroupCert.Pres} (hc : PathConnectedSpace c.Space)
    (e : FundamentalGroup c.Space x ≃* P.Group) (hr : P.rels = [])
    (h : C.Sound c T) {n : ℕ} (hb : C.blocks.any (Block.badAt (n + 3)) = true) :
    AsphericalSpace c.Space ↔ false = true := by
  refine iff_of_false (fun ha ↦ ?_) Bool.false_ne_true
  have := P.isFreeGroup_of_rels_eq_nil hr
  have free (y : c.Space) : IsFreeGroup (FundamentalGroup c.Space y) :=
    IsFreeGroup.ofMulEquiv (e.symm.trans
      (FundamentalGroup.fundamentalGroupMulEquivOfPathConnected x y))
  have hex := (subsingleton_singularHomology_succ_iff ℤ (P := c.Space) (n + 1)).mp
    ((homology_of_aspherical_free free).2 (n + 2) (by omega)).1
  rcases exists_bad hb with ⟨a, hB⟩ | ⟨v, a, b, hB, hv⟩
  · obtain ⟨hz, hnot⟩ := not_exact_of_free (R := ℤ) h hB
    exact hnot (hex hz)
  · obtain ⟨hz, -, hu⟩ := not_mem_range_of_pair (R := ℤ) h hB
    exact hv (Int.isUnit_iff.mp (hu (hex hz)))

end TopologyByExample.FinitePoset.HomologyCert

end

end _Consolidated_001

-- Source: TopologyByExample.Wip.FiniteT0WedgeGroup
section _Consolidated_002

/-!
# The fundamental group of an open wedge of upper set spaces

Each strict edge belongs to exactly one summand. Map its holonomy label
into the corresponding factor of the free product. Every strict triangle
is contained in one summand, so the labelling still satisfies the cocycle
condition. Van Kampen identifies its holonomy with the required isomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section


open Set Function Monoid

namespace TopologyByExample.Wedge.IsOpenWedge

open FinitePoset.EdgePath AsphericalUnion

variable {X : Type} [PartialOrder X] [TopologicalSpace X] [Topology.IsUpperSet X]
  {A B : Set X} {p : X}

private theorem labels [PathConnectedSpace X] (x : X) :
    ∃ (l : Edge X → FundamentalGroup X x) (h : IsCocycle l),
      Bijective (loopHom (holonomy h) x) := by
  classical
  let T := (nonempty_rootedTree x).some
  let e := (fundamentalGroupMulEquiv T).symm
  refine ⟨_, isCocycle_mapLabel e.toMonoidHom (isCocycle_gen T), ?_⟩
  rw [loopHom_holonomy_mapLabel _ (isCocycle_gen T)]
  exact e.bijective.comp (fundamentalGroupMulEquiv T).bijective

private theorem patch {G : Type} [Group G] (h : IsOpenWedge A B p)
    {l : Edge A → G} {r : Edge B → G} (hl : IsCocycle l) (hr : IsCocycle r) :
    ∃ L : Edge X → G, IsCocycle L ∧ pullLabel (OrderEmbedding.subtype (· ∈ A)) L = l ∧
      pullLabel (OrderEmbedding.subtype (· ∈ B)) L = r := by
  classical
  have u := Topology.IsUpperSet.isOpen_iff_isUpperSet.mp h.isOpen_left
  have v := Topology.IsUpperSet.isOpen_iff_isUpperSet.mp h.isOpen_right
  let L : Edge X → G := fun ⟨(a, b), hab⟩ ↦
    if e : a ∈ A then l ⟨(⟨a, e⟩, ⟨b, u hab.le e⟩), hab⟩
    else
      let k := h.mem_right_of_notMem_left e
      r ⟨(⟨a, k⟩, ⟨b, v hab.le k⟩), hab⟩
  have left : pullLabel (OrderEmbedding.subtype (· ∈ A)) L = l := by
    funext ⟨⟨a, b⟩, hab⟩
    exact dite_eq_left a.property
  have right : pullLabel (OrderEmbedding.subtype (· ∈ B)) L = r := by
    funext ⟨⟨a, b⟩, hab⟩
    have hn : a.val ∉ A := fun ha ↦ hab.ne (Subtype.ext
      ((h.eq_of_mem_of_mem ha a.property).trans
        (h.eq_of_mem_of_mem (u (show a.val ≤ b.val from hab.le) ha) b.property).symm))
    exact dite_eq_right hn
  refine ⟨L, ?_, left, right⟩
  intro a b c hab hbc
  by_cases e : a ∈ A
  · rw [← left] at hl
    exact hl ⟨a, e⟩ ⟨b, u hab.le e⟩ ⟨c, u (hab.trans hbc).le e⟩ hab hbc
  · rw [← right] at hr
    have k := h.mem_right_of_notMem_left e
    exact hr ⟨a, k⟩ ⟨b, v hab.le k⟩ ⟨c, v (hab.trans hbc).le k⟩ hab hbc

private theorem restrictHolonomy {G H : Type} [Group G] [Group H]
    {L : Edge X → G} (hL : IsCocycle L) {l : Edge A → H} (hl : IsCocycle l)
    (f : H →* G) (a : A)
    (he : pullLabel (OrderEmbedding.subtype (· ∈ A)) L = mapLabel f l) :
    (loopHom (holonomy hL) a.val).comp (FundamentalGroup.map (incl A) a) =
      f.comp (loopHom (holonomy hl) a) := by
  refine (loopHom_holonomy_pullLabel (OrderEmbedding.subtype (· ∈ A)) hL a).symm.trans ?_
  refine Eq.trans ?_ (loopHom_holonomy_mapLabel f hl a)
  exact congrArg (fun k ↦ loopHom k a) (by
    exact (show ∀ {u v : Edge A → G}, u = v → ∀ (hu : IsCocycle u) (hv : IsCocycle v),
      holonomy hu = holonomy hv from by rintro _ _ rfl _ _; rfl) he _ _)

/-- The two open subspaces, indexed for the amalgamated product. -/
def sides (A B : Set X) : Bool → Set X := fun i ↦ bif i then B else A

omit [PartialOrder X] [Topology.IsUpperSet X] in
theorem mem_sides (h : IsOpenWedge A B p) : ∀ i, p ∈ sides A B i
  | false => h.mem_left
  | true => h.mem_right

/-- The pair of groups with trivial amalgamating subgroup. -/
noncomputable def trivialBase (h : IsOpenWedge A B p) (i : Bool) :
    Unit →* FundamentalGroup (sides A B i) ⟨p, h.mem_sides i⟩ := 1

variable [PathConnectedSpace A] [PathConnectedSpace B]

/-- The fundamental group of an open wedge is the free product of its two groups. -/
theorem wedgeGroup (h : IsOpenWedge A B p) :
    Nonempty (FundamentalGroup X p ≃* PushoutI h.trivialBase) := by
  obtain ⟨l, hl, bl⟩ := labels (⟨p, h.mem_left⟩ : A)
  obtain ⟨r, hr, br⟩ := labels (⟨p, h.mem_right⟩ : B)
  let f := PushoutI.of (φ := h.trivialBase) false
  let g := PushoutI.of (φ := h.trivialBase) true
  obtain ⟨L, hL, e, d⟩ := patch h (isCocycle_mapLabel f hl) (isCocycle_mapLabel g hr)
  constructor
  refine pushoutMulEquiv (sides A B) (fun i ↦ ?_) h.union_eq h.mem_sides ?_
    (loopHom (holonomy hL) p)
    (fun i ↦ Bool.rec (motive := fun j ↦ FundamentalGroup (sides A B j)
      ⟨p, h.mem_sides j⟩ ≃* FundamentalGroup (sides A B j) ⟨p, h.mem_sides j⟩)
      (MulEquiv.ofBijective _ bl) (MulEquiv.ofBijective _ br) i) ?_ ?_
  · cases i
    · exact h.isOpen_left
    · exact h.isOpen_right
  · intro x
    obtain ⟨γ, a, b⟩ := h.route x
    exact ⟨γ, fun i ↦ by cases i <;> assumption⟩
  · rintro (_ | _)
    · exact restrictHolonomy hL hl f ⟨p, h.mem_left⟩ e
    · exact restrictHolonomy hL hr g ⟨p, h.mem_right⟩ d
  · exact MonoidHom.ext fun x ↦ by rw [Subsingleton.elim x 1, map_one, map_one]

assert_standard_axioms wedgeGroup

open CWComplexes GroupTheory.PushoutI

private theorem noTorsion {Y : Type} [TopologicalSpace Y]
    (hy : TorsionFreeFundamentalGroupSpace Y) (x : Y) :
    IsMulTorsionFree (FundamentalGroup Y x) := by
  rw [isMulTorsionFree_iff_not_isOfFinOrder]
  intro g hne hfin
  obtain ⟨n, hn, hp⟩ := isOfFinOrder_iff_pow_eq_one.mp hfin
  exact hne (hy.out x g n hn.ne' hp)

theorem torsionFree_iff [PathConnectedSpace X] (h : IsOpenWedge A B p) :
    TorsionFreeFundamentalGroupSpace X ↔
      TorsionFreeFundamentalGroupSpace A ∧ TorsionFreeFundamentalGroupSpace B := by
  refine ⟨fun hx ↦ ⟨h.torsionFree_left hx, h.symm.torsionFree_left hx⟩, ?_⟩
  rintro ⟨ha, hb⟩
  have : ∀ i, IsMulTorsionFree (FundamentalGroup (sides A B i) ⟨p, h.mem_sides i⟩) := by
    rintro (_ | _)
    · exact noTorsion ha _
    · exact noTorsion hb _
  have : IsMulTorsionFree (PushoutI h.trivialBase) :=
    GroupTheory.PushoutI.isMulTorsionFree (fun _ ↦ injective_of_subsingleton _)
  obtain ⟨e⟩ := h.wedgeGroup
  constructor
  intro x g n hn hg
  let f := (FundamentalGroup.fundamentalGroupMulEquivOfPathConnected x p).trans e
  apply f.injective
  rw [map_one]
  exact (pow_eq_one_iff_left hn).mp (by rw [← map_pow, hg, map_one])

private theorem movingLoop {Y : Type} [TopologicalSpace Y] [PathConnectedSpace Y]
    (hy : ¬ AbelianFundamentalGroupSpace Y) (x : Y) : ∃ g : FundamentalGroup Y x, g ≠ 1 := by
  by_contra! h
  apply hy
  constructor
  intro y a b
  let e := FundamentalGroup.fundamentalGroupMulEquivOfPathConnected y x
  exact e.injective ((h _).trans (h _).symm)

theorem not_finite_of_nonabelian (h : IsOpenWedge A B p)
    (ha : ¬ AbelianFundamentalGroupSpace A) (hb : ¬ AbelianFundamentalGroupSpace B) :
    ¬ FiniteFundamentalGroupSpace X := by
  intro hf
  obtain ⟨e⟩ := h.wedgeGroup
  have := hf.out p
  have : Finite (PushoutI h.trivialBase) := Finite.of_surjective e e.surjective
  obtain ⟨a, ha'⟩ := movingLoop ha ⟨p, h.mem_left⟩
  obtain ⟨b, hb'⟩ := movingLoop hb ⟨p, h.mem_right⟩
  have red : IsReducedList h.trivialBase [⟨false, a⟩, ⟨true, b⟩] := by
    constructor
    · intro z hz
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact fun ⟨x, hx⟩ ↦ ha' hx.symm
      · exact fun ⟨x, hx⟩ ↦ hb' hx.symm
    · simp
  exact listProd_pow_ne_one (m := []) (fun _ ↦ injective_of_subsingleton _) red
    Bool.false_ne_true (orderOf_pos _).ne' (pow_orderOf_eq_one _)

assert_standard_axioms torsionFree_iff
assert_standard_axioms not_finite_of_nonabelian

end TopologyByExample.Wedge.IsOpenWedge

end

end _Consolidated_002

end _Consolidated_002

-- Source: TopologyByExample.Slices.FiniteT0.PromotedCorePart05
section _Consolidated_003

/-!
# `TopologyByExample.Slices.FiniteT0.PromotedCorePart05`

Consolidated from 1 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Wip.FiniteT0CompactCommon
section _Consolidated_001

/-!
# Finite space witnesses by composition

The 2260 rows are realised by combining explicit orders with constructions
including disjoint sums, wedges, decorations and products with a circle or sphere.

Generated by `tools/gen_finite_t0_compact.py` from the reduced witnesses.
The generator was written by Codex (OpenAI's AI model) using certificates by
Claude (Anthropic's AI model) and Codex, working under the direction of
David R. MacIver, who reviews this work and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.ReducedCircleComponents

open MapSearch Pi1Cert.Examples HomologyCert.Examples

/-- The nine homotopy coordinates of the four-point circle. -/
def circleData : ComponentHomotopyData circle4Code :=
  .ofCert ⟨false, true, false, true⟩ true circle4_pi1Values
    (iff_of_true (asphericalSpace_of_heightAtMostOne
      (show HeightAtMostOne circle4Code.Space by decide +kernel)) rfl)
    circle_sound (by decide +kernel)

end TopologyByExample.FinitePoset.ReducedCircleComponents
namespace TopologyByExample.FinitePoset.MapSearch

/-- Whether each accepted map squares to the identity. -/
def Problem.acceptedInvolutions (P : Problem) : Bool :=
  P.accepted.all fun g ↦ natAll (fun i ↦ Nat.beq (getL g (getL g i)) i) P.n

namespace Code

open Problem

theorem orderAutomorphismsCommute_of_involutions {c : Code} {P : Problem}
    (hm : P.Matches c = true) {tokens : List ℕ} (h : P.run P.degreeState tokens = true)
    (hs : P.strict = true) (hi : P.acceptedInvolutions = true) :
    OrderAutomorphismsCommute c.Space := by
  have square (σ : Equiv.Perm c.Space) (hσ : PreservesOrder σ) (a : c.Space) : σ (σ a) = a := by
    obtain ⟨g, hg, he⟩ := exists_accepted_of_run h (isModel_of_matches hm) hs rfl hσ
    have := natAll_sound (List.all_eq_true.mp hi g hg) (codeEquiv hm a) (codeEquiv hm a).isLt
    rw [Nat.beq_eq, ← he, ← he, Fin.val_inj, Equiv.apply_eq_iff_eq] at this
    exact this
  intro σ τ hσ hτ a
  have hστ : PreservesOrder (τ.trans σ) := fun x y ↦ (hσ _ _).trans (hτ x y)
  have hprod : σ (τ (σ (τ (τ a)))) = τ a := square _ hστ (τ a)
  rw [square τ hτ] at hprod
  exact σ.injective (by rw [square σ hσ, hprod])

end Code

end TopologyByExample.FinitePoset.MapSearch
namespace TopologyByExample.FinitePoset.HomologyCert

open Code

set_option linter.longDeclaration false

namespace FinitePi0

end FinitePi0

namespace FinitePi1

end FinitePi1

namespace FinitePi2

end FinitePi2

namespace FinitePi3

end FinitePi3

namespace FinitePi4

end FinitePi4

namespace FinitePi5

end FinitePi5

namespace FinitePi6

end FinitePi6

namespace FinitePi7

end FinitePi7

namespace FinitePi8

end FinitePi8

namespace FinitePi9

end FinitePi9

namespace FinitePi10

end FinitePi10

namespace FinitePi11

end FinitePi11

namespace FinitePi12

end FinitePi12

namespace FinitePi13

end FinitePi13

namespace FinitePi14

end FinitePi14

namespace FinitePi15

end FinitePi15

namespace FinitePi16

end FinitePi16

namespace FinitePi17

end FinitePi17

namespace FinitePi18

end FinitePi18

namespace FinitePi19

end FinitePi19

namespace FinitePi20

end FinitePi20

namespace FinitePi21

end FinitePi21

namespace FinitePi22

end FinitePi22

namespace FinitePi23

end FinitePi23

namespace FinitePi24

end FinitePi24

namespace FinitePi25

end FinitePi25

namespace FinitePi26

end FinitePi26

namespace FinitePi27

end FinitePi27

namespace FinitePi28

end FinitePi28

namespace FinitePi29

end FinitePi29

end TopologyByExample.FinitePoset.HomologyCert

namespace TopologyByExample.FinitePoset.Pi1Cert.Examples

open TopologyByExample.GroupCert TopologyByExample.GroupCert.Examples

theorem aspherical_iff_false_of_finite_pi_nonacyclic {X : Type} [TopologicalSpace X] [Finite X]
    [T0Space X]
    (hc : PathConnectedSpace X) (hf : FiniteFundamentalGroupSpace X)
    (hn : AcyclicSpace X ↔ false = true) : AsphericalSpace X ↔ false = true := by
  refine iff_of_false (fun ha ↦ ?_) Bool.false_ne_true
  have := simplyConnectedSpace_of_aspherical_of_finiteFundamentalGroup (X := X)
  exact Bool.false_ne_true (hn.mp (TopologyByExample.acyclic_of_simplyConnected_aspherical ha))

end TopologyByExample.FinitePoset.Pi1Cert.Examples
namespace TopologyByExample.FinitePoset.MapSearch

namespace Problem

/-- Possible images after propagating the degree constraints. -/
def narrowed (P : Problem) : ℕ := P.propagate (fun _ ↦ false) P.fuel P.degreeState

end Problem

namespace Code

open Problem

end Code

end TopologyByExample.FinitePoset.MapSearch

end

end _Consolidated_001

end _Consolidated_003

-- Source: TopologyByExample.Slices.FiniteT0.UpperBoundFinal
section _Consolidated_004

/-!
# Exactly 230 projected finite T₀ rows

The witnesses attain the upper bound given by the exclusion clauses.

Generated by `tools/gen_finite_t0_upper_bound.py`.
The generator was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.UpperBound

/-- **Exactly 230 projected rows are realised by finite T₀ spaces.** -/
theorem ncard_realisedProjections : realisedProjections.ncard = 230 :=
  le_antisymm ncard_realisedProjections_le Witnesses.le_ncard_realisedProjections

end TopologyByExample.FinitePoset.UpperBound

end

end _Consolidated_004
