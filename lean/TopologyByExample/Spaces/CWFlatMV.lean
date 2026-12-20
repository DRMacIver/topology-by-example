/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWFlatStrips
public import TopologyByExample.Spaces.CWFlatHomology
public import TopologyByExample.Spaces.CWCompactLandmarks

/-!
# Integral homology of the cyclic torus bundle

In the two product charts the Mayer–Vietoris map on pairs is
`(a,b) ↦ (a+b,-Ca-b)`, where `C` cycles the fibre coordinates. Its image is saturated
because the image of `C - 1` is saturated. A torsion class has vanishing boundary
in the homology of the intersection, so exactness and saturation make the class zero.

The homology calculation on two copies of the fibre adapts the argument in
SingularHomologyMayerVietoris.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWFlat

open Set CategoryTheory CWComplexes CWManifolds

/-- Integral homology of one fibre. -/
abbrev H (n : ℕ) := SingularHomology ℤ T n

/-- Identify the two terms on the pieces with a pair of fibre groups. -/
def parts (n : ℕ) (R : Type) [CommRing R] :
    (SingularHomology R U n × SingularHomology R V n) ≃+
      SingularHomology R T n × SingularHomology R T n :=
  ((homotopyEquivSingularHomologyEquiv R leftEquiv n).prodCongr
    (homotopyEquivSingularHomologyEquiv R rightEquiv n)).toAddEquiv

/-- Identify a pair of fibre groups with the homology of the overlap. -/
def overlap (n : ℕ) (R : Type) [CommRing R] :
    (SingularHomology R T n × SingularHomology R T n) ≃+
      SingularHomology R (U ∩ V : Set Space) n :=
  ((boolProdSingularHomologyEquiv R T n).trans
    (homotopyEquivSingularHomologyEquiv R middleEquiv n)).toAddEquiv

private theorem map_comp {X Y Z : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace Z] (g : C(Y, Z)) (f : C(X, Y)) (n : ℕ) (x : SingularHomology ℤ X n) :
    singularHomologyMap ℤ g n (singularHomologyMap ℤ f n x) =
      singularHomologyMap ℤ (g.comp f) n x := by
  rw [singularHomologyMap_comp]
  rfl

private def branch (b : Bool) : C(T, Bool × T) :=
  ⟨fun x ↦ (b, x), continuous_const.prodMk continuous_id⟩

private theorem split (n : ℕ) (a b : H n) :
    boolProdSingularHomologyEquiv ℤ T n (a, b) =
      singularHomologyMap ℤ (branch false) n a + singularHomologyMap ℤ (branch true) n b := by
  let S : Set (Bool × T) := ({false} : Set Bool) ×ˢ univ
  let R : Set (Bool × T) := ({true} : Set Bool) ×ˢ univ
  let f : C(T, S) := ⟨fun y ↦ ⟨(false, y), rfl, trivial⟩,
    Continuous.subtype_mk (continuous_const.prodMk continuous_id) _⟩
  let g : C(T, R) := ⟨fun y ↦ ⟨(true, y), rfl, trivial⟩,
    Continuous.subtype_mk (continuous_const.prodMk continuous_id) _⟩
  change singularHomologyMap ℤ (mvInclUToX S) n (singularHomologyMap ℤ f n a) +
    singularHomologyMap ℤ (mvInclVToX R) n (singularHomologyMap ℤ g n b) = _
  rw [map_comp, map_comp]
  rfl

private theorem chart_map {Y : Type} [TopologicalSpace Y]
    (p : C(Y, T)) (i : C(↥(U ∩ V), Y)) (c : C(T, T))
    (h₀ : ∀ x, p (i (middleEquiv.toFun (false, x))) = c x)
    (h₁ : ∀ x, p (i (middleEquiv.toFun (true, x))) = x)
    (n : ℕ) (a b : H n) :
    singularHomologyMap ℤ p n (singularHomologyMap ℤ i n (overlap n ℤ (a, b))) =
      singularHomologyMap ℤ c n a + b := by
  let f := (p.comp i).comp middleEquiv.toFun
  have e₀ : f.comp (branch false) = c := DFunLike.ext _ _ h₀
  have e₁ : f.comp (branch true) = ContinuousMap.id T := DFunLike.ext _ _ h₁
  change singularHomologyMap ℤ p n (singularHomologyMap ℤ i n
    (singularHomologyMap ℤ middleEquiv.toFun n
      (boolProdSingularHomologyEquiv ℤ T n (a, b)))) = _
  rw [map_comp, map_comp, split, map_add, map_comp, map_comp, e₀, e₁, singularHomologyMap_id]
  rfl

/-- The two inclusions agree on one copy of the fibre. On the other, their
difference records the action of the cyclic permutation. -/
theorem matrix (n : ℕ) (a b : H n) :
    parts n ℤ (mayerVietorisIn ℤ U V n (overlap n ℤ (a, b))) =
      (a + b, -(cycleMap n a + b)) := by
  have hl := chart_map leftEquiv.toFun (mvInclUVToU U V) (ContinuousMap.id T)
    (left_middle false) (left_middle true) n a b
  rw [singularHomologyMap_id] at hl
  have hr := chart_map rightEquiv.toFun (mvInclUVToV U V) cycle.toContinuousMap
    (right_middle false) (right_middle true) n a b
  refine Prod.ext hl ?_
  change singularHomologyMap ℤ rightEquiv.toFun n
    (-singularHomologyMap ℤ (mvInclUVToV U V) n (overlap n ℤ (a, b))) = _
  rw [map_neg, hr]
  rfl

