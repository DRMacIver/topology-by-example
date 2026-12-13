/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastSphereProduct
public import TopologyByExample.Wip.FiniteT0FullCode
public import TopologyByExample.Slices.FiniteT0.Euler
import TopologyByExample.Crosswalk.AssertDecl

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
