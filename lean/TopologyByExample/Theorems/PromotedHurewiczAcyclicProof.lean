/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.KanHomotopy
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart03
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Theorems.PromotedHurewiczAcyclicProof`

Sparse DAG bundle of 6 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Wip.KanHomotopyHomology
section _Consolidated_001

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

end
end _Consolidated_001

-- Source: TopologyByExample.Wip.HurewiczSingKan
section _Consolidated_002

/-!
# The singular simplicial set is a Kan complex

Let `X` be a topological space. A compatible family of singular `n`-simplices indexed by the
faces of the standard `(n + 1)`-simplex other than the `i`-th one glues to a continuous map on
the union of those faces, the horn. The horn is a retract of the simplex: subtract the least
coordinate `m` away from `i` from every coordinate away from `i`, and add `(n + 1) • m` to the
`i`-th one. Composing the glued map with this retraction fills the horn. Hence the singular
simplicial set of `X` is a Kan complex.

This is the first step of a proof of the Hurewicz theorem through Kan complexes.

## Main results

* `TopologyByExample.SingKan.exists_extension`: compatible continuous maps on the faces of a
  horn extend to the whole simplex.
* `TopologyByExample.SingKan.kanComplex_toSSet`: the singular simplicial set of a topological
  space is a Kan complex.

## References

* J. P. May, *Simplicial Objects in Algebraic Topology*, Chapter I (not checked against the
  source).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open CategoryTheory Convexity Simplicial Opposite

universe u

namespace TopologyByExample.SingKan

section Points

variable {m : ℕ}

/-- The point of the standard simplex with the given coordinates. -/
noncomputable def mkPoint (v : Fin m → ℝ) (h0 : ∀ i, 0 ≤ v i) (h1 : ∑ i, v i = 1) :
    StdSimplex ℝ (Fin m) where
  weights := Finsupp.equivFunOnFinite.symm v
  nonneg := fun i ↦ by simpa only [Finsupp.coe_zero, Pi.zero_apply,
      Finsupp.equivFunOnFinite_symm_apply_apply] using h0 i
  total := by
    rw [Finsupp.sum_fintype _ _ (fun _ ↦ rfl)]
    simpa only [Finsupp.equivFunOnFinite_symm_apply_apply] using h1

@[simp]
theorem mkPoint_weights (v : Fin m → ℝ) (h0 : ∀ i, 0 ≤ v i) (h1 : ∑ i, v i = 1) (i : Fin m) :
    (mkPoint v h0 h1).weights i = v i := by
  simp only [mkPoint, Finsupp.equivFunOnFinite_symm_apply_apply]

theorem ext_weights {x y : StdSimplex ℝ (Fin m)} (h : ∀ i, x.weights i = y.weights i) :
    x = y :=
  StdSimplex.weights_inj.mp (Finsupp.ext h)

theorem sum_weights (x : StdSimplex ℝ (Fin m)) : ∑ i, x.weights i = 1 := by
  have := x.total
  rwa [Finsupp.sum_fintype _ _ (fun _ ↦ rfl)] at this

/-- A map into a finite standard simplex is continuous when its coordinates are. -/
theorem continuous_of_weights {T : Type*} [TopologicalSpace T] {f : T → StdSimplex ℝ (Fin m)}
    (hf : ∀ i, Continuous fun t ↦ (f t).weights i) : Continuous f := by
  rw [(StdSimplex.isEmbedding_toFun_comp_weights (R := ℝ) (Fin m)).continuous_iff]
  exact continuous_pi hf

end Points

section Faces

variable {n : ℕ}

/-- The `j`-th face map of the topological standard simplex. -/
noncomputable abbrev face (j : Fin (n + 2)) :
    StdSimplex ℝ (Fin (n + 1)) → StdSimplex ℝ (Fin (n + 2)) :=
  StdSimplex.map j.succAbove

theorem face_weights_succAbove (j : Fin (n + 2)) (x : StdSimplex ℝ (Fin (n + 1)))
    (k : Fin (n + 1)) : (face j x).weights (j.succAbove k) = x.weights k := by
  simp only [face, StdSimplex.weights_map,
      Finsupp.mapDomain_apply_of_injective Fin.succAbove_right_injective]

theorem face_weights_self (j : Fin (n + 2)) (x : StdSimplex ℝ (Fin (n + 1))) :
    (face j x).weights j = 0 := by
  simp only [face, StdSimplex.weights_map]
  exact Finsupp.mapDomain_of_notMem_range _ _ (by simp)

theorem face_injective (j : Fin (n + 2)) : Function.Injective (face (n := n) j) := by
  intro x y h
  refine ext_weights fun k ↦ ?_
  rw [← face_weights_succAbove j x k, ← face_weights_succAbove j y k, h]

/-- The projection onto the `j`-th face: the coordinates away from `j`, with the `j`-th one
shared out equally. It is a left inverse of the face map. -/
noncomputable def proj (j : Fin (n + 2)) (y : StdSimplex ℝ (Fin (n + 2))) :
    StdSimplex ℝ (Fin (n + 1)) :=
  mkPoint (fun k ↦ y.weights (j.succAbove k) + y.weights j / (n + 1))
    (fun k ↦ add_nonneg (y.nonneg _) (div_nonneg (y.nonneg _) (by positivity))) (by
      have h := sum_weights y
      rw [Fin.sum_univ_succAbove _ j] at h
      rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
        nsmul_eq_mul]
      push_cast
      field_simp
      linarith)

theorem proj_weights (j : Fin (n + 2)) (y : StdSimplex ℝ (Fin (n + 2))) (k : Fin (n + 1)) :
    (proj j y).weights k = y.weights (j.succAbove k) + y.weights j / (n + 1) :=
  mkPoint_weights _ _ _ k

theorem continuous_proj (j : Fin (n + 2)) : Continuous (proj (n := n) j) :=
  continuous_of_weights fun k ↦ by
    simp only [proj_weights]
    fun_prop

theorem proj_face (j : Fin (n + 2)) (x : StdSimplex ℝ (Fin (n + 1))) : proj j (face j x) = x :=
  ext_weights fun k ↦ by
    rw [proj_weights, face_weights_succAbove, face_weights_self, zero_div, add_zero]

theorem face_proj (j : Fin (n + 2)) {y : StdSimplex ℝ (Fin (n + 2))} (hy : y.weights j = 0) :
    face j (proj j y) = y := by
  refine ext_weights fun l ↦ ?_
  by_cases hl : l = j
  · subst hl
    rw [face_weights_self, hy]
  · obtain ⟨k, rfl⟩ := Fin.exists_succAbove_eq hl
    rw [face_weights_succAbove, proj_weights, hy, zero_div, add_zero]

/-- The simplicial identity for face maps. -/
theorem succAbove_comp_succAbove {j k : Fin (n + 3)} (hjk : j < k) :
    k.succAbove ∘ (j.castPred (Fin.ne_last_of_lt hjk)).succAbove =
      j.succAbove ∘ (k.pred (Fin.ne_zero_of_lt hjk)).succAbove := by
  funext x
  simp only [Function.comp_apply, Fin.ext_iff, Fin.succAbove, Fin.lt_def, Fin.val_castSucc,
    Fin.coe_castPred, Fin.val_pred]
  rw [Fin.lt_def] at hjk
  split_ifs <;> simp_all <;> omega

theorem face_face {j k : Fin (n + 3)} (hjk : j < k) (w : StdSimplex ℝ (Fin (n + 1))) :
    face k (face (j.castPred (Fin.ne_last_of_lt hjk)) w) =
      face j (face (k.pred (Fin.ne_zero_of_lt hjk)) w) := by
  rw [face, face, face, face, StdSimplex.map_map, StdSimplex.map_map]
  exact congrArg (StdSimplex.map · w) (succAbove_comp_succAbove hjk)

end Faces

section Retraction

variable {n : ℕ}

/-- The least coordinate away from `i`. -/
noncomputable def minAway (i : Fin (n + 2)) (x : StdSimplex ℝ (Fin (n + 2))) : ℝ :=
  Finset.univ.inf' Finset.univ_nonempty fun k ↦ x.weights (i.succAbove k)

theorem minAway_le (i : Fin (n + 2)) (x : StdSimplex ℝ (Fin (n + 2))) (k : Fin (n + 1)) :
    minAway i x ≤ x.weights (i.succAbove k) :=
  Finset.inf'_le _ (Finset.mem_univ k)

theorem minAway_nonneg (i : Fin (n + 2)) (x : StdSimplex ℝ (Fin (n + 2))) : 0 ≤ minAway i x :=
  Finset.le_inf' _ _ fun _ _ ↦ x.nonneg _

theorem continuous_minAway (i : Fin (n + 2)) : Continuous (minAway (n := n) i) :=
  Continuous.finset_inf'_apply _ fun _ _ ↦ StdSimplex.continuous_weights_apply ℝ _

/-- The retraction of the simplex onto the horn: subtract the least coordinate away from `i`
from every coordinate away from `i`. -/
noncomputable def retraction (i : Fin (n + 2)) (x : StdSimplex ℝ (Fin (n + 2))) :
    StdSimplex ℝ (Fin (n + 2)) :=
  mkPoint (fun l ↦ if l = i then x.weights i + (n + 1) * minAway i x
      else x.weights l - minAway i x)
    (fun l ↦ by
      split_ifs with hl
      · exact add_nonneg (x.nonneg _) (mul_nonneg (by positivity) (minAway_nonneg i x))
      · obtain ⟨k, rfl⟩ := Fin.exists_succAbove_eq hl
        exact sub_nonneg.mpr (minAway_le i x k))
    (by
      have h := sum_weights x
      rw [Fin.sum_univ_succAbove _ i] at h
      rw [Fin.sum_univ_succAbove _ i]
      simp only [Fin.succAbove_ne, ↓reduceIte, Finset.sum_sub_distrib, Finset.sum_const,
        Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
      push_cast
      linarith)

theorem retraction_weights (i : Fin (n + 2)) (x : StdSimplex ℝ (Fin (n + 2))) (l : Fin (n + 2)) :
    (retraction i x).weights l = if l = i then x.weights i + (n + 1) * minAway i x
      else x.weights l - minAway i x :=
  mkPoint_weights _ _ _ l

theorem continuous_retraction (i : Fin (n + 2)) : Continuous (retraction (n := n) i) := by
  have hm := continuous_minAway (n := n) i
  refine continuous_of_weights fun l ↦ ?_
  simp only [retraction_weights]
  split_ifs
  · exact (StdSimplex.continuous_weights_apply ℝ _).add (continuous_const.mul hm)
  · exact (StdSimplex.continuous_weights_apply ℝ _).sub hm

/-- The retraction lands in the horn. -/
theorem exists_retraction_weights_eq_zero (i : Fin (n + 2)) (x : StdSimplex ℝ (Fin (n + 2))) :
    ∃ j, j ≠ i ∧ (retraction i x).weights j = 0 := by
  obtain ⟨k, -, hk⟩ := Finset.exists_mem_eq_inf' (s := Finset.univ) Finset.univ_nonempty
    fun k ↦ x.weights (i.succAbove k)
  refine ⟨i.succAbove k, Fin.succAbove_ne _ _, ?_⟩
  simp only [retraction_weights, Fin.succAbove_ne, ↓reduceIte]
  rw [minAway, hk, sub_self]

/-- The retraction fixes the horn. -/
theorem retraction_eq_self (i : Fin (n + 2)) {x : StdSimplex ℝ (Fin (n + 2))} {j : Fin (n + 2)}
    (hj : j ≠ i) (hx : x.weights j = 0) : retraction i x = x := by
  obtain ⟨k, rfl⟩ := Fin.exists_succAbove_eq hj
  have hm : minAway i x = 0 :=
    le_antisymm (hx ▸ minAway_le i x k) (minAway_nonneg i x)
  refine ext_weights fun l ↦ ?_
  rw [retraction_weights, hm]
  split_ifs with hl
  · subst hl
    ring
  · ring

end Retraction

section Extension

variable {n : ℕ} {X : Type*} [TopologicalSpace X] {i : Fin (n + 2)}
  (g : ∀ j : Fin (n + 2), j ≠ i → C(StdSimplex ℝ (Fin (n + 1)), X))

/-- Compatibility of maps on the faces of a horn: two of them agree on the intersection of their
faces. -/
def Compatible : Prop :=
  ∀ (j k : Fin (n + 2)) (hj : j ≠ i) (hk : k ≠ i) (y : StdSimplex ℝ (Fin (n + 2))),
    y.weights j = 0 → y.weights k = 0 → g j hj (proj j y) = g k hk (proj k y)

/-- The face of the horn on which the retraction of a point lies. -/
noncomputable def hornFace (i : Fin (n + 2)) (x : StdSimplex ℝ (Fin (n + 2))) :
    {j : Fin (n + 2) // j ≠ i} :=
  ⟨(exists_retraction_weights_eq_zero i x).choose,
    (exists_retraction_weights_eq_zero i x).choose_spec.left⟩

theorem retraction_weights_hornFace (x : StdSimplex ℝ (Fin (n + 2))) :
    (retraction i x).weights (hornFace i x).val = 0 :=
  (exists_retraction_weights_eq_zero i x).choose_spec.right

/-- The filler: the glued map composed with the retraction onto the horn. -/
noncomputable def filler (x : StdSimplex ℝ (Fin (n + 2))) : X :=
  g (hornFace i x).val (hornFace i x).property (proj (hornFace i x).val (retraction i x))

variable {g}

theorem filler_eq (hg : Compatible g) {x : StdSimplex ℝ (Fin (n + 2))} {j : Fin (n + 2)}
    (hj : j ≠ i) (hx : (retraction i x).weights j = 0) :
    filler g x = g j hj (proj j (retraction i x)) :=
  hg _ _ _ _ _ (retraction_weights_hornFace x) hx

theorem continuous_filler (hg : Compatible g) : Continuous (filler g) := by
  let S : {j : Fin (n + 2) // j ≠ i} → Set (StdSimplex ℝ (Fin (n + 2))) :=
    fun j ↦ {x | (retraction i x).weights j.val = 0}
  refine LocallyFinite.continuous (f := S) (locallyFinite_of_finite S) ?_ (fun j ↦ ?_)
    (fun j ↦ ?_)
  · refine Set.eq_univ_of_forall fun x ↦ Set.mem_iUnion.mpr ?_
    exact ⟨hornFace i x, retraction_weights_hornFace x⟩
  · exact isClosed_eq ((StdSimplex.continuous_weights_apply ℝ _).comp (continuous_retraction i))
      continuous_const
  · exact ((g j.val j.property).continuous.comp ((continuous_proj _).comp
      (continuous_retraction i))).continuousOn.congr fun x hx ↦ filler_eq hg j.property hx

theorem filler_face (hg : Compatible g) {j : Fin (n + 2)} (hj : j ≠ i)
    (z : StdSimplex ℝ (Fin (n + 1))) : filler g (face j z) = g j hj z := by
  have hz : (face j z).weights j = 0 := face_weights_self j z
  have hr : retraction i (face j z) = face j z := retraction_eq_self i hj hz
  have hz' : (retraction i (face j z)).weights j = 0 := by rw [hr]; exact hz
  rw [filler_eq hg hj hz', hr, proj_face]

/-- Compatible continuous maps on the faces of a horn extend to the whole simplex. -/
theorem exists_extension (hg : Compatible g) :
    ∃ G : C(StdSimplex ℝ (Fin (n + 2)), X), ∀ (j : Fin (n + 2)) (hj : j ≠ i) z,
      G (face j z) = g j hj z :=
  ⟨⟨filler g, continuous_filler hg⟩, fun _ hj z ↦ filler_face hg hj z⟩

/-- Compatibility in the form of the simplicial identities implies compatibility on
intersections of faces. -/
theorem compatible_of_face_face {n : ℕ} {i : Fin (n + 3)}
    {g : ∀ j : Fin (n + 3), j ≠ i → C(StdSimplex ℝ (Fin (n + 2)), X)}
    (h : ∀ (j k : Fin (n + 3)) (hj : j ≠ i) (hk : k ≠ i) (hjk : j < k) w,
      g j hj (face (k.pred (Fin.ne_zero_of_lt hjk)) w) =
        g k hk (face (j.castPred (Fin.ne_last_of_lt hjk)) w)) :
    Compatible g := by
  have key : ∀ (j k : Fin (n + 3)) (hj : j ≠ i) (hk : k ≠ i) (hjk : j < k)
      (y : StdSimplex ℝ (Fin (n + 3))), y.weights j = 0 → y.weights k = 0 →
      g j hj (proj j y) = g k hk (proj k y) := by
    intro j k hj hk hjk y hyj hyk
    let w := proj (k.pred (Fin.ne_zero_of_lt hjk)) (proj j y)
    have hw : (proj j y).weights (k.pred (Fin.ne_zero_of_lt hjk)) = 0 := by
      rw [proj_weights, Fin.succAbove_pred_of_lt _ _ hjk, hyj, hyk, zero_div, add_zero]
    have h1 : face (k.pred (Fin.ne_zero_of_lt hjk)) w = proj j y := face_proj _ hw
    have h2 : face (j.castPred (Fin.ne_last_of_lt hjk)) w = proj k y := by
      apply face_injective k
      rw [face_face hjk, h1, face_proj _ hyj, face_proj _ hyk]
    rw [← h1, ← h2]
    exact h j k hj hk hjk w
  intro j k hj hk y hyj hyk
  rcases lt_trichotomy j k with hjk | rfl | hjk
  · exact key j k hj hk hjk y hyj hyk
  · rfl
  · exact (key k j hk hj hjk y hyk hyj).symm

/-- On the one-dimensional horn there is a single face, so compatibility is automatic. -/
theorem compatible_zero {i : Fin 2} (g : ∀ j : Fin 2, j ≠ i → C(StdSimplex ℝ (Fin 1), X)) :
    Compatible g := by
  intro j k hj hk y _ _
  obtain rfl : j = k := by omega
  rfl

end Extension

/-- The singular simplicial set of a topological space is a Kan complex. -/
theorem kanComplex_toSSet (X : TopCat.{u}) : SSet.KanComplex (TopCat.toSSet.obj X) := by
  rw [SSet.KanComplex.iff]
  intro n i f hf
  let g : ∀ j : Fin (n + 2), j ≠ i → C(StdSimplex ℝ (Fin (n + 1)), X) :=
    fun j hj ↦ X.toSSetObjEquiv _ (SSet.yonedaEquiv (f j hj))
  have hg : Compatible g := by
    cases n with
    | zero => exact compatible_zero g
    | succ n =>
      refine compatible_of_face_face fun j k hj hk hjk w ↦ ?_
      have := congrArg (fun φ ↦ X.toSSetObjEquiv _ (SSet.yonedaEquiv φ) w)
        ((SSet.horn.isCompatible_iff f).mp hf j k hj hk hjk)
      simpa only [SSet.stdSimplex.yonedaEquiv_δ_comp, TopCat.toSSetObjEquiv_δ_apply] using this
  obtain ⟨G, hG⟩ := exists_extension hg
  refine ⟨SSet.yonedaEquiv.symm ((X.toSSetObjEquiv _).symm G), fun j hj ↦ ?_⟩
  apply SSet.yonedaEquiv.injective
  rw [SSet.stdSimplex.yonedaEquiv_δ_comp, Equiv.apply_symm_apply]
  apply (X.toSSetObjEquiv _).injective
  ext z
  rw [TopCat.toSSetObjEquiv_δ_apply, Equiv.apply_symm_apply]
  exact hG j hj z

instance (X : TopCat.{u}) : SSet.KanComplex (TopCat.toSSet.obj X) := kanComplex_toSSet X

assert_standard_axioms kanComplex_toSSet

end TopologyByExample.SingKan

end
end _Consolidated_002

-- Source: TopologyByExample.Wip.HurewiczCubeSimplex
section _Consolidated_003

/-!
# Cubes, simplices and null homotopies

The map from the cube `Iⁿ⁺¹` to the simplex `Δⁿ⁺¹` with coordinates
`(1 - t₀, t₀ (1 - t₁), t₀ t₁ (1 - t₂), …, t₀ ⋯ tₙ)` is a continuous surjection that sends a
point to the boundary of the simplex exactly when the point lies on the boundary of the cube,
and is injective on the interior of the cube. Hence every map of the cube that is constant on its
boundary factors through a map of the simplex that is constant on its boundary.

If such a map `φ` of the simplex is a face of an `(n + 2)`-simplex `τ` whose other faces, but
one, are constant, then the cube map is null-homotopic relative to the boundary: the homotopy
slides along `τ` from the face `φ` to the adjacent constant face.

## Main results

* `TopologyByExample.CubeSimplex.exists_factor`: a generalized loop factors through a map of the
  simplex that is constant on the boundary.
* `TopologyByExample.CubeSimplex.homotopic_const`: such a loop is null-homotopic when its simplex
  is the face of a simplex whose other faces, but one adjacent face, are constant.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Convexity Topology Topology.Homotopy unitInterval
open TopologyByExample.SingKan

namespace TopologyByExample.CubeSimplex

variable {n : ℕ}

section CubeToSimplex

/-- The cube coordinates, extended by zero. -/
noncomputable def ext0 (t : Fin (n + 1) → I) (l : ℕ) : ℝ :=
  if h : l < n + 1 then (t ⟨l, h⟩ : ℝ) else 0

theorem ext0_nonneg (t : Fin (n + 1) → I) (l : ℕ) : 0 ≤ ext0 t l := by
  unfold ext0
  split_ifs
  exacts [unitInterval.nonneg _, le_rfl]

theorem ext0_le_one (t : Fin (n + 1) → I) (l : ℕ) : ext0 t l ≤ 1 := by
  unfold ext0
  split_ifs
  exacts [unitInterval.le_one _, zero_le_one]

theorem continuous_ext0 (l : ℕ) : Continuous fun t : Fin (n + 1) → I ↦ ext0 t l := by
  unfold ext0
  split_ifs
  · exact continuous_subtypeVal.comp (continuous_apply _)
  · exact continuous_const

/-- The product of the first `k` cube coordinates. -/
noncomputable def prodTo (t : Fin (n + 1) → I) (k : ℕ) : ℝ :=
  ∏ l ∈ Finset.range k, ext0 t l

theorem prodTo_zero (t : Fin (n + 1) → I) : prodTo t 0 = 1 := by simp only [prodTo,
    Finset.range_zero, Finset.prod_empty]

theorem prodTo_succ (t : Fin (n + 1) → I) (k : ℕ) :
    prodTo t (k + 1) = prodTo t k * ext0 t k := Finset.prod_range_succ _ _

theorem prodTo_nonneg (t : Fin (n + 1) → I) (k : ℕ) : 0 ≤ prodTo t k :=
  Finset.prod_nonneg fun l _ ↦ ext0_nonneg t l

theorem prodTo_last (t : Fin (n + 1) → I) : prodTo t (n + 2) = 0 := by
  rw [prodTo_succ]
  simp only [ext0, lt_self_iff_false, ↓reduceDIte, mul_zero]

theorem continuous_prodTo (k : ℕ) : Continuous fun t : Fin (n + 1) → I ↦ prodTo t k :=
  continuous_finsetProd _ fun l _ ↦ continuous_ext0 l

/-- The map from the cube onto the simplex. -/
noncomputable def cubeToSimplex (t : Fin (n + 1) → I) : StdSimplex ℝ (Fin (n + 2)) :=
  mkPoint (fun k ↦ prodTo t k - prodTo t (k + 1))
    (fun k ↦ by
      rw [prodTo_succ, sub_nonneg]
      exact mul_le_of_le_one_right (prodTo_nonneg t k) (ext0_le_one t k))
    (by
      rw [Fin.sum_univ_eq_sum_range (fun k ↦ prodTo t k - prodTo t (k + 1)),
        Finset.sum_range_sub', prodTo_zero, prodTo_last, sub_zero])

theorem cubeToSimplex_weights (t : Fin (n + 1) → I) (k : Fin (n + 2)) :
    (cubeToSimplex t).weights k = prodTo t k - prodTo t (k + 1) :=
  mkPoint_weights _ _ _ k

theorem continuous_cubeToSimplex : Continuous (cubeToSimplex (n := n)) :=
  continuous_of_weights fun k ↦ by
    simp only [cubeToSimplex_weights]
    exact (continuous_prodTo _).sub (continuous_prodTo _)

/-- A boundary point of the cube goes to the boundary of the simplex. -/
theorem exists_weights_eq_zero {t : Fin (n + 1) → I} (ht : t ∈ Cube.boundary (Fin (n + 1))) :
    ∃ k, (cubeToSimplex t).weights k = 0 := by
  obtain ⟨l, hl | hl⟩ := ht
  · refine ⟨l.succ, ?_⟩
    have h0 : ext0 t l = 0 := by simp only [ext0, l.isLt, ↓reduceDIte, Fin.eta, hl,
        Set.Icc.coe_zero]
    rw [cubeToSimplex_weights, Fin.val_succ, prodTo_succ t (l + 1), prodTo_succ t l, h0]
    ring
  · refine ⟨l.castSucc, ?_⟩
    have h1 : ext0 t l = 1 := by simp only [ext0, l.isLt, ↓reduceDIte, Fin.eta, hl, Set.Icc.coe_one]
    rw [cubeToSimplex_weights, Fin.val_castSucc, prodTo_succ, h1]
    ring

/-- Off the boundary of the cube the partial products are positive. -/
theorem prodTo_pos {t : Fin (n + 1) → I} (ht : t ∉ Cube.boundary (Fin (n + 1))) {k : ℕ}
    (hk : k ≤ n + 1) : 0 < prodTo t k := by
  refine Finset.prod_pos fun l hl ↦ ?_
  have hl' : l < n + 1 := by have := Finset.mem_range.mp hl; omega
  have h0 : (t ⟨l, hl'⟩ : ℝ) ≠ 0 := fun h ↦ ht ⟨⟨l, hl'⟩, Or.inl (Subtype.ext h)⟩
  simpa [ext0, hl'] using lt_of_le_of_ne (unitInterval.nonneg (t ⟨l, hl'⟩)) (Ne.symm h0)

theorem prodTo_eq_of_eq {t t' : Fin (n + 1) → I} (h : cubeToSimplex t = cubeToSimplex t')
    {k : ℕ} (hk : k ≤ n + 2) : prodTo t k = prodTo t' k := by
  induction k with
  | zero => rw [prodTo_zero, prodTo_zero]
  | succ k ih =>
    have hw := congrArg (fun w ↦ w.weights ⟨k, by omega⟩) h
    simp only [cubeToSimplex_weights] at hw
    linarith [ih (by omega)]

/-- The map from the cube to the simplex is injective off the boundary of the cube. -/
theorem eq_of_cubeToSimplex_eq {t t' : Fin (n + 1) → I} (h : cubeToSimplex t = cubeToSimplex t')
    (ht : t ∉ Cube.boundary (Fin (n + 1))) : t = t' := by
  funext l
  apply Subtype.ext
  have hp := prodTo_pos ht (k := l) (by omega)
  have q0 := prodTo_eq_of_eq h (k := l) (by omega)
  have q1 := prodTo_eq_of_eq h (k := l + 1) (by omega)
  have e : prodTo t l * ext0 t l = prodTo t l * ext0 t' l := by
    rw [← prodTo_succ, q1, prodTo_succ, ← q0]
  have : ext0 t l = ext0 t' l := mul_left_cancel₀ hp.ne' e
  simpa only [ext0, l.isLt, ↓reduceDIte, Fin.eta] using this

/-- The tail mass `1 - (w₀ + ⋯ + w_{k-1})` of a point of the simplex. -/
noncomputable def tail (w : StdSimplex ℝ (Fin (n + 2))) (k : ℕ) : ℝ :=
  1 - ∑ j ∈ Finset.range k, if h : j < n + 2 then w.weights ⟨j, h⟩ else 0

theorem sum_range_weights (w : StdSimplex ℝ (Fin (n + 2))) :
    ∑ j ∈ Finset.range (n + 2), (if h : j < n + 2 then w.weights ⟨j, h⟩ else 0) = 1 := by
  rw [← sum_weights w, ← Fin.sum_univ_eq_sum_range]
  simp only [Fin.is_lt, ↓reduceDIte, Fin.eta, StdSimplex.total_of_fintype]

theorem tail_succ (w : StdSimplex ℝ (Fin (n + 2))) (k : ℕ) :
    tail w (k + 1) = tail w k - if h : k < n + 2 then w.weights ⟨k, h⟩ else 0 := by
  rw [tail, tail, Finset.sum_range_succ]
  ring

theorem tail_nonneg (w : StdSimplex ℝ (Fin (n + 2))) (k : ℕ) : 0 ≤ tail w k := by
  rw [tail, sub_nonneg]
  have hs := sum_range_weights w
  rcases le_total k (n + 2) with hk | hk
  · calc _ ≤ ∑ j ∈ Finset.range (n + 2), if h : j < n + 2 then w.weights ⟨j, h⟩ else 0 :=
          Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_subset_range.mpr hk)
            fun j _ _ ↦ by split_ifs <;> simp
      _ = 1 := hs
  · refine le_of_eq (Eq.trans ?_ hs)
    refine (Finset.sum_subset (Finset.range_subset_range.mpr hk) fun j _ hj ↦ ?_).symm
    simp only [Finset.mem_range] at hj
    simp only [hj, ↓reduceDIte]

theorem tail_succ_le (w : StdSimplex ℝ (Fin (n + 2))) (k : ℕ) : tail w (k + 1) ≤ tail w k := by
  rw [tail_succ, sub_le_self_iff]
  split_ifs <;> simp

theorem tail_last (w : StdSimplex ℝ (Fin (n + 2))) : tail w (n + 2) = 0 := by
  rw [tail, sub_eq_zero]
  exact (sum_range_weights w).symm

/-- A preimage of a point of the simplex in the cube. -/
noncomputable def simplexToCube (w : StdSimplex ℝ (Fin (n + 2))) : Fin (n + 1) → I :=
  fun l ↦ ⟨tail w (l + 1) / tail w l,
    div_nonneg (tail_nonneg w _) (tail_nonneg w _),
    div_le_one_of_le₀ (tail_succ_le w l) (tail_nonneg w l)⟩

theorem prodTo_simplexToCube (w : StdSimplex ℝ (Fin (n + 2))) {k : ℕ} (hk : k ≤ n + 1) :
    prodTo (simplexToCube w) k = tail w k := by
  induction k with
  | zero => simp only [prodTo_zero, tail, Finset.range_zero, Finset.sum_empty, sub_zero]
  | succ k ih =>
    rw [prodTo_succ, ih (by omega)]
    have hk' : k < n + 1 := by omega
    simp only [ext0, hk', ↓reduceDIte, simplexToCube]
    by_cases h0 : tail w k = 0
    · have := tail_succ_le w k
      have := tail_nonneg w (k + 1)
      rw [h0, zero_mul]
      linarith
    · field_simp

theorem cubeToSimplex_simplexToCube (w : StdSimplex ℝ (Fin (n + 2))) :
    cubeToSimplex (simplexToCube w) = w := by
  have hP : ∀ k, k ≤ n + 2 → prodTo (simplexToCube w) k = tail w k := by
    intro k hk
    rcases Nat.lt_or_ge k (n + 2) with h | h
    · exact prodTo_simplexToCube w (by omega)
    · obtain rfl : k = n + 2 := by omega
      rw [prodTo_last, tail_last]
  refine ext_weights fun k ↦ ?_
  rw [cubeToSimplex_weights, hP _ (by omega), hP _ (by omega), tail_succ]
  simp only [k.isLt, ↓reduceDIte, Fin.eta, sub_sub_cancel]

theorem surjective_cubeToSimplex : Function.Surjective (cubeToSimplex (n := n)) :=
  fun w ↦ ⟨simplexToCube w, cubeToSimplex_simplexToCube w⟩

instance (m : ℕ) : T2Space (StdSimplex ℝ (Fin m)) :=
  (StdSimplex.isEmbedding_toFun_comp_weights (R := ℝ) (Fin m)).t2Space

theorem isQuotientMap_cubeToSimplex : IsQuotientMap (cubeToSimplex (n := n)) :=
  .of_surjective_continuous surjective_cubeToSimplex continuous_cubeToSimplex

/-- A point of the cube goes to the boundary of the simplex exactly when it lies on the boundary
of the cube. -/
theorem mem_boundary_of_weights_eq_zero {t : Fin (n + 1) → I} {k : Fin (n + 2)}
    (hk : (cubeToSimplex t).weights k = 0) : t ∈ Cube.boundary (Fin (n + 1)) := by
  by_contra ht
  have h1 := prodTo_pos ht (k := k) (by omega)
  rw [cubeToSimplex_weights, prodTo_succ, sub_eq_zero] at hk
  have h2 : ext0 t k = 1 := by
    have := mul_left_cancel₀ h1.ne' (hk.symm.trans (mul_one _).symm)
    exact this
  have hk' : (k : ℕ) < n + 1 := by
    by_contra hk'
    simp only [ext0, hk', ↓reduceDIte, zero_ne_one] at h2
  exact ht ⟨⟨k, hk'⟩, Or.inr (Subtype.ext (by simpa [ext0, hk'] using h2))⟩

end CubeToSimplex

section Factor

variable {X : Type*} [TopologicalSpace X] {x : X}

/-- Every generalized loop factors through a map of the simplex that is constant on its
boundary. -/
theorem exists_factor (γ : Ω^ (Fin (n + 1)) X x) :
    ∃ φ : C(StdSimplex ℝ (Fin (n + 2)), X), (∀ t, φ (cubeToSimplex t) = γ t) ∧
      ∀ w : StdSimplex ℝ (Fin (n + 2)), ∀ k, w.weights k = 0 → φ w = x := by
  let c : C(Fin (n + 1) → I, StdSimplex ℝ (Fin (n + 2))) :=
    ⟨cubeToSimplex, continuous_cubeToSimplex⟩
  have hq : IsQuotientMap c := isQuotientMap_cubeToSimplex
  have hf : Function.FactorsThrough γ.val c := by
    intro t t' h
    by_cases ht : t ∈ Cube.boundary (Fin (n + 1))
    · by_cases ht' : t' ∈ Cube.boundary (Fin (n + 1))
      · rw [γ.property t ht, γ.property t' ht']
      · rw [eq_of_cubeToSimplex_eq h.symm ht']
    · rw [eq_of_cubeToSimplex_eq h ht]
  have hl : ∀ t, hq.lift γ.val hf (cubeToSimplex t) = γ t :=
    fun t ↦ DFunLike.congr_fun (hq.lift_comp γ.val hf) t
  refine ⟨hq.lift γ.val hf, hl, fun w k hw ↦ ?_⟩
  obtain ⟨t, rfl⟩ := surjective_cubeToSimplex w
  rw [hl t]
  exact γ.property t (mem_boundary_of_weights_eq_zero hw)

end Factor

section Homotopy

variable {X : Type*} [TopologicalSpace X] {x : X}

theorem succAbove_castSucc_eq_succAbove_succ {i k : Fin (n + 2)} (hk : k ≠ i) :
    i.castSucc.succAbove k = i.succ.succAbove k := by
  rw [Fin.ne_iff_vne] at hk
  simp only [Fin.ext_iff, Fin.succAbove, Fin.lt_def, Fin.val_castSucc, Fin.val_succ]
  split_ifs <;> simp_all <;> omega

/-- The segment from the `i.castSucc`-th face of a point to its `i.succ`-th face. -/
noncomputable def slide (i : Fin (n + 2)) (w : StdSimplex ℝ (Fin (n + 2))) (s : I) :
    StdSimplex ℝ (Fin (n + 3)) :=
  mkPoint (fun l ↦ (1 - s) * (face i.castSucc w).weights l + s * (face i.succ w).weights l)
    (fun l ↦ add_nonneg (mul_nonneg (by simp [unitInterval.le_one s]) (StdSimplex.weights_nonneg _))
      (mul_nonneg (unitInterval.nonneg s) (StdSimplex.weights_nonneg _)))
    (by
      rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum, sum_weights, sum_weights]
      ring)

theorem slide_weights (i : Fin (n + 2)) (w : StdSimplex ℝ (Fin (n + 2))) (s : I) (l) :
    (slide i w s).weights l =
      (1 - s) * (face i.castSucc w).weights l + s * (face i.succ w).weights l :=
  mkPoint_weights _ _ _ l

theorem continuous_slide (i : Fin (n + 2)) :
    Continuous fun p : I × StdSimplex ℝ (Fin (n + 2)) ↦ slide i p.2 p.1 :=
  continuous_of_weights fun l ↦ by
    simp only [slide_weights]
    have h1 : Continuous fun p : I × StdSimplex ℝ (Fin (n + 2)) ↦
        (face i.castSucc p.2).weights l :=
      (StdSimplex.continuous_weights_apply ℝ l).comp
        ((StdSimplex.continuous_map ℝ _).comp continuous_snd)
    have h2 : Continuous fun p : I × StdSimplex ℝ (Fin (n + 2)) ↦
        (face i.succ p.2).weights l :=
      (StdSimplex.continuous_weights_apply ℝ l).comp
        ((StdSimplex.continuous_map ℝ _).comp continuous_snd)
    have hs : Continuous fun p : I × StdSimplex ℝ (Fin (n + 2)) ↦ (p.1 : ℝ) :=
      continuous_subtypeVal.comp continuous_fst
    exact ((continuous_const.sub hs).mul h1).add (hs.mul h2)

theorem slide_zero (i : Fin (n + 2)) (w : StdSimplex ℝ (Fin (n + 2))) :
    slide i w 0 = face i.castSucc w :=
  ext_weights fun l ↦ by simp only [slide_weights, Set.Icc.coe_zero, sub_zero,
      StdSimplex.weights_map, one_mul, zero_mul, add_zero]

theorem slide_one (i : Fin (n + 2)) (w : StdSimplex ℝ (Fin (n + 2))) :
    slide i w 1 = face i.succ w :=
  ext_weights fun l ↦ by simp only [slide_weights, Set.Icc.coe_one, sub_self,
      StdSimplex.weights_map, zero_mul, one_mul, zero_add]

/-- If a point lies on the boundary, the segment stays on a face other than the
`i.castSucc`-th. -/
theorem exists_slide_weights_eq_zero (i : Fin (n + 2)) {w : StdSimplex ℝ (Fin (n + 2))}
    {k : Fin (n + 2)} (hk : w.weights k = 0) (s : I) :
    ∃ j, j ≠ i.castSucc ∧ (slide i w s).weights j = 0 := by
  by_cases hki : k = i
  · subst hki
    refine ⟨k.succ, Fin.castSucc_lt_succ.ne', ?_⟩
    rw [slide_weights, face_weights_self, ← Fin.succAbove_castSucc_self, face_weights_succAbove,
      hk]
    ring
  · refine ⟨i.castSucc.succAbove k, Fin.succAbove_ne _ _, ?_⟩
    rw [slide_weights, face_weights_succAbove, succAbove_castSucc_eq_succAbove_succ hki,
      face_weights_succAbove, hk]
    ring

/-- A map of the simplex is constant on a point of a face on which it is constant. -/
theorem apply_eq_of_weights_eq_zero {m : ℕ} {τ : C(StdSimplex ℝ (Fin (m + 2)), X)}
    {j : Fin (m + 2)} (hτ : ∀ z, τ (face j z) = x) {y : StdSimplex ℝ (Fin (m + 2))}
    (hy : y.weights j = 0) : τ y = x := by
  rw [← face_proj j hy, hτ]

/-- A generalized loop that factors through a face `φ` of a simplex `τ` whose other faces, but
the next one, are constant, is null-homotopic relative to the boundary. -/
theorem homotopic_const (γ : Ω^ (Fin (n + 1)) X x) (φ : C(StdSimplex ℝ (Fin (n + 2)), X))
    (hφ : ∀ t, φ (cubeToSimplex t) = γ t) (i : Fin (n + 2)) (τ : C(StdSimplex ℝ (Fin (n + 3)), X))
    (hτi : ∀ z, τ (face i.castSucc z) = φ z)
    (hτ : ∀ j, j ≠ i.castSucc → ∀ z, τ (face j z) = x) :
    GenLoop.Homotopic γ GenLoop.const := by
  let F : C(I × (Fin (n + 1) → I), X) :=
    ⟨fun p ↦ τ (slide i (cubeToSimplex p.2) p.1),
      τ.continuous.comp ((continuous_slide i).comp
        (continuous_fst.prodMk (continuous_cubeToSimplex.comp continuous_snd)))⟩
  refine ⟨{
    toFun := F
    continuous_toFun := F.continuous
    map_zero_left := fun t ↦ by
      change τ (slide i (cubeToSimplex t) 0) = γ t
      rw [slide_zero, hτi, hφ]
    map_one_left := fun t ↦ by
      change τ (slide i (cubeToSimplex t) 1) = x
      rw [slide_one, hτ _ Fin.castSucc_lt_succ.ne']
    prop' := fun s t ht ↦ ?_ }⟩
  change τ (slide i (cubeToSimplex t) s) = γ t
  rw [show γ t = x from γ.property t ht]
  obtain ⟨k, hk⟩ := exists_weights_eq_zero ht
  obtain ⟨j, hj, hz⟩ := exists_slide_weights_eq_zero i hk s
  exact apply_eq_of_weights_eq_zero (hτ j hj) hz

end Homotopy

end TopologyByExample.CubeSimplex

end
end _Consolidated_003

-- Source: TopologyByExample.Wip.HurewiczPiComparison
section _Consolidated_004

/-!
# Simplicial and topological homotopy groups

Let `X` be a topological space and `x₀ : X`. The pointed `n`-simplices of the singular simplicial
set of `X` (morphisms `Δ[n] ⟶ Sing X` that are constant on the boundary) are the maps of the
topological simplex to `X` that are constant on its boundary. If each of them is related, by an
`(n + 1)`-simplex in the sense of `SSet.PtSimplex.RelStruct`, to the constant simplex, then the
`n`-th homotopy group `π_n(X, x₀)` (defined with cubes) is trivial: every generalized loop
factors through a pointed simplex, and the relating simplex yields a null homotopy relative to
the boundary.

## Main results

* `TopologyByExample.PiComparison.ptSimplexOfMap`: a map of the simplex that is constant on the
  boundary, as a pointed simplex of the singular simplicial set.
* `TopologyByExample.PiComparison.subsingleton_homotopyGroup_of_relStruct`: if every pointed
  `(n + 1)`-simplex of `Sing X` is related to the constant one, then `π_{n+1}(X, x₀)` is trivial.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open CategoryTheory Convexity Simplicial Topology Topology.Homotopy unitInterval
open TopologyByExample.SingKan TopologyByExample.CubeSimplex

universe u

namespace TopologyByExample.PiComparison

variable {X : TopCat.{u}}

/-- The continuous map of the topological simplex corresponding to a singular simplex. -/
noncomputable def realize {m : ℕ} (f : Δ[m] ⟶ TopCat.toSSet.obj X) :
    C(StdSimplex ℝ (Fin (m + 1)), X) :=
  X.toSSetObjEquiv _ (SSet.yonedaEquiv f)

theorem realize_injective {m : ℕ} :
    Function.Injective (realize (X := X) (m := m)) := fun _ _ h ↦
  SSet.yonedaEquiv.injective ((X.toSSetObjEquiv _).injective h)

theorem realize_δ {m : ℕ} (f : Δ[m + 1] ⟶ TopCat.toSSet.obj X) (j : Fin (m + 2))
    (z : StdSimplex ℝ (Fin (m + 1))) :
    realize (SSet.stdSimplex.δ j ≫ f) z = realize f (face j z) := by
  simp only [realize, SSet.stdSimplex.yonedaEquiv_δ_comp, TopCat.toSSetObjEquiv_δ_apply]

theorem realize_const {m : ℕ} (x₀ : X) (z : StdSimplex ℝ (Fin (m + 1))) :
    realize (SSet.const (TopCat.toSSetObj₀Equiv.symm x₀) : Δ[m] ⟶ TopCat.toSSet.obj X) z =
      x₀ := by
  unfold realize
  rw [← SSet.comp_const (SSet.stdSimplex.map (SimplexCategory.const ⦋m⦌ ⦋0⦌ 0)),
    ← SSet.yonedaEquiv_symm_zero, ← SSet.yonedaEquiv_naturality]
  simp only [TopCat.toSSetObjEquiv_naturality_apply]
  rw [Equiv.apply_symm_apply, TopCat.toSSetObj₀Equiv_symm_apply]
  simp only [Nat.reduceAdd, Equiv.apply_symm_apply, Fin.isValue, ContinuousMap.coe_mk]

theorem realize_symm {m : ℕ} (φ : C(StdSimplex ℝ (Fin (m + 1)), X)) :
    realize (SSet.yonedaEquiv.symm ((X.toSSetObjEquiv _).symm φ)) = φ := by
  simp only [realize, Equiv.apply_symm_apply]

variable (x₀ : X)

/-- The base `0`-simplex of the singular simplicial set. -/
noncomputable abbrev basePt : (TopCat.toSSet.obj X) _⦋0⦌ := TopCat.toSSetObj₀Equiv.symm x₀

/-- A map of the simplex that is constant on its boundary, as a pointed simplex. -/
noncomputable def ptSimplexOfMap {n : ℕ} (φ : C(StdSimplex ℝ (Fin (n + 2)), X))
    (hφ : ∀ (j : Fin (n + 2)) z, φ (face j z) = x₀) :
    (TopCat.toSSet.obj X).PtSimplex (n + 1) (basePt x₀) where
  map := SSet.yonedaEquiv.symm ((X.toSSetObjEquiv _).symm φ)
  comm := by
    refine SSet.boundary.hom_ext fun j ↦ ?_
    simp only [SSet.boundary.ι_ι_assoc, SSet.comp_const, SSet.const_comp]
    apply realize_injective
    ext z
    rw [realize_δ, realize_symm, hφ]
    exact (realize_const x₀ z).symm

theorem realize_ptSimplexOfMap {n : ℕ} (φ : C(StdSimplex ℝ (Fin (n + 2)), X))
    (hφ : ∀ (j : Fin (n + 2)) z, φ (face j z) = x₀) :
    realize (ptSimplexOfMap x₀ φ hφ).map = φ :=
  realize_symm φ

/-- If every pointed `(n + 1)`-simplex of the singular simplicial set is related to the constant
one, then every generalized `(n + 1)`-loop is null-homotopic relative to the boundary. -/
theorem homotopic_const_of_relStruct {n : ℕ} (i : Fin (n + 2))
    (h : ∀ s : (TopCat.toSSet.obj X).PtSimplex (n + 1) (basePt x₀),
      Nonempty (s.RelStruct .const i))
    (γ : Ω^ (Fin (n + 1)) X x₀) : GenLoop.Homotopic γ GenLoop.const := by
  obtain ⟨φ, hφ, hφb⟩ := exists_factor γ
  have hφf : ∀ (j : Fin (n + 2)) z, φ (face j z) = x₀ :=
    fun j z ↦ hφb _ j (face_weights_self j z)
  obtain ⟨r⟩ := h (ptSimplexOfMap x₀ φ hφf)
  let τ := realize r.map
  have hτi : ∀ z, τ (face i.castSucc z) = φ z := fun z ↦ by
    rw [← realize_δ, r.δ_castSucc_map, realize_ptSimplexOfMap]
  have hτ : ∀ j, j ≠ i.castSucc → ∀ z, τ (face j z) = x₀ := by
    intro j hj z
    rw [← realize_δ]
    rcases lt_or_gt_of_ne hj with hj | hj
    · rw [r.δ_map_of_lt j hj, realize_const]
    · rcases eq_or_lt_of_le (Fin.castSucc_lt_iff_succ_le.mp hj) with hj | hj
      · subst hj
        rw [r.δ_succ_map]
        exact realize_const x₀ z
      · rw [r.δ_map_of_gt j hj, realize_const]
  exact homotopic_const γ φ hφ i τ hτi hτ

/-- If every pointed `(n + 1)`-simplex of the singular simplicial set is related to the constant
one, then the homotopy group `π_{n+1}(X, x₀)` is trivial. -/
theorem subsingleton_homotopyGroup_of_relStruct {n : ℕ} (i : Fin (n + 2))
    (h : ∀ s : (TopCat.toSSet.obj X).PtSimplex (n + 1) (basePt x₀),
      Nonempty (s.RelStruct .const i)) :
    Subsingleton (HomotopyGroup.Pi (n + 1) X x₀) := by
  refine ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦ Quotient.sound ?_⟩
  exact (homotopic_const_of_relStruct x₀ i h p).trans
    (homotopic_const_of_relStruct x₀ i h q).symm

assert_standard_axioms subsingleton_homotopyGroup_of_relStruct

end TopologyByExample.PiComparison

end
end _Consolidated_004

-- Source: TopologyByExample.Wip.HurewiczPiConverse
section _Consolidated_005

/-!
# Trivial homotopy groups give simplicial null homotopies

Let `X` be a topological space with `π_{n+1}(X, x₀)` trivial. Then every pointed
`(n + 1)`-simplex of the singular simplicial set of `X` is related, in the sense of
`SSet.PtSimplex.RelStruct` at index `0`, to the constant simplex.

The cone map `I × Δⁿ⁺¹ → Δⁿ⁺², (s, z) ↦ (s, (1 - s) z)` collapses `{1} × Δⁿ⁺¹` to the vertex `0`
and is injective elsewhere. Composed with the cube-to-simplex map it is a quotient map from
`I × Iⁿ⁺¹`, and a null homotopy, relative to the boundary, of the cube map of a pointed simplex
descends along it to an `(n + 2)`-simplex whose `0`-th face is the given simplex and whose other
faces are constant.

With `TopologyByExample.PiComparison.subsingleton_homotopyGroup_of_relStruct` this gives the
equivalence `TopologyByExample.PiComparison.subsingleton_homotopyGroup_iff`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open CategoryTheory Convexity Simplicial Topology Topology.Homotopy unitInterval
open TopologyByExample.SingKan TopologyByExample.CubeSimplex

universe u

namespace TopologyByExample.PiComparison

section Cone

variable {m : ℕ}

/-- The cone map `(s, z) ↦ (s, (1 - s) z)`. -/
noncomputable def coneMap (s : I) (z : StdSimplex ℝ (Fin (m + 1))) : StdSimplex ℝ (Fin (m + 2)) :=
  mkPoint (Fin.cases (s : ℝ) fun l ↦ (1 - s) * z.weights l)
    (fun l ↦ by
      refine Fin.cases ?_ (fun l ↦ ?_) l
      · exact unitInterval.nonneg s
      · exact mul_nonneg (by simp [unitInterval.le_one s]) (StdSimplex.weights_nonneg _))
    (by rw [Fin.sum_univ_succ]; simp [← Finset.mul_sum])

theorem coneMap_weights_zero (s : I) (z : StdSimplex ℝ (Fin (m + 1))) :
    (coneMap s z).weights 0 = s :=
  mkPoint_weights _ _ _ 0

theorem coneMap_weights_succ (s : I) (z : StdSimplex ℝ (Fin (m + 1))) (l : Fin (m + 1)) :
    (coneMap s z).weights l.succ = (1 - s) * z.weights l :=
  mkPoint_weights _ _ _ l.succ

theorem continuous_coneMap :
    Continuous fun p : I × StdSimplex ℝ (Fin (m + 1)) ↦ coneMap p.1 p.2 :=
  continuous_of_weights fun l ↦ by
    refine Fin.cases ?_ (fun l ↦ ?_) l
    · simp only [coneMap_weights_zero]
      exact continuous_subtypeVal.comp continuous_fst
    · simp only [coneMap_weights_succ]
      exact (continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).mul
        ((StdSimplex.continuous_weights_apply ℝ l).comp continuous_snd)

theorem coneMap_zero (z : StdSimplex ℝ (Fin (m + 1))) : coneMap 0 z = face 0 z := by
  refine ext_weights fun l ↦ ?_
  refine Fin.cases ?_ (fun l ↦ ?_) l
  · rw [coneMap_weights_zero, face_weights_self]
    rfl
  · rw [coneMap_weights_succ, ← Fin.succAbove_zero, face_weights_succAbove]
    simp only [Set.Icc.coe_zero, sub_zero, one_mul]

theorem surjective_coneMap :
    Function.Surjective fun p : I × StdSimplex ℝ (Fin (m + 1)) ↦ coneMap p.1 p.2 := by
  intro y
  have h0 := y.nonneg 0
  have hs := sum_weights y
  rw [Fin.sum_univ_succ] at hs
  have hle : y.weights 0 ≤ 1 := by
    have : 0 ≤ ∑ l : Fin (m + 1), y.weights l.succ :=
      Finset.sum_nonneg fun l _ ↦ y.nonneg _
    linarith
  let s : I := ⟨y.weights 0, h0, hle⟩
  by_cases h1 : y.weights 0 = 1
  · refine ⟨(s, Classical.arbitrary _), ext_weights fun l ↦ ?_⟩
    refine Fin.cases ?_ (fun l ↦ ?_) l
    · rw [coneMap_weights_zero]
    · rw [coneMap_weights_succ]
      have hrest : ∀ l : Fin (m + 1), y.weights l.succ = 0 := by
        have := Finset.sum_eq_zero_iff_of_nonneg (s := Finset.univ)
          (f := fun l : Fin (m + 1) ↦ y.weights l.succ) (fun l _ ↦ y.nonneg _)
        intro l
        exact this.mp (by linarith) l (Finset.mem_univ l)
      change (1 - y.weights 0) * _ = _
      rw [h1, hrest]
      ring
  · have hpos : 0 < 1 - y.weights 0 := by
      rcases hle.lt_or_eq with h | h
      · linarith
      · exact absurd h h1
    let z : StdSimplex ℝ (Fin (m + 1)) :=
      mkPoint (fun l ↦ y.weights l.succ / (1 - y.weights 0))
        (fun l ↦ div_nonneg (y.nonneg _) hpos.le)
        (by
          simp_rw [div_eq_mul_inv]
          rw [← Finset.sum_mul, show ∑ l : Fin (m + 1), y.weights l.succ = 1 - y.weights 0 by
            linarith, mul_inv_cancel₀ hpos.ne'])
    refine ⟨(s, z), ext_weights fun l ↦ ?_⟩
    refine Fin.cases ?_ (fun l ↦ ?_) l
    · rw [coneMap_weights_zero]
    · rw [coneMap_weights_succ]
      change (1 - y.weights 0) * z.weights l = _
      simp only [z, mkPoint_weights]
      field_simp

end Cone

variable {X : TopCat.{u}} (x₀ : X)

/-- A pointed simplex realises to a generalized loop through the cube-to-simplex map. -/
noncomputable def genLoopOf {n : ℕ} (φ : C(StdSimplex ℝ (Fin (n + 2)), X))
    (hφ : ∀ (j : Fin (n + 2)) z, φ (face j z) = x₀) : Ω^ (Fin (n + 1)) X x₀ :=
  ⟨φ.comp ⟨cubeToSimplex, continuous_cubeToSimplex⟩, fun t ht ↦ by
    obtain ⟨k, hk⟩ := exists_weights_eq_zero ht
    exact apply_eq_of_weights_eq_zero (hφ k) hk⟩

/-- A null homotopy of the loop of a pointed simplex descends to a simplex whose `0`-th face is
the given one and whose other faces are constant. -/
theorem exists_cone_filler {n : ℕ} (φ : C(StdSimplex ℝ (Fin (n + 2)), X))
    (hφ : ∀ (j : Fin (n + 2)) z, φ (face j z) = x₀)
    (hγ : GenLoop.Homotopic (genLoopOf x₀ φ hφ) GenLoop.const) :
    ∃ τ : C(StdSimplex ℝ (Fin (n + 3)), X), (∀ z, τ (face 0 z) = φ z) ∧
      ∀ j : Fin (n + 3), j ≠ 0 → ∀ z, τ (face j z) = x₀ := by
  obtain ⟨F⟩ := hγ
  let G : C(I × (Fin (n + 1) → I), StdSimplex ℝ (Fin (n + 3))) :=
    ⟨fun p ↦ coneMap p.1 (cubeToSimplex p.2), continuous_coneMap.comp
      (continuous_fst.prodMk (continuous_cubeToSimplex.comp continuous_snd))⟩
  have hG : Function.Surjective G := by
    intro y
    obtain ⟨⟨s, z⟩, rfl⟩ := surjective_coneMap y
    obtain ⟨t, rfl⟩ := surjective_cubeToSimplex z
    exact ⟨(s, t), rfl⟩
  have hq : IsQuotientMap G := .of_surjective_continuous hG G.continuous
  have hF1 : ∀ t, F (1, t) = x₀ := fun t ↦ F.apply_one t
  have hFb : ∀ s t, t ∈ Cube.boundary (Fin (n + 1)) → F (s, t) = x₀ := fun s t ht ↦
    (F.eq_fst s ht).trans ((genLoopOf x₀ φ hφ).property t ht)
  have hFx : ∀ s t, (s = 1 ∨ t ∈ Cube.boundary (Fin (n + 1))) → F (s, t) = x₀ := by
    rintro s t (rfl | ht)
    exacts [hF1 t, hFb s t ht]
  have hf : Function.FactorsThrough F.toContinuousMap G := by
    rintro ⟨s, t⟩ ⟨s', t'⟩ h
    have h0 := congrArg (fun y ↦ y.weights 0) h
    simp only [G, ContinuousMap.coe_mk, coneMap_weights_zero] at h0
    obtain rfl : s = s' := Subtype.ext h0
    by_cases hs : s = 1
    · exact (hFx s t (Or.inl hs)).trans (hFx s t' (Or.inl hs)).symm
    have hs' : (1 - s : ℝ) ≠ 0 := by
      intro h'
      exact hs (Subtype.ext (by simp only [Set.Icc.coe_one]; linarith))
    have hc : cubeToSimplex t = cubeToSimplex t' := by
      refine ext_weights fun l ↦ mul_left_cancel₀ hs' ?_
      have := congrArg (fun y ↦ y.weights l.succ) h
      simpa only [G, ContinuousMap.coe_mk, coneMap_weights_succ] using this
    by_cases ht : t ∈ Cube.boundary (Fin (n + 1))
    · by_cases ht' : t' ∈ Cube.boundary (Fin (n + 1))
      · exact (hFx s t (Or.inr ht)).trans (hFx s t' (Or.inr ht')).symm
      · rw [eq_of_cubeToSimplex_eq hc.symm ht']
    · rw [eq_of_cubeToSimplex_eq hc ht]
  have hl : ∀ p, hq.lift F.toContinuousMap hf (G p) = F p :=
    fun p ↦ DFunLike.congr_fun (hq.lift_comp F.toContinuousMap hf) p
  refine ⟨hq.lift F.toContinuousMap hf, fun z ↦ ?_, fun j hj z ↦ ?_⟩
  · obtain ⟨t, rfl⟩ := surjective_cubeToSimplex z
    rw [← coneMap_zero]
    exact (hl (0, t)).trans (F.apply_zero t)
  · obtain ⟨⟨s, t⟩, hst⟩ := hG (face j z)
    rw [← hst, hl]
    obtain ⟨j, rfl⟩ := Fin.exists_succAbove_eq hj
    rw [Fin.succAbove_zero] at hst
    have hw : (G (s, t)).weights j.succ = 0 := by rw [hst, face_weights_self]
    simp only [G, ContinuousMap.coe_mk, coneMap_weights_succ, mul_eq_zero, sub_eq_zero] at hw
    refine hFx s t (hw.imp (fun h ↦ Subtype.ext h.symm) mem_boundary_of_weights_eq_zero)

/-- If `π_{n+1}(X, x₀)` is trivial, every pointed `(n + 1)`-simplex of the singular simplicial
set is related to the constant simplex. -/
theorem nonempty_relStruct_of_subsingleton {n : ℕ}
    (h : Subsingleton (HomotopyGroup.Pi (n + 1) X x₀))
    (s : (TopCat.toSSet.obj X).PtSimplex (n + 1) (basePt x₀)) :
    Nonempty (s.RelStruct .const 0) := by
  let φ := realize s.map
  have hφ : ∀ (j : Fin (n + 2)) z, φ (face j z) = x₀ := fun j z ↦ by
    rw [← realize_δ, s.δ_map, realize_const]
  have hγ : GenLoop.Homotopic (genLoopOf x₀ φ hφ) GenLoop.const :=
    Quotient.exact (h.elim (Quotient.mk _ (genLoopOf x₀ φ hφ)) (Quotient.mk _ GenLoop.const))
  obtain ⟨τ, hτ0, hτ⟩ := exists_cone_filler x₀ φ hφ hγ
  let M : Δ[n + 2] ⟶ TopCat.toSSet.obj X := SSet.yonedaEquiv.symm ((X.toSSetObjEquiv _).symm τ)
  have hM : ∀ (j : Fin (n + 3)) z, realize (SSet.stdSimplex.δ j ≫ M) z = τ (face j z) :=
    fun j z ↦ by rw [realize_δ, realize_symm]
  have hconst : ∀ j : Fin (n + 3), j ≠ 0 →
      SSet.stdSimplex.δ j ≫ M = SSet.const (basePt x₀) := fun j hj ↦ by
    apply realize_injective
    ext z
    rw [hM, hτ j hj, realize_const]
  exact ⟨{
    map := M
    δ_castSucc_map := by
      apply realize_injective
      ext z
      rw [hM]
      exact hτ0 z
    δ_succ_map := hconst _ (Fin.succ_ne_zero _)
    δ_map_of_lt := fun j hj ↦ absurd hj (Fin.not_lt_zero _)
    δ_map_of_gt := fun j hj ↦ hconst j (ne_of_gt (lt_trans (Fin.succ_pos _) hj)) }⟩

/-- The homotopy group `π_{n+1}(X, x₀)` is trivial exactly when every pointed `(n + 1)`-simplex
of the singular simplicial set is related to the constant simplex. -/
theorem subsingleton_homotopyGroup_iff {n : ℕ} :
    Subsingleton (HomotopyGroup.Pi (n + 1) X x₀) ↔
      ∀ s : (TopCat.toSSet.obj X).PtSimplex (n + 1) (basePt x₀),
        Nonempty (s.RelStruct .const 0) :=
  ⟨nonempty_relStruct_of_subsingleton x₀, subsingleton_homotopyGroup_of_relStruct x₀ 0⟩

assert_standard_axioms subsingleton_homotopyGroup_iff

end TopologyByExample.PiComparison

end
end _Consolidated_005

-- Source: TopologyByExample.Wip.HurewiczAcyclicProof
section _Consolidated_006

/-!
# Acyclic simply connected spaces are aspherical

A simply connected space whose reduced integral singular homology vanishes has trivial homotopy
groups in every degree (`TopologyByExample.hurewiczAcyclic`). The proof is by induction on the
degree, through the singular simplicial set, which is a Kan complex: if the homotopy groups
vanish below degree `n + 2`, the vanishing of the homology in degree `n + 2` forces the vanishing
of the homotopy group in that degree
(`TopologyByExample.KanHomotopy.mk_eq_one_of_isZero_homology`).

The hypotheses `TopologyByExample.HurewiczAcyclic` and `TopologyByExample.FiniteHurewiczAcyclic`
therefore hold, and the exclusion rule `TopologyByExample.FinitePoset.hurewiczRule` holds
unconditionally (`TopologyByExample.FinitePoset.hurewiczRule_sound`).

## References

* A. Hatcher, *Algebraic Topology*, Theorem 4.32.
* J. P. May, *Simplicial Objects in Algebraic Topology*, Theorem 13.6 (not checked against the
  source).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open CategoryTheory Convexity Limits Simplicial SSet

universe u

namespace TopologyByExample

namespace HurewiczKan

open PiComparison KanHomotopy SingKan

variable {X : Type u} [TopologicalSpace X]

/-- In the singular simplicial set of a path-connected space, every vertex is joined to the base
vertex by an edge. -/
theorem exists_edge [PathConnectedSpace X] (x₀ : X)
    (v : (TopCat.toSSet.obj (TopCat.of X)) _⦋0⦌) :
    ∃ e : (TopCat.toSSet.obj (TopCat.of X)) _⦋0 + 1⦌,
      fc 0 e = v ∧ fc 1 e = pt (basePt (X := TopCat.of X) x₀) 0 := by
  obtain ⟨y, rfl⟩ : ∃ y : X, basePt (X := TopCat.of X) y = v :=
    ⟨TopCat.toSSetObj₀Equiv v, by simp only [basePt, Equiv.symm_apply_apply]⟩
  let γ := PathConnectedSpace.somePath x₀ y
  have hw (z : StdSimplex ℝ (Fin 2)) : z.weights 1 ∈ unitInterval := by
    have h := sum_weights z
    rw [Fin.sum_univ_two] at h
    exact ⟨z.weights_nonneg 1, by linarith [z.weights_nonneg 0]⟩
  let φ : C(StdSimplex ℝ (Fin 2), TopCat.of X) :=
    ⟨fun z ↦ γ ⟨z.weights 1, hw z⟩, γ.continuous.comp
      ((StdSimplex.continuous_weights_apply ℝ 1).subtype_mk _)⟩
  let e : (TopCat.toSSet.obj (TopCat.of X)) _⦋0 + 1⦌ := ((TopCat.of X).toSSetObjEquiv _).symm φ
  have key (i : Fin 2) (z : StdSimplex ℝ (Fin 1)) :
      realize (SSet.yonedaEquiv.symm (fc i e)) z = γ ⟨(face i z).weights 1, hw _⟩ := by
    rw [← δ_comp_yonedaEquiv_symm_fc, realize_δ, realize_symm]
    rfl
  have h₁ (z : StdSimplex ℝ (Fin 1)) : z.weights 0 = 1 := by
    simp only [Fin.isValue, StdSimplex.weights_apply_eq_one]
  refine ⟨e, ?_, ?_⟩
  · apply SSet.yonedaEquiv.symm.injective
    apply realize_injective
    ext z
    have := key 0 z
    simp only [Fin.val_zero] at this
    rw [this, yonedaEquiv_symm_zero, realize_const]
    have h₂ : (face 0 z).weights 1 = 1 := by
      rw [show (1 : Fin 2) = (0 : Fin 2).succAbove 0 from rfl, face_weights_succAbove, h₁]
    simp only [h₂]
    exact γ.target
  · apply SSet.yonedaEquiv.symm.injective
    apply realize_injective
    ext z
    have := key 1 z
    simp only [Fin.val_one] at this
    rw [this, yonedaEquiv_symm_pt, realize_const]
    simp only [face_weights_self]
    exact γ.source

/-- In the singular simplicial set of an acyclic simply connected space, every pointed simplex
of positive dimension is null. -/
theorem nonempty_relStruct [AcyclicSpace X] [SimplyConnectedSpace X] (x₀ : X) (k : ℕ)
    (s : (TopCat.toSSet.obj (TopCat.of X)).PtSimplex (k + 1) (basePt (X := TopCat.of X) x₀)) :
    Nonempty (s.RelStruct₀ .const) := by
  have : PathConnectedSpace X := AcyclicSpace.pathConnected
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    match k, s, ih with
    | 0, s, _ =>
      have h₁ : Subsingleton (HomotopyGroup.Pi 1 X x₀) :=
        (HomotopyGroup.pi1EquivFundamentalGroup (x := x₀)).injective.subsingleton
      have : Subsingleton (HomotopyGroup.Pi (0 + 1) (TopCat.of X) x₀) := h₁
      exact (subsingleton_homotopyGroup_iff (X := TopCat.of X) x₀ (n := 0)).1 this s
    | n + 1, s, ih =>
      have : Subsingleton
          (((TopCat.toSSet.obj (TopCat.of X)).homology intModule.{u} (n + 2) :
            ModuleCat.{u} ℤ) : Type u) :=
        (AcyclicSpace.vanish (X := X) (n + 2) (by omega) :)
      have h₀ : IsZero ((TopCat.toSSet.obj (TopCat.of X)).homology intModule.{u} (n + 2)) :=
        ModuleCat.isZero_of_subsingleton _
      exact (π.mk_eq_one_iff s).1 (mk_eq_one_of_isZero_homology _ (exists_edge x₀)
        (fun k hk e ↦ ih k (by omega) e) h₀ s)

end HurewiczKan

/-- **Acyclic simply connected spaces are aspherical**, a consequence of the Hurewicz theorem. -/
theorem hurewiczAcyclic : HurewiczAcyclic.{u} := by
  intro X _ hA hS
  refine ⟨fun x n hn ↦ ?_⟩
  obtain ⟨n, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
  exact (PiComparison.subsingleton_homotopyGroup_iff (X := TopCat.of X) x).2
    (HurewiczKan.nonempty_relStruct x n)

/-- Acyclic simply connected finite T₀ spaces are aspherical. -/
theorem finiteHurewiczAcyclic : FiniteHurewiczAcyclic.{u} :=
  hurewiczAcyclic.finite

/-- The exclusion rule "acyclic and simply connected imply aspherical" holds unconditionally. -/
theorem FinitePoset.hurewiczRule_sound {X : Type u} [TopologicalSpace X] [Finite X] [T0Space X]
    (hp : ∀ l ∈ FinitePoset.hurewiczRule.{u}.premises, l.holds X) :
    FinitePoset.hurewiczRule.{u}.conclusion.holds X :=
  FinitePoset.hurewiczRule.sound X finiteHurewiczAcyclic hp

assert_standard_axioms hurewiczAcyclic
assert_standard_axioms finiteHurewiczAcyclic

end TopologyByExample

end
end _Consolidated_006