/-- The initial Mayer–Vietoris map has saturated image in every degree. -/
theorem saturated (n : ℕ) (x : SingularHomology ℤ U n × SingularHomology ℤ V n)
    (k : ℕ) (hk : k ≠ 0) (h : k • x ∈ range (mayerVietorisIn ℤ U V n)) :
    x ∈ range (mayerVietorisIn ℤ U V n) := by
  obtain ⟨z, hz⟩ := h
  obtain ⟨⟨a, b⟩, rfl⟩ := (overlap n ℤ).surjective z
  have eq := congrArg (parts n ℤ) hz
  rw [matrix, map_nsmul] at eq
  let u := (parts n ℤ x).1
  let v := (parts n ℤ x).2
  have hu : a + b = k • u := congrArg Prod.fst eq
  have hv : -(cycleMap n a + b) = k • v := congrArg Prod.snd eq
  have hd : k • (-(u + v)) = cycleMap n a - a := by
    rw [smul_neg, smul_add, ← hu, ← hv]
    abel
  obtain ⟨r, hr⟩ := cycle_saturated n _ k hk ⟨a, hd⟩
  refine ⟨overlap n ℤ (r, u - r), (parts n ℤ).injective ?_⟩
  rw [matrix]
  have hc := (sub_eq_iff_eq_add.mp hr.symm)
  change (r + (u - r), -(cycleMap n r + (u - r))) = (u, v)
  rw [hc]
  exact Prod.ext (by dsimp; abel) (by dsimp; abel)

private theorem torus_free : TorsionFreeHomologySpace T := by
  have := circle_cwComplexSpace
  have : PathConnectedSpace Circle := cw_connected_nonempty_pathConnected
  have := torus_torsionFreeHomology
  exact circleProd_torsionFreeHomology _

private theorem overlap_free : TorsionFreeHomologySpace (U ∩ V : Set Space) := by
  refine ⟨fun n z k hk h ↦ ?_⟩
  obtain ⟨⟨a, b⟩, rfl⟩ := (overlap n ℤ).surjective z
  have hp : k • (a, b) = (0 : H n × H n) :=
    (overlap n ℤ).injective (by rw [map_nsmul, h, map_zero])
  rw [torus_free.out n a k hk (congrArg Prod.fst hp),
    torus_free.out n b k hk (congrArg Prod.snd hp)]
  exact map_zero (overlap n ℤ)

/-- Exactness gives a torsion-free quotient and a torsion-free subgroup in
consecutive degrees of the fibre. -/
theorem homology : TorsionFreeHomologySpace Space := by
  refine ⟨fun n z k hk h ↦ ?_⟩
  have hz : z ∈ range (mayerVietorisOut ℤ U V n) := by
    cases n with
    | zero => exact mayerVietoris_surjective_zero ℤ open_U open_V charts_cover z
    | succ n =>
      apply (mayerVietoris_exact_right ℤ open_U open_V charts_cover n z).mp
      exact overlap_free.out _ _ k hk (by rw [← map_nsmul, h, map_zero])
  obtain ⟨x, rfl⟩ := hz
  have ex := mayerVietoris_exact_mid ℤ open_U open_V charts_cover n
  rw [← map_nsmul] at h
  exact (ex x).mpr (saturated _ _ k hk ((ex _).mp h))

/-- In degree zero the difference of the two components of the overlap
is nonzero and is the boundary of a class in degree one. -/
theorem notTrivialFirst : ¬TrivialFirstHomologySpace Space := by
  have := circle_cwComplexSpace
  have : PathConnectedSpace Circle := cw_connected_nonempty_pathConnected
  let e : H 0 ≃ₗ[ℤ] ℤ := pathConnectedSingularHomologyZeroEquiv ℤ
  let a := e.symm 1
  have hc : cycleMap 0 a = a := by
    apply (pathConnectedSingularHomologyZeroEquiv ℤ (X := T)).injective
    rw [pathConnectedSingularHomologyZeroEquiv_apply,
      pathConnectedSingularHomologyZeroEquiv_apply, cycleMap, singularHomologyZeroAug_naturality]
  have h : mayerVietorisIn ℤ U V 0 (overlap 0 ℤ (a, -a)) = 0 := by
    apply (parts 0 ℤ).injective
    rw [matrix, hc, add_neg_cancel, neg_zero, map_zero]
    rfl
  obtain ⟨z, hz⟩ := (mayerVietoris_exact_left ℤ open_U open_V charts_cover 0 _).mp h
  intro ht
  rw [ht.out.elim z 0, map_zero] at hz
  have hp : (a, -a) = (0 : H 0 × H 0) :=
    (overlap 0 ℤ).injective (hz.symm.trans (map_zero _).symm)
  have ha : a = 0 := congrArg Prod.fst hp
  exact one_ne_zero (e.symm.injective (ha.trans (map_zero _).symm))

end TopologyByExample.CWFlat
