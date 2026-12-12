/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.KanHomotopyVanish
public import Mathlib.AlgebraicTopology.SimplicialSet.Homology.Basic
public import Mathlib.Algebra.Homology.ShortComplex.ModuleCat

/-!
# Vanishing of a homotopy group from the vanishing of homology

Let `X` be a Kan complex with a vertex `x`, such that every vertex is joined to `x` by an edge
and every pointed `k`-simplex is null for `1 ≤ k < n + 2`. If the simplicial homology of `X`
with integer coefficients vanishes in degree `n + 2`, then every pointed `(n + 2)`-simplex is
null (`TopologyByExample.KanHomotopy.mk_eq_one_of_isZero_homology`).

The proof follows the classical proof of the Hurewicz theorem for Kan complexes: deform the
`(n + 2)`-skeleton into the Eilenberg subcomplex; the class of the end of the homotopy of an
`(n + 2)`-simplex defines, by the homotopy addition theorem, a homomorphism from the
`(n + 2)`-chains to the homotopy group which vanishes on boundaries; a pointed simplex minus the
degenerate simplex is a cycle, hence a boundary, so its class vanishes.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

universe u

open CategoryTheory Limits Simplicial SSet

namespace TopologyByExample.KanHomotopy

variable {X : SSet.{u}} [KanComplex X] {x : X _⦋0⦌} {n : ℕ}

/-- The integers, as a module in the universe `u`. -/
abbrev intModule : ModuleCat.{u} ℤ := ModuleCat.of ℤ (ULift.{u} ℤ)

/-- The homotopy group, as an integer module. -/
noncomputable abbrev piModule (n : ℕ) (X : SSet.{u}) [KanComplex X] (x : X _⦋0⦌) :
    ModuleCat.{u} ℤ :=
  ModuleCat.of ℤ (Additive (π (n + 2) X x))

/-- The morphism from the integers sending `1` to an element. -/
noncomputable def summand (g : Additive (π (n + 2) X x)) : intModule.{u} ⟶ piModule n X x :=
  ModuleCat.ofHom ((LinearMap.toSpanSingleton ℤ _ g).comp ULift.moduleEquiv.toLinearMap)

lemma summand_apply (g : Additive (π (n + 2) X x)) (a : ULift.{u} ℤ) :
    summand g a = a.down • g := rfl

/-- `summand` as an additive map. -/
noncomputable def summandHom :
    Additive (π (n + 2) X x) →+ (intModule.{u} ⟶ piModule n X x) where
  toFun := summand
  map_zero' := by
    ext a
    rw [summand_apply, smul_zero, ModuleCat.hom_zero, LinearMap.zero_apply]
  map_add' g h := by
    ext a
    rw [summand_apply, smul_add, ModuleCat.hom_add, LinearMap.add_apply, summand_apply,
      summand_apply]

omit [KanComplex X] in
lemma endPt_pt {m : ℕ} {H : (l : ℕ) → X _⦋l⦌ → ℕ → X _⦋l + 1⦌} (hH : IsDeformation x (m + 1) H) :
    endPt hH (pt x (m + 1)) = .const := by
  ext : 1
  rw [endPt_map, hH.const, fc_pt, yonedaEquiv_symm_pt]
  rfl

variable {H : (l : ℕ) → X _⦋l⦌ → ℕ → X _⦋l + 1⦌} (hH : IsDeformation x (n + 2) H)

/-- The morphism from the `(n + 2)`-chains to the homotopy group sending a simplex to the class
of the end of its homotopy. -/
noncomputable def endMap : (X.chainComplex intModule.{u}).X (n + 2) ⟶ piModule n X x :=
  Cofan.IsColimit.desc (X.isColimitChainComplexXCofan intModule (n + 2))
    (fun τ ↦ summand (Additive.ofMul (π.mk (endPt hH τ))))

@[reassoc (attr := simp)]
lemma ι_endMap (τ : X _⦋n + 2⦌) :
    X.ιChainComplex τ ≫ endMap hH = summand (Additive.ofMul (π.mk (endPt hH τ))) :=
  Cofan.IsColimit.fac _ _ _

