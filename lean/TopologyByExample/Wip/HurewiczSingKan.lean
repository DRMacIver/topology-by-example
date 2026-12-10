/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.AlgebraicTopology.SimplicialSet.KanComplex
public import Mathlib.AlgebraicTopology.SimplicialSet.TopAdj
public import Mathlib.Topology.LocallyFinite
public import Mathlib.Topology.Order.Lattice
public import TopologyByExample.Crosswalk.AssertDecl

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
  nonneg := fun i ↦ by simpa using h0 i
  total := by
    rw [Finsupp.sum_fintype _ _ (fun _ ↦ rfl)]
    simpa using h1

@[simp]
theorem mkPoint_weights (v : Fin m → ℝ) (h0 : ∀ i, 0 ≤ v i) (h1 : ∑ i, v i = 1) (i : Fin m) :
    (mkPoint v h0 h1).weights i = v i := by
  simp [mkPoint]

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
  simp [face, Finsupp.mapDomain_apply_of_injective Fin.succAbove_right_injective]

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