lemma d_endMap : (X.chainComplex intModule.{u}).d (n + 3) (n + 2) ≫ endMap hH = 0 := by
  refine chainComplex_hom_ext (fun y ↦ ?_)
  rw [comp_zero]
  have := X.ιChainComplex_d_assoc (R := intModule.{u}) (n := n + 2) y (endMap hH)
  rw [this]
  simp only [Preadditive.sum_comp, Preadditive.zsmul_comp, ι_endMap]
  have key : ∑ i : Fin (n + 4),
      ((-1 : ℤ) ^ (i : ℕ)) • Additive.ofMul (π.mk (endPt hH (X.δ i y))) = 0 := by
    simp only [← fc_eq, ← ofMul_zpow, ← ofMul_prod]
    rw [Fin.prod_univ_eq_prod_range
      (fun i ↦ (π.mk (endPt hH (fc i y))) ^ ((-1 : ℤ) ^ i)), altProd_endPt hH y, ofMul_one]
  have e (g : Additive (π (n + 2) X x)) : summand g = summandHom g := rfl
  simp only [e, ← map_zsmul, ← map_sum]
  rw [key, map_zero]

variable (x) in
/-- **Vanishing of a homotopy group from the vanishing of homology.** In a Kan complex in which
every vertex is joined to `x` by an edge and every pointed `k`-simplex is null for
`1 ≤ k < n + 2`, if the integral homology vanishes in degree `n + 2` then every pointed
`(n + 2)`-simplex is null. -/
theorem mk_eq_one_of_isZero_homology
    (hconn : ∀ v : X _⦋0⦌, ∃ e : X _⦋0 + 1⦌, fc 0 e = v ∧ fc 1 e = pt x 0)
    (hnull : ∀ k, k + 1 < n + 2 → ∀ e : X.PtSimplex (k + 1) x, Nonempty (e.RelStruct₀ .const))
    (h₀ : IsZero (X.homology intModule.{u} (n + 2))) (σ : X.PtSimplex (n + 2) x) :
    π.mk σ = 1 := by
  obtain ⟨H, hH⟩ := exists_isDeformation x (n + 2) hconn hnull
  have hex : (X.chainComplex intModule.{u}).ExactAt (n + 2) :=
    (HomologicalComplex.exactAt_iff_isZero_homology _ _).2 h₀
  rw [HomologicalComplex.exactAt_iff' _ (n + 3) (n + 2) (n + 1) (by simp) (by simp),
    ShortComplex.moduleCat_exact_iff] at hex
  let s : X _⦋n + 2⦌ := yonedaEquiv σ.map
  let c : (X.chainComplex intModule.{u}).X (n + 2) :=
    X.ιChainComplex (R := intModule.{u}) s (ULift.up 1) -
      X.ιChainComplex (R := intModule.{u}) (pt x (n + 2)) (ULift.up 1)
  have hd : X.ιChainComplex (R := intModule.{u}) s ≫ (X.chainComplex _).d (n + 2) (n + 1) =
      X.ιChainComplex (pt x (n + 2)) ≫ (X.chainComplex _).d (n + 2) (n + 1) := by
    rw [ιChainComplex_d (n := n + 1), ιChainComplex_d (n := n + 1)]
    refine Finset.sum_congr rfl (fun i _ ↦ ?_)
    rw [← fc_eq, ← fc_eq, fc_pt, fc_yonedaEquiv_ptSimplex σ i (by omega)]
  have hc : (X.chainComplex intModule.{u}).d (n + 2) (n + 1) c = 0 := by
    simp only [c, map_sub, ← CategoryTheory.comp_apply, hd, sub_self]
  obtain ⟨b, hb⟩ := hex c hc
  have h₁ := congrArg (endMap hH) hb
  change ((X.chainComplex _).d (n + 3) (n + 2) ≫ endMap hH) b = _ at h₁
  rw [d_endMap] at h₁
  simp only [c, map_sub, ← CategoryTheory.comp_apply, ι_endMap, endPt_pt] at h₁
  change (0 : Additive (π (n + 2) X x)) = (1 : ℤ) • Additive.ofMul (π.mk (endPt hH s)) -
    (1 : ℤ) • Additive.ofMul (π.mk .const) at h₁
  rw [← π.one_eq, ofMul_one, smul_zero, sub_zero, one_smul, eq_comm, ← ofMul_one,
    Additive.ofMul.apply_eq_iff_eq] at h₁
  rw [mk_eq_mk_endPt hH σ]
  exact h₁

end TopologyByExample.KanHomotopy
