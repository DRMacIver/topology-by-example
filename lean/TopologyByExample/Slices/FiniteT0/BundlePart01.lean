/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Finsupp.Pointwise
public import Mathlib.Analysis.Convex.GaugeRescale
public import Mathlib.Data.Nat.Bitwise
public import Mathlib.RepresentationTheory.Homological.GroupHomology.LowDegree
public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Spaces.CWCircleBase
public import TopologyByExample.Spaces.BouquetCore
public import TopologyByExample.Theorems.TinyBundle048
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Slices.FiniteT0.BundlePart01`

Consolidated from 17 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Slices.FiniteT0.Aspherical.Boundary
section _Consolidated_001

/-!
# Boundaries of singular simplices

This file describes the boundary-extension property used to construct a
coherent cone on singular simplices.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Convexity

namespace TopologyByExample

/-- The boundary of a standard simplex consists of the points with at least
one zero barycentric coordinate. -/
def simplexBoundary (n : ℕ) : Set (StdSimplex ℝ (Fin (n + 1))) :=
  { s | ∃ i, s.weights i = 0 }

/-- Continuous maps from the boundary extend over each positive-dimensional
standard simplex. -/
def SimplexBoundaryExtension (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ (n : ℕ) (f : C((simplexBoundary (n + 1) : Set _), X)),
    ∃ F : C(StdSimplex ℝ (Fin (n + 2)), X), F.restrict (simplexBoundary (n + 1)) = f

/-- A standard simplex has closed boundary. -/
theorem isClosed_simplexBoundary (n : ℕ) : IsClosed (simplexBoundary n) := by
  have heq : simplexBoundary n = ⋃ i : Fin (n + 1), {s : StdSimplex ℝ (Fin (n + 1)) |
      s.weights i = 0} := by ext s; simp only [simplexBoundary, mem_ofPred_eq, mem_iUnion]
  rw [heq]
  exact isClosed_iUnion_of_finite fun i ↦ isClosed_eq
    (StdSimplex.continuous_weights_apply ℝ i) continuous_const


private theorem single_mem_simplexBoundary_one (i : Fin 2) :
    (StdSimplex.single (R := ℝ) i) ∈ simplexBoundary 1 := by
  fin_cases i
  · exact ⟨1, Finsupp.single_eq_of_ne (by decide)⟩
  · exact ⟨0, Finsupp.single_eq_of_ne (by decide)⟩

private theorem eq_single_or_eq_single_of_mem_simplexBoundary_one
    {s : StdSimplex ℝ (Fin 2)} (hs : s ∈ simplexBoundary 1) :
    s = StdSimplex.single 0 ∨ s = StdSimplex.single 1 := by
  obtain ⟨i, hi⟩ := hs
  fin_cases i
  · right
    have h0 : s.weights 0 = 0 := hi
    have h1 : s.weights 1 = 1 := by simpa only [Fin.isValue, h0, zero_add] using s.total_fin_two
    ext1
    ext j
    fin_cases j
    · simpa only [Fin.zero_eta, Fin.isValue, StdSimplex.single, ne_eq, zero_ne_one,
        not_false_eq_true, Finsupp.single_eq_of_ne] using h0
    · simpa only [Fin.mk_one, Fin.isValue, StdSimplex.single, Finsupp.single_eq_same] using h1
  · left
    have h1 : s.weights 1 = 0 := hi
    have h0 : s.weights 0 = 1 := by simpa only [Fin.isValue, h1, add_zero] using s.total_fin_two
    ext1
    ext j
    fin_cases j
    · simpa only [Fin.zero_eta, Fin.isValue, StdSimplex.single, Finsupp.single_eq_same] using h0
    · simpa only [Fin.mk_one, Fin.isValue, StdSimplex.single, ne_eq, one_ne_zero,
        not_false_eq_true, Finsupp.single_eq_of_ne] using h1

/-- Every boundary map from the one-simplex to a path-connected space extends
over the simplex. -/
theorem exists_restrict_simplexBoundary_one {X : Type*} [TopologicalSpace X] [PathConnectedSpace X]
    (f : C((simplexBoundary 1 : Set _), X)) :
    ∃ F : C(StdSimplex ℝ (Fin 2), X), F.restrict (simplexBoundary 1) = f := by
  let v (i : Fin 2) : (simplexBoundary 1 : Set _) :=
    ⟨StdSimplex.single i, single_mem_simplexBoundary_one i⟩
  obtain ⟨p⟩ := PathConnectedSpace.joined (f (v 0)) (f (v 1))
  refine ⟨p.toContinuousMap.comp StdSimplex.homeomorphI.toContinuousMap, ?_⟩
  ext t
  rcases eq_single_or_eq_single_of_mem_simplexBoundary_one t.property with h | h
  · have ht : t = v 0 := Subtype.ext h
    rw [ht]
    change p (StdSimplex.homeomorphI (.single 0)) = f (v 0)
    rw [StdSimplex.homeomorphI_single_zero]
    exact p.source
  · have ht : t = v 1 := Subtype.ext h
    rw [ht]
    change p (StdSimplex.homeomorphI (.single 1)) = f (v 1)
    rw [StdSimplex.homeomorphI_single_one]
    exact p.target

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Slices.FiniteT0.Aspherical.Cone
section _Consolidated_002

/-!
# Coherent cones on singular simplices

Compatible maps on the faces of a simplex determine a map on its boundary.
The boundary-extension property gives a coherent choice of cone simplices.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Convexity Topology

namespace TopologyByExample

universe u

private abbrev Δ (n : ℕ) := StdSimplex ℝ (Fin (n + 1))

variable {X : Type u} [TopologicalSpace X]

private abbrev Simplex (X : Type u) [TopologicalSpace X] (n : ℕ) := C(Δ n, X)

private def face {n : ℕ} (s : Simplex X (n + 1)) (i : Fin (n + 2)) : Simplex X n :=
  s.comp (stdFaceMap i)

private theorem weights_face_ne {n : ℕ} (i : Fin (n + 2)) (t : Δ n) :
    (stdFaceMap i t).weights i = 0 := by
  change (StdSimplex.map i.succAbove t).weights i = _
  rw [StdSimplex.weights_map, Finsupp.mapDomain_apply]
  unfold Finsupp.sum
  apply Finset.sum_eq_zero
  intro a _
  exact Finsupp.single_eq_of_ne (Fin.succAbove_ne _ _).symm

private theorem weights_face_at {n : ℕ} (i : Fin (n + 2)) (t : Δ n) (j : Fin (n + 1)) :
    (stdFaceMap i t).weights (i.succAbove j) = t.weights j :=
  Finsupp.mapDomain_apply_of_injective Fin.succAbove_right_injective _ _

private def dropFace {n : ℕ} (i : Fin (n + 2)) (t : Δ (n + 1))
    (h : t.weights i = 0) : Δ n where
  weights := Finsupp.equivFunOnFinite.symm (fun j ↦ t.weights (i.succAbove j))
  nonneg j := by simp only [Finsupp.coe_zero, Pi.zero_apply,
      Finsupp.equivFunOnFinite_symm_apply_apply, StdSimplex.weights_nonneg]
  total := by
    rw [Finsupp.sum_fintype _ _ (by simp)]
    simp only [Finsupp.equivFunOnFinite_symm_apply_apply]
    have ht := t.total_of_fintype
    rwa [Fin.sum_univ_succAbove _ i, h, zero_add] at ht

private theorem weights_dropFace {n : ℕ} (i : Fin (n + 2)) (t : Δ (n + 1))
    (h : t.weights i = 0) (j : Fin (n + 1)) :
    (dropFace i t h).weights j = t.weights (i.succAbove j) :=
  Finsupp.equivFunOnFinite_symm_apply_apply _ _

private theorem face_dropFace {n : ℕ} (i : Fin (n + 2)) (t : Δ (n + 1))
    (h : t.weights i = 0) : stdFaceMap i (dropFace i t h) = t := by
  ext1
  ext j
  rcases Fin.eq_self_or_eq_succAbove i j with rfl | ⟨k, rfl⟩
  · rw [weights_face_ne, h]
  · rw [weights_face_at, weights_dropFace]

private theorem stdFaceMap_injective {n : ℕ} (i : Fin (n + 2)) :
    Function.Injective (stdFaceMap i) := by
  intro t v h
  ext1
  ext j
  simpa only [weights_face_at] using congrArg (fun x : Δ (n + 1) ↦ x.weights (i.succAbove j)) h

private theorem continuous_dropFace {n : ℕ} (i : Fin (n + 2)) :
    Continuous (fun t : {t : Δ (n + 1) // t.weights i = 0} ↦ dropFace i t.val t.property) := by
  rw [(StdSimplex.isEmbedding_toFun_comp_weights ℝ _).continuous_iff]
  apply continuous_pi
  intro j
  exact (StdSimplex.continuous_weights_apply ℝ (i.succAbove j)).comp continuous_subtypeVal

private theorem stdFaceMap_comp_swap {n : ℕ} (i : Fin (n + 3)) (j : Fin (n + 2)) :
    (stdFaceMap i).comp (stdFaceMap j) =
      (stdFaceMap (i.succAbove j)).comp (stdFaceMap (j.predAbove i)) := by
  ext1 t
  change (t.map j.succAbove).map i.succAbove =
    (t.map (j.predAbove i).succAbove).map (i.succAbove j).succAbove
  rw [← StdSimplex.map_comp, ← StdSimplex.map_comp]
  congr 1
  funext k
  exact (Fin.succAbove_succAbove_succAbove_predAbove i j k).symm

/-- Compatibility of a family of singular simplices on intersecting faces. -/
private def FaceCompatible {n : ℕ} (f : Fin (n + 2) → Simplex X n) : Prop :=
  ∀ i j t v, stdFaceMap i t = stdFaceMap j v → f i t = f j v

private theorem faceCompatible_zero (f : Fin 2 → Simplex X 0) : FaceCompatible f := by
  intro i j t v h
  by_cases hij : i = j
  · subst j
    rw [stdFaceMap_injective i h]
  · obtain ⟨k, rfl⟩ := Fin.exists_succAbove_eq hij
    have heq : v.weights k = 0 := (weights_face_at _ _ _).symm.trans
      ((congrArg (fun x : Δ 1 ↦ x.weights _) h).symm.trans (weights_face_ne _ _))
    have ht := v.total_of_fintype
    rw [Fin.sum_univ_one, Subsingleton.elim 0 k, heq] at ht
    exact (zero_ne_one ht).elim

private theorem faceCompatible_of_faces {n : ℕ} (f : Fin (n + 3) → Simplex X (n + 1))
    (h : ∀ i j, face (f i) j = face (f (i.succAbove j)) (j.predAbove i)) :
    FaceCompatible f := by
  intro i j t v heq
  by_cases hij : j = i
  · subst j
    rw [stdFaceMap_injective i heq]
  · obtain ⟨k, rfl⟩ := Fin.exists_succAbove_eq hij
    have hzero : t.weights k = 0 :=
      (weights_face_at _ _ _).symm.trans
        ((congrArg (fun x : Δ (n + 2) ↦ x.weights (i.succAbove k)) heq).trans
          (weights_face_ne _ _))
    let w := dropFace k t hzero
    have htw : stdFaceMap k w = t := face_dropFace _ _ _
    have hvw : stdFaceMap (k.predAbove i) w = v := by
      apply stdFaceMap_injective (i.succAbove k)
      calc
        stdFaceMap (i.succAbove k) (stdFaceMap (k.predAbove i) w) =
            stdFaceMap i (stdFaceMap k w) := by
              exact (DFunLike.congr_fun (stdFaceMap_comp_swap i k) w).symm
        _ = _ := by rw [htw]; exact heq
    exact (congrArg (f i) htw).symm.trans
      ((DFunLike.congr_fun (h i k) w).trans (congrArg (f (i.succAbove k)) hvw))

private theorem continuousOn_finset_iUnion_closed {Z : Type*} [TopologicalSpace Z]
    {ι : Type*} (s : Finset ι) {U : ι → Set Z} {f : Z → X}
    (hU : ∀ i ∈ s, IsClosed (U i)) (hf : ∀ i ∈ s, ContinuousOn f (U i)) :
    ContinuousOn f (⋃ i ∈ s, U i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty, continuousOn_empty]
  | insert i s hi ih =>
    rw [Finset.set_biUnion_insert]
    exact (hf _ (Finset.mem_insert_self _ _)).union_of_isClosed
      (ih (fun j hj ↦ hU _ (Finset.mem_insert_of_mem hj))
        (fun j hj ↦ hf _ (Finset.mem_insert_of_mem hj)))
      (hU _ (Finset.mem_insert_self _ _))
      (isClosed_biUnion_finset fun j hj ↦ hU _ (Finset.mem_insert_of_mem hj))

private def glueFaces {n : ℕ} (f : Fin (n + 2) → Simplex X n)
    (hf : FaceCompatible f) : C((simplexBoundary (n + 1) : Set _), X) := by
  classical
  let g (t : (simplexBoundary (n + 1) : Set _)) : X :=
    f t.property.choose (dropFace _ t.val t.property.choose_spec)
  have hg (i : Fin (n + 2)) (t : (simplexBoundary (n + 1) : Set _))
      (ht : t.val.weights i = 0) : g t = f i (dropFace i t.val ht) :=
    hf _ _ _ _ ((face_dropFace _ _ _).trans (face_dropFace _ _ _).symm)
  let S (i : Fin (n + 2)) : Set (simplexBoundary (n + 1)) := {t | t.val.weights i = 0}
  have hS (i : Fin (n + 2)) : IsClosed (S i) :=
    isClosed_eq ((StdSimplex.continuous_weights_apply ℝ i).comp continuous_subtypeVal)
      continuous_const
  have hc (i : Fin (n + 2)) : ContinuousOn g (S i) := by
    rw [continuousOn_iff_continuous_domRestrict]
    have he : Set.domRestrict (S i) g =
        (fun t : S i ↦ f i (dropFace i t.val.val t.property)) :=
      funext fun t ↦ hg i t.val t.property
    rw [he]
    exact (f i).continuous.comp (continuous_dropFace i |>.comp
      ((continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk (fun t : S i ↦ t.property)))
  refine ⟨g, continuousOn_univ.mp ?_⟩
  have hall : (⋃ i : Fin (n + 2), S i) = univ := by
    apply eq_univ_of_forall
    intro t
    exact mem_iUnion.mpr t.property
  rw [← hall]
  simpa using continuousOn_finset_iUnion_closed Finset.univ (fun i _ ↦ hS i) (fun i _ ↦ hc i)

private theorem glueFaces_apply {n : ℕ} (f : Fin (n + 2) → Simplex X n)
    (hf : FaceCompatible f) (i : Fin (n + 2)) (t : Δ n) :
    glueFaces f hf ⟨stdFaceMap i t, ⟨i, weights_face_ne i t⟩⟩ = f i t := by
  classical
  let z : (simplexBoundary (n + 1) : Set _) := ⟨stdFaceMap i t, ⟨i, weights_face_ne i t⟩⟩
  change f z.property.choose (dropFace _ z.val z.property.choose_spec) = f i t
  exact hf _ _ _ _ (face_dropFace _ _ _)

private theorem exists_filler (hX : SimplexBoundaryExtension X) {n : ℕ}
    (f : Fin (n + 2) → Simplex X n) (hf : FaceCompatible f) :
    ∃ F : Simplex X (n + 1), ∀ i, face F i = f i := by
  obtain ⟨F, hF⟩ := hX n (glueFaces f hf)
  refine ⟨F, fun i ↦ ContinuousMap.ext fun t ↦ ?_⟩
  exact (DFunLike.congr_fun hF ⟨stdFaceMap i t, ⟨i, weights_face_ne i t⟩⟩).trans
    (glueFaces_apply f hf i t)


private theorem face_swap {n : ℕ} (s : Simplex X (n + 2)) (i : Fin (n + 3))
    (j : Fin (n + 2)) :
    face (face s i) j = face (face s (i.succAbove j)) (j.predAbove i) := by
  simp only [face, ContinuousMap.comp_assoc, stdFaceMap_comp_swap i j]

private abbrev ConeMap (X : Type u) [TopologicalSpace X] (n : ℕ) :=
  Simplex X n → Simplex X (n + 1)

private def ConeSpec (x : X) (n : ℕ) (c : ConeMap X n) : Prop :=
  (∀ s, face (c s) 0 = s) ∧
    match n with
    | 0 => ∀ s, face (c s) (1 : Fin 2) = ContinuousMap.const _ x
    | k + 1 => ∃ old : ConeMap X k, ∀ s i, face (c s) i.succ = old (face s i)

private def ConeLevel (x : X) (n : ℕ) := {c : ConeMap X n // ConeSpec x n c}

private def zeroConeFaces (x : X) (s : Simplex X 0) : Fin 2 → Simplex X 0 :=
  Fin.cases s (fun _ ↦ ContinuousMap.const _ x)

private def makeConeZero (hX : SimplexBoundaryExtension X) (x : X) : ConeLevel x 0 :=
  ⟨fun s ↦ (exists_filler hX (zeroConeFaces x s) (faceCompatible_zero _)).choose,
    fun s ↦ (exists_filler hX (zeroConeFaces x s) (faceCompatible_zero _)).choose_spec 0,
    fun s ↦ (exists_filler hX (zeroConeFaces x s) (faceCompatible_zero _)).choose_spec 1⟩

private def succConeFaces {n : ℕ} (c : ConeMap X n) (s : Simplex X (n + 1)) :
    Fin (n + 3) → Simplex X (n + 1) :=
  Fin.cases s (fun i ↦ c (face s i))

private theorem succConeFaces_compatible {x : X} {n : ℕ} (c : ConeLevel x n)
    (s : Simplex X (n + 1)) : FaceCompatible (succConeFaces c.val s) := by
  apply faceCompatible_of_faces
  intro i j
  cases i using Fin.cases with
  | zero =>
    simpa only [succConeFaces, Fin.cases_zero, Fin.succAbove_zero, Fin.cases_succ,
      Fin.predAbove_right_zero] using (c.property.1 (face s j)).symm
  | succ i =>
    cases j using Fin.cases with
    | zero =>
      simpa only [succConeFaces, Fin.cases_succ, Fin.cases_zero, Fin.succ_succAbove_zero,
        Fin.predAbove_zero_succ] using c.property.1 (face s i)
    | succ j =>
      simp only [Fin.succ_succAbove_succ, Fin.succ_predAbove_succ, succConeFaces, Fin.cases_succ]
      cases n with
      | zero =>
        have hi : j.succ = (1 : Fin 2) := congrArg Fin.succ (Fin.eq_zero j)
        have hj : (j.predAbove i).succ = (1 : Fin 2) :=
          congrArg Fin.succ (Fin.eq_zero (j.predAbove i))
        rw [hi, hj, c.property.2, c.property.2]
      | succ n =>
        obtain ⟨old, hold⟩ := c.property.2
        rw [hold, hold, face_swap]

private def makeConeSucc (hX : SimplexBoundaryExtension X) {x : X} {n : ℕ}
    (c : ConeLevel x n) : ConeLevel x (n + 1) :=
  ⟨fun s ↦ (exists_filler hX (succConeFaces c.val s) (succConeFaces_compatible c s)).choose,
    fun s ↦ (exists_filler hX (succConeFaces c.val s) (succConeFaces_compatible c s)).choose_spec 0,
    ⟨c.val, fun s i ↦
      (exists_filler hX (succConeFaces c.val s) (succConeFaces_compatible c s)).choose_spec i.succ⟩⟩

private def coneLevel (hX : SimplexBoundaryExtension X) (x : X) : (n : ℕ) → ConeLevel x n
  | 0 => makeConeZero hX x
  | n + 1 => makeConeSucc hX (coneLevel hX x n)

private def cone (hX : SimplexBoundaryExtension X) (x : X) (n : ℕ) : ConeMap X n :=
  (coneLevel hX x n).val

private theorem cone_face_zero (hX : SimplexBoundaryExtension X) (x : X) (n : ℕ)
    (s : Simplex X n) : face (cone hX x n s) 0 = s :=
  (coneLevel hX x n).property.1 s

private theorem cone_face_succ (hX : SimplexBoundaryExtension X) (x : X) (n : ℕ)
    (s : Simplex X (n + 1)) (i : Fin (n + 2)) :
    face (cone hX x (n + 1) s) i.succ = cone hX x n (face s i) :=
  (exists_filler hX (succConeFaces (coneLevel hX x n).val s)
    (succConeFaces_compatible (coneLevel hX x n) s)).choose_spec i.succ

private def coneChain (R : Type) [CommRing R] (hX : SimplexBoundaryExtension X)
    (x : X) (n : ℕ) : ConcreteChain R X n →ₗ[R] ConcreteChain R X (n + 1) :=
  Finsupp.lmapDomain R R (cone hX x n)

/-- Positive-dimensional singular cycles bound when all boundary maps extend. -/
theorem concreteCycle_bounds_of_simplexBoundaryExtension (R : Type) [CommRing R]
    (hX : SimplexBoundaryExtension X) (x : X) (n : ℕ) (c : ConcreteChain R X (n + 1))
    (hc : concreteBoundary R X n c = 0) :
    ∃ b : ConcreteChain R X (n + 2), concreteBoundary R X (n + 1) b = c := by
  have hhomotopy : (concreteBoundary R X (n + 1)).comp (coneChain R hX x (n + 1)) +
      (coneChain R hX x n).comp (concreteBoundary R X n) = LinearMap.id := by
    apply Finsupp.lhom_ext'
    intro s
    apply LinearMap.ext
    intro r
    simp only [LinearMap.add_apply, LinearMap.comp_apply, Finsupp.lsingle_apply,
      coneChain, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single, concreteBoundary_single,
      map_sum, map_smul, LinearMap.id_apply]
    conv_lhs => arg 1; rw [Fin.sum_univ_succ]
    rw [Fin.val_zero, pow_zero, one_smul]
    change Finsupp.single (face (cone hX x (n + 1) s) 0) r +
      (∑ i : Fin (n + 2), (-1 : R) ^ (i.val + 1) •
        Finsupp.single (face (cone hX x (n + 1) s) i.succ) r) +
      (∑ i : Fin (n + 2), (-1 : R) ^ i.val • Finsupp.single (cone hX x n (face s i)) r) = _
    rw [cone_face_zero, add_assoc]
    simp only [cone_face_succ, pow_succ, mul_neg_one, neg_smul, Finset.sum_neg_distrib,
      neg_add_cancel, add_zero]
  refine ⟨coneChain R hX x _ c, ?_⟩
  have h := LinearMap.congr_fun hhomotopy c
  simpa only [LinearMap.add_apply, LinearMap.comp_apply, hc, map_zero, add_zero,
    LinearMap.id_apply] using h



/-- The augmentation of concrete singular chains sums the coefficients of a zero-chain. -/
def concreteAugmentation (R : Type) [CommRing R] (X : Type u) [TopologicalSpace X] :
    ConcreteChain R X 0 →ₗ[R] R :=
  Finsupp.lsum R (fun _ ↦ LinearMap.id)

@[simp]
theorem concreteAugmentation_single (R : Type) [CommRing R] (s : C(StdSimplex ℝ (Fin 1), X))
    (r : R) : concreteAugmentation R X (Finsupp.single s r) = r :=
  Finsupp.lsum_single _ _ _ _

/-- The concrete augmentation is a split surjection on a nonempty space. -/
theorem concreteAugmentation_surjective (R : Type) [CommRing R] (x : X) :
    Function.Surjective (concreteAugmentation R X) :=
  fun r ↦ ⟨Finsupp.single (ContinuousMap.const _ x) r, concreteAugmentation_single R _ _⟩

private theorem concreteAugmentation_comp_boundary (R : Type) [CommRing R] :
    (concreteAugmentation R X).comp (concreteBoundary R X 0) = 0 := by
  apply Finsupp.lhom_ext'
  intro s
  apply LinearMap.ext
  intro r
  have hmul : ∀ (a : Simplex X 0) (c : R),
      Finsupp.single a (1 : R) * Finsupp.single a c = Finsupp.single a c := fun a c ↦ by
    classical
    ext b
    by_cases h : a = b <;> simp [h]
  simp only [Nat.reduceAdd, LinearMap.coe_comp, Function.comp_apply, Finsupp.lsingle_apply,
      concreteBoundary_single, Finsupp.smul_single, smul_eq_mul, Finsupp.single_mul,
      Fin.sum_univ_two, Fin.isValue, Fin.coe_ofNat_eq_mod, Nat.zero_mod, pow_zero, hmul,
      Nat.mod_succ, pow_one, Finsupp.single_neg, neg_mul, map_add, concreteAugmentation_single,
      map_neg, add_neg_cancel, LinearMap.zero_comp, LinearMap.zero_apply]

private theorem cone_face_last (hX : SimplexBoundaryExtension X) (x : X) (s : Simplex X 0) :
    face (cone hX x 0 s) (1 : Fin 2) = ContinuousMap.const _ x :=
  (coneLevel hX x 0).property.2 s

/-- The concrete singular chain complex is exact at the augmentation when all
boundary maps extend. -/
theorem concreteBoundary_exact_augmentation (R : Type) [CommRing R]
    (hX : SimplexBoundaryExtension X) (x : X) :
    Function.Exact (concreteBoundary R X 0) (concreteAugmentation R X) := by
  have hhomotopy : (concreteBoundary R X 0).comp (coneChain R hX x 0) +
      (Finsupp.lsingle (ContinuousMap.const _ x)).comp (concreteAugmentation R X) =
        LinearMap.id := by
    apply Finsupp.lhom_ext'
    intro s
    apply LinearMap.ext
    intro r
    simp only [LinearMap.add_apply, LinearMap.comp_apply, Finsupp.lsingle_apply,
      coneChain, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single, concreteBoundary_single,
      concreteAugmentation_single, LinearMap.id_apply]
    change (∑ i : Fin 2, (-1 : R) ^ i.val • Finsupp.single (face (cone hX x 0 s) i) r) +
        Finsupp.single (ContinuousMap.const _ x) r = Finsupp.single s r
    rw [Fin.sum_univ_two, cone_face_zero, cone_face_last]
    simp only [Nat.reduceAdd, Fin.isValue, Fin.coe_ofNat_eq_mod, Nat.zero_mod, pow_zero, one_smul,
        Nat.mod_succ, pow_one, neg_smul, neg_add_cancel_right]
  intro c
  constructor
  · intro hc
    refine ⟨coneChain R hX x 0 c, ?_⟩
    simpa only [LinearMap.add_apply, LinearMap.comp_apply, hc, map_zero, add_zero,
      LinearMap.id_apply] using LinearMap.congr_fun hhomotopy c
  · rintro ⟨b, rfl⟩
    exact LinearMap.congr_fun (concreteAugmentation_comp_boundary (X := X) R) b

open CategoryTheory Limits in
/-- The boundary-extension property makes all positive singular homology groups zero. -/
theorem singularHomology_isZero_succ_of_simplexBoundaryExtension (R : Type) [CommRing R]
    (hX : SimplexBoundaryExtension X) (x : X) (n : ℕ) :
    IsZero (SingularHomology R X (n + 1)) := by
  apply (singularHomologyIsoConcrete R X (n + 1)).isZero_iff.mpr
  let K := concreteSingularChainComplex R X
  have hex : K.ExactAt (n + 1) := by
    rw [K.exactAt_iff' (n + 2) (n + 1) n (by simp) (by simp),
      ShortComplex.moduleCat_exact_iff]
    intro c hc
    change (K.d (n + 1) n) c = 0 at hc
    rw [concreteSingularChainComplex_d_succ] at hc
    obtain ⟨b, hb⟩ := concreteCycle_bounds_of_simplexBoundaryExtension R hX x n c hc
    refine ⟨b, ?_⟩
    change K.d (n + 2) (n + 1) b = c
    rwa [concreteSingularChainComplex_d_succ]
  exact hex.isZero_homology

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Slices.FiniteT0.Aspherical.CoveringAspherical
section _Consolidated_003

/-!
# Asphericity and covering maps

The relative homotopy lifting theorem gives the injectivity on positive-dimensional
cubical homotopy classes needed to pull asphericity back along a covering map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

universe u v

variable {E : Type u} {X : Type v} [TopologicalSpace E] [TopologicalSpace X] {p : E → X}

/-- A covering map is injective on positive-dimensional cubical homotopy classes.
For vanishing, only the injectivity part of the covering comparison is needed. -/
theorem subsingleton_homotopyGroup_of_isCoveringMap (hp : IsCoveringMap p)
    (e : E) (n : ℕ) (hn : 0 < n) (h : Subsingleton (HomotopyGroup.Pi n X (p e))) :
    Subsingleton (HomotopyGroup.Pi n E e) := by
  let P : C(E, X) := ⟨p, hp.continuous⟩
  constructor
  intro a b
  refine Quotient.inductionOn₂ a b fun f g ↦ ?_
  let f' : GenLoop (Fin n) X (p e) := ⟨P.comp f.val, fun t ht ↦ congrArg p (f.property t ht)⟩
  let g' : GenLoop (Fin n) X (p e) := ⟨P.comp g.val, fun t ht ↦ congrArg p (g.property t ht)⟩
  have heq : (Quotient.mk'' f' : HomotopyGroup.Pi n X (p e)) = Quotient.mk'' g' :=
    h.elim _ _
  have h' : GenLoop.Homotopic f' g' := Quotient.exact heq
  have h0 : (fun _ : Fin n ↦ (0 : unitInterval)) ∈ Cube.boundary (Fin n) :=
    ⟨⟨0, hn⟩, Or.inl rfl⟩
  apply Quotient.sound
  exact (hp.homotopicRel_iff_comp (S := Cube.boundary (Fin n))
    ⟨_, h0, (f.property _ h0).trans (g.property _ h0).symm⟩).mpr h'

/-- The total space of a covering map over an aspherical space is aspherical. -/
theorem asphericalSpace_of_isCoveringMap (hp : IsCoveringMap p) [AsphericalSpace X] :
    AsphericalSpace E where
  out e n hn :=
    subsingleton_homotopyGroup_of_isCoveringMap hp e n (by omega)
      (AsphericalSpace.out (p e) n hn)

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Slices.FiniteT0.Aspherical.CubeBoundary
section _Consolidated_004

/-!
# From cubical homotopy groups to boundary homotopies

The unit cube with its boundary collapsed is the one-point compactification of
its interior. The interior is a product of copies of the real line.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology
open scoped OnePoint unitInterval

namespace TopologyByExample

universe u v

namespace CubeBoundary

private def collapseFn {A : Type u} (V : Set A) (a : A) : OnePoint V := by
  classical
  exact if h : a ∈ V then (↑(⟨a, h⟩ : V) : OnePoint V) else ∞

private theorem collapseFn_mem {A : Type u} {V : Set A} {a : A} (h : a ∈ V) :
    collapseFn V a = (↑(⟨a, h⟩ : V) : OnePoint V) := by
  simp only [collapseFn, h, ↓reduceDIte]

private theorem collapseFn_notMem {A : Type u} {V : Set A} {a : A} (h : a ∉ V) :
    collapseFn V a = ∞ := by simp only [collapseFn, h, ↓reduceDIte]

/-- Collapse the complement of an open subset to the point at infinity. -/
def collapse {A : Type u} [TopologicalSpace A] [T2Space A]
    (V : Set A) (hV : IsOpen V) : C(A, OnePoint V) where
  toFun := collapseFn V
  continuous_toFun := by
    classical
    apply continuous_def.mpr
    intro S hS
    let T : Set V := ((↑) : V → OnePoint V) ⁻¹' S
    have hT : IsOpen T := (OnePoint.isOpen_def.mp hS).2
    by_cases hinf : ∞ ∈ S
    · have hcomp : IsCompact Tᶜ := (OnePoint.isOpen_def.mp hS).1 hinf
      have hpre : collapseFn V ⁻¹' S = (Subtype.val '' Tᶜ)ᶜ := by
        ext a
        by_cases ha : a ∈ V
        · rw [mem_preimage, collapseFn_mem ha, mem_compl_iff]
          constructor
          · rintro hs ⟨z, hz, hz'⟩
            exact hz (by subst a; exact hs)
          · intro hn
            by_contra h
            exact hn ⟨⟨a, ha⟩, h, rfl⟩
        · rw [mem_preimage, collapseFn_notMem ha]
          exact iff_of_true hinf (fun ⟨z, _, hz⟩ ↦ ha (hz ▸ z.property))
      rw [hpre]
      exact (hcomp.image continuous_subtypeVal).isClosed.isOpen_compl
    · have hpre : collapseFn V ⁻¹' S = Subtype.val '' T := by
        ext a
        by_cases ha : a ∈ V
        · rw [mem_preimage, collapseFn_mem ha]
          constructor
          · exact fun hs ↦ ⟨⟨a, ha⟩, hs, rfl⟩
          · rintro ⟨z, hz, rfl⟩
            exact hz
        · rw [mem_preimage, collapseFn_notMem ha]
          exact iff_of_false hinf (fun ⟨z, _, hz⟩ ↦ ha (hz ▸ z.property))
      rw [hpre]
      exact hV.isOpenEmbedding_subtypeVal.isOpenMap _ hT

/-- The open interior of the unit cube, given as the complement of its cubical boundary. -/
abbrev interiorCube (N : Type*) : Set (I^N) := (Cube.boundary N)ᶜ

private theorem mem_interiorCube {N : Type*} (t : I^N) :
    t ∈ interiorCube N ↔ ∀ i, 0 < (t i : ℝ) ∧ (t i : ℝ) < 1 := by
  change (¬ ∃ i, t i = 0 ∨ t i = 1) ↔ _
  push Not
  refine forall_congr' fun i ↦ and_congr ?_ ?_
  · rw [ne_eq, Subtype.ext_iff]
    change (t i : ℝ) ≠ 0 ↔ 0 < (t i : ℝ)
    exact ⟨fun h ↦ lt_of_le_of_ne (t i).property.1 h.symm, fun h ↦ h.ne'⟩
  · rw [ne_eq, Subtype.ext_iff]
    change (t i : ℝ) ≠ 1 ↔ (t i : ℝ) < 1
    exact ⟨fun h ↦ lt_of_le_of_ne (t i).property.2 h, fun h ↦ h.ne⟩

private theorem isOpen_interiorCube (N : Type*) [Finite N] : IsOpen (interiorCube N) := by
  have he : interiorCube N = ⋂ i, {x | 0 < (x i : ℝ) ∧ (x i : ℝ) < 1} := by
    ext t
    simpa only [mem_iInter, mem_ofPred_eq] using mem_interiorCube t
  rw [he]
  exact isOpen_iInter_of_finite fun i ↦ isOpen_Ioo.preimage
    (continuous_subtypeVal.comp (continuous_apply i))

/-- The interior of a cube is the product of the open unit intervals. -/
def interiorCubeHomeomorph (N : Type*) : interiorCube N ≃ₜ (N → Ioo (0 : ℝ) 1) where
  toFun t i := ⟨t.val i, (mem_interiorCube t.val).mp t.property i⟩
  invFun t := ⟨fun i ↦ ⟨t i, (t i).property.1.le, (t i).property.2.le⟩,
    (mem_interiorCube _).mpr (fun i ↦ (t i).property)⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_pi fun i ↦
    (continuous_subtypeVal.comp ((continuous_apply i).comp continuous_subtypeVal)).subtype_mk _
  continuous_invFun :=
    (continuous_pi fun i ↦ (continuous_subtypeVal.comp (continuous_apply i)).subtype_mk _)
      |>.subtype_mk _

/-- The open unit interval is homeomorphic to the real line. -/
def openIntervalHomeomorphReal : Ioo (0 : ℝ) 1 ≃ₜ ℝ := by
  have hp (x : Ioi (0 : ℝ)) : 0 < 1 + (x : ℝ) :=
    add_pos_of_pos_of_nonneg one_pos (show 0 < (x : ℝ) from x.property).le
  let e : Ioo (0 : ℝ) 1 ≃ₜ Ioi (0 : ℝ) :=
    { toFun := fun x ↦ ⟨(x : ℝ) / (1 - x), div_pos x.property.1 (sub_pos.mpr x.property.2)⟩
      invFun := fun x ↦ ⟨(x : ℝ) / (1 + x), div_pos x.property (hp x),
        (div_lt_one (hp x)).mpr (by linarith)⟩
      left_inv := fun x ↦ Subtype.ext (by
        have h : (x : ℝ) ≠ 1 := ne_of_lt x.property.2
        change ((x : ℝ) / (1 - x)) / (1 + (x : ℝ) / (1 - x)) = x
        field_simp
        ring)
      right_inv := fun x ↦ Subtype.ext (by
        have h := hp x
        change ((x : ℝ) / (1 + x)) / (1 - (x : ℝ) / (1 + x)) = x
        field_simp
        ring)
      continuous_toFun := (continuous_subtypeVal.div (continuous_const.sub continuous_subtypeVal)
        (fun x ↦ sub_ne_zero.mpr (ne_of_gt x.property.2))).subtype_mk _
      continuous_invFun := (continuous_subtypeVal.div (continuous_const.add continuous_subtypeVal)
        (fun x ↦ (hp x).ne')).subtype_mk _ }
  exact e.trans Real.expOrderIso.symm.toHomeomorph

private def coordinates (N : Type*) : interiorCube N ≃ₜ (N → ℝ) :=
  (interiorCubeHomeomorph N).trans (Homeomorph.piCongrRight fun _ ↦
    openIntervalHomeomorphReal)

/-- Collapsing the closed faces identifies the cube's interior with the ordinary
points of the one-point compactification of a real vector space. -/
def cubicalSphere (N : Type*) [Finite N] : C(I^N, OnePoint (N → ℝ)) :=
  (coordinates N).onePointCongr.toContinuousMap.comp (collapse _ (isOpen_interiorCube N))

/-- Boundary points map to the point at infinity. -/
theorem cubicalSphere_boundary (N : Type*) [Finite N] {t : I^N}
    (h : t ∈ Cube.boundary N) : cubicalSphere N t = ∞ := by
  change (coordinates N).onePointCongr (collapseFn (interiorCube N) t) = _
  rw [collapseFn_notMem (by simpa [interiorCube] using h)]
  rfl

/-- Nontrivial fibres of the cube quotient are contained in the boundary. -/
theorem eq_or_boundary_of_cubicalSphere_eq (N : Type*) [Finite N] {t s : I^N}
    (h : cubicalSphere N t = cubicalSphere N s) :
    t = s ∨ t ∈ Cube.boundary N ∧ s ∈ Cube.boundary N := by
  change (coordinates N).onePointCongr (collapseFn (interiorCube N) t) =
    (coordinates N).onePointCongr (collapseFn (interiorCube N) s) at h
  have he := (coordinates N).onePointCongr.injective h
  by_cases ht : t ∈ interiorCube N <;> by_cases hs : s ∈ interiorCube N
  · rw [collapseFn_mem ht, collapseFn_mem hs] at he
    exact Or.inl (congrArg Subtype.val (OnePoint.coe_injective he))
  · rw [collapseFn_mem ht, collapseFn_notMem hs] at he
    exact (OnePoint.coe_ne_infty _ he).elim
  · rw [collapseFn_notMem ht, collapseFn_mem hs] at he
    exact (OnePoint.coe_ne_infty _ he.symm).elim
  · exact Or.inr (by simpa [interiorCube] using And.intro ht hs)

/-- A positive-dimensional cube surjects onto the compactification. -/
theorem cubicalSphere_surjective (N : Type*) [Finite N] [Nonempty N] :
    Function.Surjective (cubicalSphere N) := by
  classical
  intro y
  let z := (coordinates N).onePointCongr.symm y
  suffices ∃ t, collapseFn (interiorCube N) t = z by
    obtain ⟨t, ht⟩ := this
    refine ⟨t, ?_⟩
    change (coordinates N).onePointCongr (collapseFn (interiorCube N) t) = y
    rw [ht, Homeomorph.apply_symm_apply]
  cases z with
  | infty =>
      refine ⟨fun _ ↦ 0, ?_⟩
      exact collapseFn_notMem (fun h ↦ h ⟨Classical.arbitrary N, Or.inl rfl⟩)
  | coe a => exact ⟨a.val, collapseFn_mem a.property⟩

/-- Vanishing of the corresponding cubical homotopy group makes every map
out of this one-point compactification null-homotopic. -/
theorem nullhomotopic_of_subsingleton {X : Type u} [TopologicalSpace X]
    {n : ℕ} (f : C(OnePoint (Fin (n + 1) → ℝ), X))
    (h : Subsingleton (HomotopyGroup.Pi (n + 1) X (f ∞))) :
    f.Homotopic (ContinuousMap.const _ (f ∞)) := by
  let N := Fin (n + 1)
  let q := cubicalSphere N
  let l : GenLoop N X (f ∞) := ⟨f.comp q, fun t ht ↦ by
    change f (q t) = f ∞
    rw [cubicalSphere_boundary N ht]⟩
  have hh : (Quotient.mk' l : HomotopyGroup N X (f ∞)) = Quotient.mk' GenLoop.const :=
    h.elim _ _
  obtain ⟨H⟩ := Quotient.exact' hh
  let Q : C(I × (I^N), I × OnePoint (N → ℝ)) :=
    ContinuousMap.fst.prodMk (q.comp ContinuousMap.snd)
  have hs : Function.Surjective Q := by
    rintro ⟨t, s⟩
    obtain ⟨x, hx⟩ := cubicalSphere_surjective N s
    exact ⟨(t, x), Prod.ext rfl hx⟩
  let hQ := IsQuotientMap.of_surjective_continuous hs Q.continuous
  have hfactor : Function.FactorsThrough H.toContinuousMap Q := by
    rintro ⟨t, x⟩ ⟨s, y⟩ he
    have hts : t = s := congrArg Prod.fst he
    subst s
    obtain rfl | ⟨hx, hy⟩ := eq_or_boundary_of_cubicalSphere_eq N (congrArg Prod.snd he)
    · rfl
    · exact (H.eq_fst _ hx).trans ((l.property _ hx).trans
        ((l.property _ hy).symm.trans (H.eq_fst _ hy).symm))
  let F := hQ.lift H.toContinuousMap hfactor
  have hF (t : I) (x : I^N) : F (t, q x) = H (t, x) :=
    DFunLike.congr_fun (hQ.lift_comp H.toContinuousMap hfactor) (t, x)
  refine ⟨⟨F, ?_, ?_⟩⟩
  · intro y
    obtain ⟨x, rfl⟩ := cubicalSphere_surjective N y
    exact (hF 0 x).trans (H.apply_zero x)
  · intro y
    obtain ⟨x, rfl⟩ := cubicalSphere_surjective N y
    exact (hF 1 x).trans (H.apply_one x)

end CubeBoundary

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Slices.FiniteT0.Aspherical.InflationHomology
section _Consolidated_005

/-!
# Rational homology ignores a finite direct factor

Inflating a rational representation of a group to its product with a finite
group preserves projectivity by averaging. Coinvariants of the inflated
representation agree with those of the original representation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open CategoryTheory CategoryTheory.Limits Representation

namespace TopologyByExample

universe u

variable {G F : Type u} [Group G] [Group F]

private theorem inflation_projective [Finite F] (P : Rep.{u} ℚ G) [Projective P] :
    Projective (Rep.res (MonoidHom.fst G F) P) where
  factors {E B} f e he := by
    classical
    let : Fintype F := Fintype.ofFinite F
    let ι : G →* G × F := MonoidHom.inl G F
    let E₀ := Rep.res ι E
    let B₀ := Rep.res ι B
    let e₀ : E₀ ⟶ B₀ := Rep.resMap ι e
    let f₀ : P ⟶ B₀ := Rep.ofHom ⟨f.hom.toLinearMap, fun g ↦ f.hom.isIntertwining' (g, 1)⟩
    let : Epi e₀ := (Rep.epi_iff_surjective e₀).2 ((Rep.epi_iff_surjective e).1 he)
    obtain ⟨l, hl⟩ := Projective.factors f₀ e₀
    have heval (x : P) : e.hom (l.hom x) = f.hom x := by
      exact DFunLike.congr_fun (congrArg (fun m : P ⟶ B₀ ↦ m.hom) hl) x
    have hlG (g : G) (x : P) : l.hom (P.ρ g x) = E.ρ (g, 1) (l.hom x) :=
      Rep.hom_comm_apply l g x
    let avg : P →ₗ[ℚ] E :=
      (Fintype.card F : ℚ)⁻¹ • ∑ a : F, (E.ρ (1, a)).comp l.hom.toLinearMap
    have havg (x : P) : avg x = (Fintype.card F : ℚ)⁻¹ • ∑ a : F, E.ρ (1, a) (l.hom x) := by
      simp only [LinearMap.smul_apply, LinearMap.sum_apply, LinearMap.coe_comp,
          IntertwiningMap.coe_toLinearMap, Function.comp_apply, avg]
    have hmix (a b : G × F) (y : E) : E.ρ a (E.ρ b y) = E.ρ (a * b) y := by
      rw [map_mul]
      rfl
    have havgρ (z : G × F) (x : P) : avg (P.ρ z.1 x) = E.ρ z (avg x) := by
      rw [havg, havg, map_smul, map_sum]
      congr 1
      simp only [hlG, hmix, Prod.mul_def, one_mul, mul_one]
      exact (Equiv.sum_comp (Equiv.mulLeft z.2) (fun a : F ↦ E.ρ (z.1, a) (l.hom x))).symm
    let L : Rep.res (MonoidHom.fst G F) P ⟶ E :=
      Rep.ofHom ⟨avg, fun g ↦ LinearMap.ext (havgρ g)⟩
    refine ⟨L, Rep.hom_ext (Representation.IntertwiningMap.ext ?_)⟩
    apply LinearMap.ext
    intro x
    change e.hom (avg x) = f.hom x
    rw [havg, map_smul, map_sum]
    have hf (a : F) : B.ρ (1, a) (f.hom x) = f.hom x := by
      have h := (Rep.hom_comm_apply f (1, a) x).symm
      change B.ρ (1, a) (f.hom x) = f.hom (P.ρ 1 x) at h
      simpa only [map_one, one_apply_eq_self] using h
    simp only [Rep.hom_comm_apply e, heval, hf,
      Finset.sum_const, Finset.card_univ, ← Nat.cast_smul_eq_nsmul ℚ,
      smul_smul]
    have hcard : (Fintype.card F : ℚ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
    rw [inv_mul_cancel₀ hcard, one_smul]

local instance inflation_preservesProjective [Finite F] :
    (Rep.resFunctor.{u} (k := ℚ) (MonoidHom.fst G F)).PreservesProjectiveObjects :=
  ⟨fun _h ↦ inflation_projective _⟩

/-- A rational projective resolution inflates across projection away from a finite direct factor. -/
def inflateRationalResolution [Finite F] {V : Type u} [AddCommGroup V] [Module ℚ V]
    (P : ProjectiveResolution (Rep.trivial ℚ G V)) :
    ProjectiveResolution (Rep.trivial ℚ (G × F) V) := by
  exact (Rep.resFunctor (MonoidHom.fst G F)).mapProjectiveResolution P

private def inflationCoinvariantsHom (P : Rep.{u} ℚ G) :
    (Rep.coinvariantsFunctor ℚ (G × F)).obj (Rep.res (MonoidHom.fst G F) P) ⟶
      (Rep.coinvariantsFunctor ℚ G).obj P :=
  ModuleCat.ofHom (Representation.Coinvariants.lift _
    (Representation.Coinvariants.mk P.ρ) fun g ↦
      LinearMap.ext fun x ↦ Representation.Coinvariants.mk_self_apply _ g.1 x)

private def inflationCoinvariantsInv (P : Rep.{u} ℚ G) :
    (Rep.coinvariantsFunctor ℚ G).obj P ⟶
      (Rep.coinvariantsFunctor ℚ (G × F)).obj (Rep.res (MonoidHom.fst G F) P) :=
  ModuleCat.ofHom (Representation.Coinvariants.lift _
    (Representation.Coinvariants.mk (Rep.res (MonoidHom.fst G F) P).ρ) fun g ↦
      LinearMap.ext fun x ↦ Representation.Coinvariants.mk_self_apply _ (g, 1) x)

private def inflationCoinvariantsIso (P : Rep.{u} ℚ G) :
    (Rep.coinvariantsFunctor ℚ (G × F)).obj (Rep.res (MonoidHom.fst G F) P) ≅
      (Rep.coinvariantsFunctor ℚ G).obj P where
  hom := inflationCoinvariantsHom P
  inv := inflationCoinvariantsInv P
  hom_inv_id := by
    apply Rep.coinvariantsFunctor_hom_ext
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    rfl
  inv_hom_id := by
    apply Rep.coinvariantsFunctor_hom_ext
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    rfl

/-- Taking coinvariants after inflation to a product gives the same functor as taking
coinvariants for the original group. -/
def inflationCoinvariantsNatIso :
    Rep.resFunctor (MonoidHom.fst G F) ⋙ Rep.coinvariantsFunctor ℚ (G × F) ≅
      Rep.coinvariantsFunctor ℚ G := by
  refine NatIso.ofComponents (fun P ↦ inflationCoinvariantsIso (F := F) P) (fun f ↦ ?_)
  apply Rep.coinvariantsFunctor_hom_ext
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  rfl

/-- The inflated rational resolution has the same coinvariant homology in each degree. -/
def inflateRationalResolutionHomologyIso [Finite F] {V : Type u}
    [AddCommGroup V] [Module ℚ V] (P : ProjectiveResolution (Rep.trivial ℚ G V)) (n : ℕ) :
    (((Rep.coinvariantsFunctor ℚ (G × F)).mapHomologicalComplex _).obj
      (inflateRationalResolution (F := F) P).complex).homology n ≅
      (((Rep.coinvariantsFunctor ℚ G).mapHomologicalComplex _).obj P.complex).homology n :=
  HomologicalComplex.homologyMapIso
    ((Functor.mapHomologicalComplexCompIso inflationCoinvariantsNatIso (ComplexShape.down ℕ)).app
      P.complex) n

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Slices.FiniteT0.Aspherical.PartialResolution
section _Consolidated_006

/-!
# Second homology and partial projective resolutions

A projective chain complex resolving an object in degrees zero and one can be
completed to a projective resolution by adjoining projective syzygies in degrees
three and higher. The resulting chain map induces an epimorphism on second
homology after applying an additive functor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open CategoryTheory CategoryTheory.Limits

namespace TopologyByExample

variable {C : Type*} [Category C] [Abelian C] [EnoughProjectives C]

set_option backward.isDefEq.respectTransparency false in
private def extendBySyzygy (S : ShortComplex C) :
    Σ' (X : C) (f : X ⟶ S.X₁), f ≫ S.f = 0 :=
  ⟨_, Projective.d S.f, by simp only [Projective.d, Category.assoc, kernel.condition, comp_zero]⟩

private def completedComplex (K : ChainComplex C ℕ) : ChainComplex C ℕ :=
  ChainComplex.mk (K.X 0) (K.X 1) (K.X 2) (K.d 1 0) (K.d 2 1) (K.d_comp_d 2 1 0)
    extendBySyzygy

set_option backward.isDefEq.respectTransparency false in
private theorem completedComplex_exact_tail (K : ChainComplex C ℕ) (n : ℕ) :
    (completedComplex K).ExactAt (n + 2) := by
  let L := completedComplex K
  rw [HomologicalComplex.exactAt_iff' _ (n + 3) (n + 2) (n + 1) (by simp) (by simp)]
  change (ShortComplex.mk _ _ (L.d_comp_d (n + 3) (n + 2) (n + 1))).Exact
  have hd : L.d (n + 3) (n + 2) =
      (ChainComplex.mkXIso _ _ _ _ _ (K.d_comp_d 2 1 0) extendBySyzygy n).hom ≫
        Projective.d (L.d (n + 2) (n + 1)) := ChainComplex.mk_d _ _ _ _ _ _ _ n
  let i := ChainComplex.mkXIso _ _ _ _ _ (K.d_comp_d 2 1 0) extendBySyzygy n
  let S := ShortComplex.mk _ _ (L.d_comp_d (n + 3) (n + 2) (n + 1))
  let T := ShortComplex.mk (Projective.d (L.d (n + 2) (n + 1))) (L.d (n + 2) (n + 1))
    (by simp only [Projective.d, Category.assoc, kernel.condition, comp_zero])
  have e : S ≅ T := ShortComplex.isoMk i (Iso.refl _) (Iso.refl _)
    (by simpa [S, T, i] using hd.symm) (by simp [S, T])
  exact (ShortComplex.exact_iff_of_iso e).2 (exact_d_f _)

set_option backward.isDefEq.respectTransparency false in
private def completedResolution {Z : C} (K : ChainComplex C ℕ)
    (proj : ∀ n, Projective (K.X n)) (aug : K.X 0 ⟶ Z)
    (comp : K.d 1 0 ≫ aug = 0) [Epi aug]
    (h0 : (ShortComplex.mk _ _ comp).Exact) (h1 : K.ExactAt 1) : ProjectiveResolution Z where
  complex := completedComplex K
  projective n := by
    obtain (_ | _ | _ | n) := n
    · exact proj 0
    · exact proj 1
    · exact proj 2
    · let i := ChainComplex.mkXIso _ _ _ _ _ (K.d_comp_d 2 1 0) extendBySyzygy n
      exact Projective.of_iso i.symm (by change Projective (Projective.syzygies _); infer_instance)
  π := (ChainComplex.toSingle₀Equiv _ _).symm
    ⟨aug, by
      rw [show (completedComplex K).d 1 0 = K.d 1 0 from ChainComplex.mk_d_1_0 ..]
      exact comp⟩
  quasiIso := ⟨fun n => by
    cases n with
    | zero =>
      rw [ChainComplex.quasiIsoAt₀_iff, ShortComplex.quasiIso_iff_of_zeros']
      · dsimp only [HomologicalComplex.shortComplexFunctor'_obj_X₁,
          HomologicalComplex.shortComplexFunctor'_obj_X₂, ChainComplex.single₀_obj_zero,
          HomologicalComplex.shortComplexFunctor'_obj_f,
          HomologicalComplex.shortComplexFunctor'_map_τ₂]
        refine (ShortComplex.exact_and_epi_g_iff_of_iso ?_).2 ⟨h0, inferInstance⟩
        exact ShortComplex.isoMk (Iso.refl _) (Iso.refl _) (Iso.refl _)
          (by simp [completedComplex]) (by simp)
      all_goals rfl
    | succ n =>
      rw [quasiIsoAt_iff_exactAt' _ _ (ChainComplex.exactAt_succ_single_obj _ _)]
      cases n with
      | zero =>
        rw [HomologicalComplex.exactAt_iff' _ 2 1 0 (by simp) (by simp)] at h1 ⊢
        have e : (completedComplex K).sc' 2 1 0 ≅ K.sc' 2 1 0 :=
          ShortComplex.isoMk (Iso.refl _) (Iso.refl _) (Iso.refl _)
            (by simp [HomologicalComplex.sc', HomologicalComplex.shortComplexFunctor',
              completedComplex]) (by simp [HomologicalComplex.sc',
                HomologicalComplex.shortComplexFunctor', completedComplex])
        exact (ShortComplex.exact_iff_of_iso e).2 h1
      | succ n => exact completedComplex_exact_tail K n⟩

private def completionMap {Z : C} (K : ChainComplex C ℕ)
    (proj : ∀ n, Projective (K.X n)) (aug : K.X 0 ⟶ Z)
    (comp : K.d 1 0 ≫ aug = 0) [Epi aug]
    (h0 : (ShortComplex.mk _ _ comp).Exact) (h1 : K.ExactAt 1) :
    K ⟶ completedComplex K := by
  classical
  refine ChainComplex.mkHom _ _ (𝟙 _) (𝟙 _) (by simp [completedComplex]) ?_
  intro n
  rintro ⟨g, g', w⟩
  let Q := completedResolution K proj aug comp h0 h1
  letI := proj (n + 2)
  have h := Q.exact_succ n
  have hz : (K.d (n + 2) (n + 1) ≫ g') ≫ Q.complex.d (n + 1) n = 0 := by
    change (K.d (n + 2) (n + 1) ≫ g') ≫ (completedComplex K).d (n + 1) n = 0
    rw [Category.assoc, w, ← Category.assoc, K.d_comp_d, zero_comp]
  let lifted : Σ' f : K.X (n + 2) ⟶ (completedComplex K).X (n + 2),
      f ≫ (completedComplex K).d (n + 2) (n + 1) = K.d (n + 2) (n + 1) ≫ g' :=
    ⟨h.liftFromProjective _ hz, h.liftFromProjective_comp _ hz⟩
  cases n with
  | zero =>
    exact if hg : g' = 𝟙 _ then ⟨𝟙 _, by simp [completedComplex, hg]⟩ else lifted
  | succ n => exact lifted

set_option backward.isDefEq.respectTransparency false in
/-- A partial resolution gives an epimorphism on second homology after applying an additive
functor, with target computed from any projective resolution. -/
theorem exists_epi_secondHomology_of_partial_resolution
    {D : Type*} [Category D] [Abelian D] (F : C ⥤ D) [F.Additive]
    {Z : C} (K : ChainComplex C ℕ) (proj : ∀ n, Projective (K.X n)) (aug : K.X 0 ⟶ Z)
    (comp : K.d 1 0 ≫ aug = 0) [Epi aug]
    (h0 : (ShortComplex.mk _ _ comp).Exact) (h1 : K.ExactAt 1) (P : ProjectiveResolution Z) :
    ∃ f : ((F.mapHomologicalComplex _).obj K).homology 2 ⟶
        ((F.mapHomologicalComplex _).obj P.complex).homology 2, Epi f := by
  let Q := completedResolution K proj aug comp h0 h1
  let m := completionMap K proj aug comp h0 h1
  let M := F.mapHomologicalComplex (ComplexShape.down ℕ)
  let φ := (HomologicalComplex.shortComplexFunctor D (ComplexShape.down ℕ) 2).map (M.map m)
  have hm₂ : m.f 2 = 𝟙 _ := by
    simp only [completionMap, ChainComplex.mkHom, Nat.reduceAdd, ChainComplex.mkHomAux,
        Nat.rec_zero, ↓reduceDIte, Category.comp_id, m]
  have h₂ : IsIso φ.τ₂ := by
    change IsIso (F.map (m.f 2))
    rw [hm₂, F.map_id]
    infer_instance
  have h₁ : Mono φ.τ₃ := by
    change Mono (F.map (m.f ((ComplexShape.down ℕ).next 2)))
    rw [show (ComplexShape.down ℕ).next 2 = 1 by simp]
    change Mono (F.map (𝟙 _))
    rw [F.map_id]
    infer_instance
  have := ShortComplex.isIso_cyclesMap_of_isIso_of_mono' φ h₂ h₁
  have : Epi (HomologicalComplex.homologyMap (M.map m) 2) :=
    ShortComplex.epi_homologyMap_of_epi_cyclesMap' φ inferInstance
  let e := (F.mapHomotopyEquiv (Q.homotopyEquiv P)).hom
  exact ⟨HomologicalComplex.homologyMap (M.map m) 2 ≫
    (isoOfQuasiIsoAt e 2).hom, inferInstance⟩

assert_standard_axioms exists_epi_secondHomology_of_partial_resolution

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Slices.FiniteT0.Aspherical.DeckHomology
section _Consolidated_007

/-!
# Group homology from an acyclic regular covering

The singular chains of the covering space form a projective resolution of the trivial
representation when the total space is acyclic. The base space has the coinvariant
chain complex of that resolution.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open CategoryTheory CategoryTheory.Limits Convexity Finsupp

universe u

namespace TopologyByExample

section Permutation

variable (R : Type) [CommRing R] (G : Type u) [Group G]
variable (S : Type u) [MulAction G S]

private def deckPermutation : Representation R G (S →₀ R) where
  toFun g := Finsupp.lmapDomain R R (g • ·)
  map_one' := by
    refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun r ↦ ?_
    simp only [one_smul, LinearMap.coe_comp, Function.comp_apply, lsingle_apply, lmapDomain_apply,
        mapDomain_single, FunLike.coe_one_eq_id, id_eq]
  map_mul' g h := by
    refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun r ↦ ?_
    simp only [mul_smul, LinearMap.coe_comp, Function.comp_apply, lsingle_apply, lmapDomain_apply,
        mapDomain_single, FunLike.coe_mul_eq_comp]

@[simp]
private theorem deckPermutation_single (g : G) (s : S) (r : R) :
    deckPermutation R G S g (Finsupp.single s r) = Finsupp.single (g • s) r :=
  Finsupp.mapDomain_single

variable {G S} {T : Type u} (q : S → T) (lift : T → S)
variable (h_lift : Function.RightInverse lift q)

private def basisMap (f : S → T) : (S →₀ R) →ₗ[R] (T →₀ R) :=
  Finsupp.lmapDomain R R f

private theorem basisMap_single (s : S) (r : R) :
    basisMap R q (Finsupp.single s r) = Finsupp.single (q s) r :=
  Finsupp.mapDomain_single

variable (h_invariant : ∀ (g : G) (s : S), q (g • s) = q s)

private def coinvariantBasisMap :
    (deckPermutation R G S).Coinvariants →ₗ[R] (T →₀ R) :=
  Representation.Coinvariants.lift (deckPermutation R G S) (basisMap R q) (fun g ↦ by
    refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun r ↦ ?_
    simp [basisMap_single, h_invariant])

variable (h_orbit : ∀ s : S, ∃ g : G, g • lift (q s) = s)

include h_lift h_orbit in
private theorem coinvariantBasisMap_bijective :
    Function.Bijective (coinvariantBasisMap R q h_invariant) := by
  let inv : (T →₀ R) →ₗ[R] (deckPermutation R G S).Coinvariants :=
    Representation.Coinvariants.mk _ ∘ₗ basisMap R lift
  have hleft : inv ∘ₗ coinvariantBasisMap R q h_invariant = LinearMap.id := by
    apply Representation.Coinvariants.hom_ext
    refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun r ↦ ?_
    obtain ⟨g, hg⟩ := h_orbit s
    change Representation.Coinvariants.mk _ (basisMap R lift
      ((coinvariantBasisMap R q h_invariant)
        (Representation.Coinvariants.mk _ (Finsupp.single s r)))) = _
    rw [coinvariantBasisMap, Representation.Coinvariants.lift_mk, basisMap_single, basisMap_single]
    change Representation.Coinvariants.mk _ (Finsupp.single (lift (q s)) r) =
      Representation.Coinvariants.mk _ (Finsupp.single s r)
    calc
      _ = Representation.Coinvariants.mk _ (deckPermutation R G S g
          (Finsupp.single (lift (q s)) r)) :=
        (Representation.Coinvariants.mk_self_apply _ _ _).symm
      _ = _ := by rw [deckPermutation_single, hg]
  have hright : coinvariantBasisMap R q h_invariant ∘ₗ inv = LinearMap.id := by
    refine Finsupp.lhom_ext' fun t ↦ LinearMap.ext fun r ↦ ?_
    simp only [coinvariantBasisMap, LinearMap.coe_comp, Function.comp_apply, lsingle_apply,
        basisMap_single, Representation.Coinvariants.lift_mk, h_lift t, LinearMap.id_comp, inv]
  exact ⟨(show Function.LeftInverse inv (coinvariantBasisMap R q h_invariant) from
    fun x ↦ LinearMap.congr_fun hleft x).injective,
    (show Function.RightInverse inv (coinvariantBasisMap R q h_invariant) from
    fun x ↦ LinearMap.congr_fun hright x).surjective⟩

variable (h_orbit_unique : ∀ s : S, ∃! g : G, g • lift (q s) = s)

include h_invariant h_orbit_unique in
private theorem deckPermutation_projective :
    Projective (Rep.of (deckPermutation R G S)) where
  factors {E X} f e _ := by
    classical
    choose pre hpre using (Rep.epi_iff_surjective e).1 inferInstance
    let g : S → G := fun s ↦ (h_orbit_unique s).choose
    have hg (s : S) : g s • lift (q s) = s := (h_orbit_unique s).choose_spec.1
    have hmul (a : G) (s : S) : g (a • s) = a * g s := by
      symm
      apply (h_orbit_unique (a • s)).choose_spec.2
      rw [mul_smul, h_invariant, hg]
    let x : T → E := fun t ↦ pre (f.hom (Finsupp.single (lift t) 1))
    let l : (S →₀ R) →ₗ[R] E :=
      Finsupp.lsum R fun s ↦ LinearMap.smulRight LinearMap.id (E.ρ (g s) (x (q s)))
    have hl (s : S) (r : R) : l (Finsupp.single s r) = r • E.ρ (g s) (x (q s)) := by
      simp only [coe_lsum, LinearMap.coe_smulRight, LinearMap.id_coe, id_eq, zero_smul,
          sum_single_index, l]
    let ff : Rep.of (deckPermutation R G S) ⟶ E := Rep.ofHom ⟨l, fun a ↦ by
      refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun r ↦ ?_
      simp [hl, hmul, h_invariant]⟩
    refine ⟨ff, Rep.hom_ext (Representation.IntertwiningMap.ext ?_)⟩
    change (e.hom.toLinearMap ∘ₗ l) = f.hom.toLinearMap
    refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun r ↦ ?_
    change e.hom (l (Finsupp.single s r)) = f.hom (Finsupp.single s r)
    rw [hl, map_smul, Rep.hom_comm_apply, hpre]
    rw [← Rep.hom_comm_apply f, deckPermutation_single, hg, ← map_smul,
      Finsupp.smul_single, smul_eq_mul, mul_one]

end Permutation

section Cover

variable {E X G : Type u} [TopologicalSpace E] [TopologicalSpace X]
variable [Group G] [MulAction G E] [ContinuousConstSMul G E] {p : E → X}
variable (hp : IsQuotientCoveringMap p G)

private abbrev DeckSimplex (X : Type u) [TopologicalSpace X] (n : ℕ) :=
  C(StdSimplex ℝ (Fin (n + 1)), X)

/-- The action on singular simplices is postcomposition with the deck action. -/
local instance deckSimplexAction (n : ℕ) : MulAction G (C(StdSimplex ℝ (Fin (n + 1)), E)) where
  smul g s := ⟨fun t ↦ g • s t, (continuous_const_smul g).comp s.continuous⟩
  one_smul s := ContinuousMap.ext fun t ↦ one_smul G (s t)
  mul_smul g h s := ContinuousMap.ext fun t ↦ mul_smul g h (s t)


private abbrev DeckDomain (n : ℕ) := StdSimplex ℝ (Fin (n + 1))

private def simplexCarrier (n : ℕ) : Set (Fin (n + 1) → ℝ) :=
  {f | (∀ i, 0 ≤ f i) ∧ ∑ i, f i = 1}

private def deckProject (n : ℕ) (s : DeckSimplex E n) : DeckSimplex X n :=
  (⟨p, hp.continuous⟩ : C(E, X)).comp s

private theorem deckProject_invariant (n : ℕ) (g : G) (s : DeckSimplex E n) :
    deckProject hp n (g • s) = deckProject hp n s :=
  ContinuousMap.ext fun _ ↦ hp.map_smul g

private def simplexHomeomorph (n : ℕ) :
    DeckDomain n ≃ₜ ↑(simplexCarrier n) := by
  classical
  let F (s : DeckDomain n) : simplexCarrier n :=
    ⟨s.weights, s.nonneg, by
      rw [← Finsupp.sum_fintype s.weights (fun _ r ↦ r) (fun _ ↦ rfl)]
      exact s.total⟩
  have hF : Function.Bijective F := by
    constructor
    · intro s t h
      apply StdSimplex.ext
      ext i
      exact congrArg (fun f : simplexCarrier n ↦ f.val i) h
    · rintro ⟨v, hv, hs⟩
      refine ⟨⟨Finsupp.equivFunOnFinite.symm v, fun i ↦ hv i, ?_⟩, rfl⟩
      simpa only [implies_true, sum_fintype, equivFunOnFinite_symm_apply_apply] using hs
  let e := Equiv.ofBijective F hF
  refine
    { toEquiv := e
      continuous_toFun := (StdSimplex.isEmbedding_toFun_comp_weights ℝ _).continuous.subtype_mk _
      continuous_invFun := ?_ }
  rw [(StdSimplex.isEmbedding_toFun_comp_weights ℝ _).continuous_iff]
  convert continuous_subtypeVal using 1
  ext s i
  exact congrArg (fun f : simplexCarrier n ↦ f.val i) (e.apply_symm_apply s)

private theorem simplexConvex (n : ℕ) : Convex ℝ (simplexCarrier n) := by
  intro x hx y hy a b ha hb hab
  refine ⟨fun i ↦ add_nonneg (mul_nonneg ha (hx.1 i)) (mul_nonneg hb (hy.1 i)), ?_⟩
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Finset.sum_add_distrib,
    ← Finset.mul_sum, hx.2, hy.2, mul_one, hab]

omit [ContinuousConstSMul G E] in
private theorem deckProject_lift (n : ℕ) (t : DeckSimplex X n) (a : DeckDomain n) (x : E)
    (hx : p x = t a) : ∃! s : DeckSimplex E n, s a = x ∧ deckProject hp n s = t := by
  let : ContractibleSpace (simplexCarrier n) :=
    (simplexConvex n).contractibleSpace ⟨_, ((simplexHomeomorph n) (StdSimplex.single 0)).property⟩
  let : ContractibleSpace (DeckDomain n) :=
    (simplexHomeomorph n).contractibleSpace_iff.mpr inferInstance
  let : LocallyPathConnectedSpace (simplexCarrier n) :=
    (simplexConvex n).locallyPathConnectedSpace _
  let : LocallyPathConnectedSpace (DeckDomain n) :=
    (simplexHomeomorph n).symm.locallyPathConnectedSpace
  have h := hp.isCoveringMap.existsUnique_continuousMap_lifts t a x hx
  obtain ⟨s, hs, hs_unique⟩ := h
  refine ⟨s, ⟨hs.1, ContinuousMap.ext (congrFun hs.2)⟩, fun r hr ↦ ?_⟩
  exact hs_unique r ⟨hr.1, congrArg DFunLike.coe hr.2⟩

omit [ContinuousConstSMul G E] in
private theorem deckProject_surjective (n : ℕ) : Function.Surjective (deckProject hp n) := by
  intro t
  let a : DeckDomain n := StdSimplex.single 0
  obtain ⟨x, hx⟩ := hp.surjective (t a)
  obtain ⟨s, hs, _⟩ := deckProject_lift hp n t a x hx
  exact ⟨s, hs.2⟩

private theorem deckProject_orbit (n : ℕ) (r s : DeckSimplex E n)
    (hrs : deckProject hp n r = deckProject hp n s) : ∃! g : G, g • r = s := by
  let a : DeckDomain n := StdSimplex.single 0
  let x : p ⁻¹' {p (r a)} := ⟨r a, rfl⟩
  let y : p ⁻¹' {p (r a)} := ⟨s a, (congrArg (fun f : DeckSimplex X n ↦ f a) hrs).symm⟩
  let g := hp.fiberEquivGroup x y
  have hg : g • r a = s a := hp.fiberEquivGroup_smul_self x
  refine ⟨g, ?_, fun h hh ↦ ?_⟩
  · have hv : p (s a) = deckProject hp n s a := rfl
    obtain ⟨u, _, hu⟩ := deckProject_lift hp n (deckProject hp n s) a (s a) hv
    exact (hu (g • r) ⟨hg, (deckProject_invariant hp n g r).trans hrs⟩).trans
      (hu s ⟨rfl, rfl⟩).symm
  · exact ((hp.fiberEquivGroup_eq_iff x y h).2
      (congrArg (fun f : DeckSimplex E n ↦ f a) hh).symm).symm


variable (R : Type) [CommRing R]

private abbrev deckRep (E : Type u) [TopologicalSpace E] [MulAction G E]
    [ContinuousConstSMul G E] (n : ℕ) :=
  Rep.of (deckPermutation R G (DeckSimplex E n))

private def deckBoundary (n : ℕ) : deckRep (G := G) R E (n + 1) ⟶ deckRep R E n :=
  Rep.ofHom ⟨concreteBoundary R E n, fun g ↦ by
    refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun r ↦ ?_
    change concreteBoundary R E n (deckPermutation R G _ g (Finsupp.single s r)) =
      deckPermutation R G _ g (concreteBoundary R E n (Finsupp.single s r))
    simp only [deckPermutation_single, concreteBoundary_single, map_sum, map_smul]
    rfl⟩

private abbrev deckComplex : ChainComplex (Rep.{u} R G) ℕ where
  X := deckRep R E
  d i j := if h : j + 1 = i then eqToHom (by rw [h]) ≫ deckBoundary R j else 0
  shape i j hij := by
    have hh : ¬(j + 1 = i) := fun h ↦ hij h
    simp only [hh, ↓reduceDIte]
  d_comp_d' i j k hij hjk := by
    change j + 1 = i at hij
    change k + 1 = j at hjk
    subst hij
    subst hjk
    simp only [↓reduceDIte, eqToHom_refl, Category.id_comp]
    exact Rep.hom_ext (Representation.IntertwiningMap.ext
      (concreteBoundary_comp_concreteBoundary R E k))

private theorem deckComplex_d_succ (n : ℕ) :
    (deckComplex (G := G) (E := E) R).d (n + 1) n = deckBoundary R n := by
  simp [deckComplex]

private def deckComplexForgetIso :
    ((forget₂ (Rep.{u} R G) (ModuleCat.{u} R)).mapHomologicalComplex _).obj
      (deckComplex (E := E) R) ≅ concreteSingularChainComplex R E :=
  HomologicalComplex.Hom.isoOfComponents (fun _ ↦ Iso.refl _) (fun i j h ↦ by
    change j + 1 = i at h
    subst i
    simp only [Iso.refl_hom, Category.id_comp, Category.comp_id]
    simp [deckComplex, deckBoundary, Functor.mapHomologicalComplex])

private def deckAug : deckRep (G := G) R E 0 ⟶ Rep.trivial R G (ULift.{u} R) :=
  Rep.ofHom ⟨Finsupp.lsum R (fun _ ↦ ULift.moduleEquiv.symm.toLinearMap), fun g ↦ by
    refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun r ↦ ?_
    change (Finsupp.lsum R (fun _ ↦ ULift.moduleEquiv.symm.toLinearMap))
      (deckPermutation R G _ g (Finsupp.single s r)) =
      (Finsupp.lsum R (fun _ ↦ ULift.moduleEquiv.symm.toLinearMap)) (Finsupp.single s r)
    simp only [deckPermutation_single, Finsupp.lsum_single]
  ⟩

private theorem deckAug_single (s : DeckSimplex E 0) (r : R) :
    (deckAug (G := G) R).hom (Finsupp.single s r) = ULift.up r := by
  change (Finsupp.lsum R (fun _ ↦ ULift.moduleEquiv.symm.toLinearMap)) (Finsupp.single s r) = _
  rw [Finsupp.lsum_single]
  rfl

private theorem deckAug_comp :
    (deckComplex (G := G) (E := E) R).d 1 0 ≫ deckAug R = 0 := by
    rw [deckComplex_d_succ]
    apply Rep.hom_ext
    apply Representation.IntertwiningMap.ext
    refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun r ↦ ?_
    change (deckAug (G := G) R).hom (concreteBoundary R E 0 (Finsupp.single s r)) = 0
    rw [concreteBoundary_single, Fin.sum_univ_two, map_add, map_smul, map_smul]
    rw [deckAug_single R (s.comp (stdFaceMap 0)) r,
      deckAug_single R (s.comp (stdFaceMap 1)) r]
    simp only [Nat.reduceAdd, Fin.isValue, Fin.coe_ofNat_eq_mod, Nat.zero_mod, pow_zero, one_smul,
        Nat.mod_succ, pow_one, neg_smul, add_neg_cancel]

private def deckToSingle : deckComplex (E := E) R ⟶
    (ChainComplex.single₀ (Rep.{u} R G)).obj (Rep.trivial R G (ULift.{u} R)) :=
  ((deckComplex (E := E) R).toSingle₀Equiv _).symm ⟨deckAug R, deckAug_comp R⟩

private theorem deckToSingle_f_zero :
    (deckToSingle (G := G) (E := E) R).f 0 = deckAug R :=
  ChainComplex.toSingle₀Equiv_symm_apply_f_zero _ _

private def deckCoinvariantIsoAt (n : ℕ) :
    (Rep.coinvariantsFunctor R G).obj (deckRep R E n) ≅
      (concreteSingularChainComplex R X).X n := by
  let q := deckProject hp n
  let l := (deckProject_surjective hp n).hasRightInverse.choose
  have hl : Function.RightInverse l q :=
    (deckProject_surjective hp n).hasRightInverse.choose_spec
  exact (LinearEquiv.ofBijective (coinvariantBasisMap R q (deckProject_invariant hp n))
    (coinvariantBasisMap_bijective R q l hl (deckProject_invariant hp n) fun s ↦
      (deckProject_orbit hp n (l (q s)) s (hl _)).exists)).toModuleIso

private theorem deckCoinvariantIsoAt_mk (n : ℕ) (s : DeckSimplex E n) (r : R) :
    (deckCoinvariantIsoAt hp R n).hom
      (Representation.Coinvariants.mk _ (Finsupp.single s r)) =
      Finsupp.single (deckProject hp n s) r := by
  change coinvariantBasisMap R _ (deckProject_invariant hp n)
    (Representation.Coinvariants.mk _ (Finsupp.single s r)) = _
  rw [coinvariantBasisMap, Representation.Coinvariants.lift_mk, basisMap_single]

private def deckCoinvariantComplexIso :
    ((Rep.coinvariantsFunctor R G).mapHomologicalComplex _).obj
      (deckComplex (E := E) R) ≅ concreteSingularChainComplex R X :=
  HomologicalComplex.Hom.isoOfComponents (deckCoinvariantIsoAt hp R) (fun i j h ↦ by
    change j + 1 = i at h
    subst i
    change (deckCoinvariantIsoAt hp R (j + 1)).hom ≫
        (concreteSingularChainComplex R X).d (j + 1) j =
      (Rep.coinvariantsFunctor R G).map ((deckComplex (E := E) R).d (j + 1) j) ≫
        (deckCoinvariantIsoAt hp R j).hom
    rw [deckComplex_d_succ, concreteSingularChainComplex_d_succ]
    apply ModuleCat.hom_ext
    apply Representation.Coinvariants.hom_ext
    refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun r ↦ ?_
    change concreteBoundary R X j ((deckCoinvariantIsoAt hp R (j + 1)).hom
        (Representation.Coinvariants.mk _ (Finsupp.single s r))) =
      (deckCoinvariantIsoAt hp R j).hom
        (Representation.Coinvariants.mk _ (concreteBoundary R E j (Finsupp.single s r)))
    rw [deckCoinvariantIsoAt_mk]
    simp only [concreteBoundary_single, map_sum, map_smul]
    refine Finset.sum_congr rfl fun i _ ↦ ?_
    congr 1
    rw [deckCoinvariantIsoAt_mk]
    rfl)


private theorem deckToSingle_quasiIsoAtZero [PathConnectedSpace E] [IsNoetherianRing R] :
    QuasiIsoAt (deckToSingle (G := G) (E := E) R) 0 := by
  let F := forget₂ (Rep.{u} R G) (ModuleCat.{u} R)
  let K := (F.mapHomologicalComplex (ComplexShape.down ℕ)).obj (deckComplex (E := E) R)
  let L := (ChainComplex.single₀ (ModuleCat.{u} R)).obj (ModuleCat.of R (ULift.{u} R))
  let e := HomologicalComplex.singleMapHomologicalComplex F (ComplexShape.down ℕ) 0
  let π : K ⟶ L := (F.mapHomologicalComplex _).map (deckToSingle (G := G) (E := E) R) ≫ e.hom.app _
  have hπ : QuasiIsoAt π 0 := by
    rw [quasiIsoAt_iff_isIso_homologyMap]
    let e₀ := HomologicalComplex.homologyMapIso (deckComplexForgetIso (G := G) (E := E) R) 0
    let h₀ : K.homology 0 ≃ₗ[R] ULift.{u} R :=
      e₀.toLinearEquiv.trans
        (((singularHomologyIsoConcrete R E 0).symm.toLinearEquiv.trans
          (pathConnectedSingularHomologyZeroEquiv R)).trans ULift.moduleEquiv.symm)
    let j := HomologicalComplex.singleObjHomologySelfIso (ComplexShape.down ℕ) 0
      (ModuleCat.of R (ULift.{u} R))
    have hs : Function.Surjective (HomologicalComplex.homologyMap π 0 ≫ j.hom) := by
      intro r
      obtain ⟨x⟩ := (inferInstance : Nonempty E)
      let s : DeckSimplex E 0 := ContinuousMap.const _ x
      refine ⟨K.homologyπ 0 ((ChainComplex.cycles₀Iso K).inv (Finsupp.single s r.down)), ?_⟩
      have hcomp : (ChainComplex.cycles₀Iso K).inv ≫ K.homologyπ 0 ≫
          HomologicalComplex.homologyMap π 0 ≫ j.hom = π.f 0 := by
        rw [HomologicalComplex.homologyπ_naturality_assoc,
          HomologicalComplex.homologyπ_singleObjHomologySelfIso_hom,
          HomologicalComplex.singleObjCyclesSelfIso_hom, HomologicalComplex.cyclesMap_i_assoc]
        simp only [ChainComplex.single₀ObjXSelf, Iso.refl_hom]
        rw [← Category.assoc, HomologicalComplex.iCyclesIso_inv_hom_id, Category.id_comp,
          Category.comp_id]
      change ((ChainComplex.cycles₀Iso K).inv ≫ K.homologyπ 0 ≫
          HomologicalComplex.homologyMap π 0 ≫ j.hom) (Finsupp.single s r.down) = r
      rw [hcomp]
      change (deckAug (G := G) R).hom (Finsupp.single s r.down) = r
      exact deckAug_single R s r.down
    let f : ULift.{u} R →ₗ[R] ULift.{u} R :=
      (HomologicalComplex.homologyMap π 0 ≫ j.hom).hom ∘ₗ h₀.symm.toLinearMap
    have hsurj : Function.Surjective f := hs.comp h₀.symm.surjective
    have hinj := IsNoetherian.injective_of_surjective_endomorphism f hsurj
    have hmono : Function.Injective (HomologicalComplex.homologyMap π 0 ≫ j.hom) := by
      intro a b hab
      apply h₀.injective
      apply hinj
      simpa [f] using hab
    have : IsIso (HomologicalComplex.homologyMap π 0 ≫ j.hom) :=
      (ConcreteCategory.isIso_iff_bijective _).2 ⟨hmono, hs⟩
    exact IsIso.of_isIso_comp_right (HomologicalComplex.homologyMap π 0) j.hom
  rw [← HomologicalComplex.quasiIsoAt_map_iff_of_preservesHomology _ F]
  exact quasiIsoAt_of_comp_right _ _ 0 (hφφ' := hπ)

private theorem deckToSingle_quasiIsoAtSucc (n : ℕ)
    (hE : IsZero (SingularHomology R E (n + 1))) :
    QuasiIsoAt (deckToSingle (G := G) (E := E) R) (n + 1) := by
  let F := forget₂ (Rep.{u} R G) (ModuleCat.{u} R)
  rw [← HomologicalComplex.quasiIsoAt_map_iff_of_preservesHomology _ F]
  rw [quasiIsoAt_iff_isIso_homologyMap]
  have hK := hE.of_iso
    (HomologicalComplex.homologyMapIso (deckComplexForgetIso (G := G) (E := E) R) (n + 1) ≪≫
      (singularHomologyIsoConcrete R E (n + 1)).symm)
  let e := HomologicalComplex.singleMapHomologicalComplex F (ComplexShape.down ℕ) 0
  let N := Rep.trivial R G (ULift.{u} R)
  have hL₀ := HomologicalComplex.isZero_single_obj_homology (ComplexShape.down ℕ) 0
    (F.obj N) (n + 1) (Nat.succ_ne_zero n)
  have hL := hL₀.of_iso (HomologicalComplex.homologyMapIso (e.app N) (n + 1))
  exact hK.isIso hL _

private theorem deckToSingle_quasiIso [PathConnectedSpace E] [IsNoetherianRing R]
    (hacyclic : ∀ n, IsZero (SingularHomology R E (n + 1))) :
    QuasiIso (deckToSingle (G := G) (E := E) R) :=
  ⟨fun | 0 => deckToSingle_quasiIsoAtZero R
       | n + 1 => deckToSingle_quasiIsoAtSucc R n (hacyclic n)⟩

include hp in
private theorem deckComplex_projective (n : ℕ) :
    Projective ((deckComplex (G := G) (E := E) R).X n) := by
  let l := (deckProject_surjective hp n).hasRightInverse.choose
  have hl : Function.RightInverse l (deckProject hp n) :=
    (deckProject_surjective hp n).hasRightInverse.choose_spec
  exact deckPermutation_projective R (deckProject hp n) l (deckProject_invariant hp n)
    fun s ↦ deckProject_orbit hp n (l (deckProject hp n s)) s (hl _)

/-- The acyclic total space gives a projective resolution of the trivial representation. -/
def deckResolution [PathConnectedSpace E] [IsNoetherianRing R]
    (hacyclic : ∀ n, IsZero (SingularHomology R E (n + 1))) :
    ProjectiveResolution (Rep.trivial R G (ULift.{u} R)) where
  complex := deckComplex R
  π := deckToSingle R
  quasiIso := deckToSingle_quasiIso R hacyclic
  projective := deckComplex_projective hp R

/-- The singular homology of a regular quotient of an acyclic space is the homology of the
coinvariants of any projective resolution of the trivial representation. -/
def singularHomologyIsoCoinvariantsOfCover [PathConnectedSpace E] [IsNoetherianRing R]
    (hacyclic : ∀ n, IsZero (SingularHomology R E (n + 1)))
    (P : ProjectiveResolution (Rep.trivial R G (ULift.{u} R))) (n : ℕ) :
    SingularHomology R X n ≅
      (((Rep.coinvariantsFunctor R G).mapHomologicalComplex _).obj P.complex).homology n :=
  singularHomologyIsoConcrete R X n ≪≫
    (HomologicalComplex.homologyMapIso (deckCoinvariantComplexIso hp R) n).symm ≪≫
    isoOfQuasiIsoAt ((Rep.coinvariantsFunctor R G).mapHomotopyEquiv
      ((deckResolution hp R hacyclic).homotopyEquiv P)).hom n

include hp in
/-- If the total space has zero first homology, the quotient's second homology maps onto
the second homology of the coinvariants of a projective resolution. -/
theorem exists_epi_secondHomologyCoinvariantsOfCover
    [PathConnectedSpace E] [IsNoetherianRing R] (hE : IsZero (SingularHomology R E 1))
    (P : ProjectiveResolution (Rep.trivial R G (ULift.{u} R))) :
    ∃ f : SingularHomology R X 2 ⟶
        (((Rep.coinvariantsFunctor R G).mapHomologicalComplex _).obj P.complex).homology 2,
      Epi f := by
  let K := deckComplex (G := G) (E := E) R
  let aug := deckAug (G := G) (E := E) R
  have comp : K.d 1 0 ≫ aug = 0 := deckAug_comp R
  have haug := deckToSingle_quasiIsoAtZero (G := G) (E := E) R
  rw [ChainComplex.quasiIsoAt₀_iff, ShortComplex.quasiIso_iff_of_zeros'] at haug
  · have h₀ : (ShortComplex.mk _ _ comp).Exact ∧ Epi aug := by
      simpa only [HomologicalComplex.shortComplexFunctor', deckToSingle_f_zero,
        ChainComplex.single₀ObjXSelf, K, aug] using haug
    have := h₀.2
    have hz : K.ExactAt 1 :=
      (quasiIsoAt_iff_exactAt' _ _ (ChainComplex.exactAt_succ_single_obj _ 0)).mp
        (deckToSingle_quasiIsoAtSucc R 0 hE)
    have : EnoughProjectives (Rep.{u} R G) :=
      Rep.equivalenceModuleMonoidAlgebra.enoughProjectives_iff.2
        ModuleCat.enoughProjectives.{u}
    obtain ⟨f, hf⟩ := exists_epi_secondHomology_of_partial_resolution
      (Rep.coinvariantsFunctor R G) K (deckComplex_projective hp R) aug comp h₀.1 hz P
    let e := singularHomologyIsoConcrete R X 2 ≪≫
      (HomologicalComplex.homologyMapIso (deckCoinvariantComplexIso hp R) 2).symm
    exact ⟨e.hom ≫ f, inferInstance⟩
  all_goals rfl

end Cover

/-- Reindexing the deck action along a group isomorphism gives a regular covering
with the new deck group. -/
theorem isQuotientCoveringMap_compMulEquiv {E X G H : Type*}
    [TopologicalSpace E] [TopologicalSpace X] [Group G] [Group H] [MulAction G E]
    {p : E → X} (hp : IsQuotientCoveringMap p G) (e : H ≃* G) :
    letI := MulAction.compHom E e.toMonoidHom
    IsQuotientCoveringMap p H := by
  let := MulAction.compHom E e.toMonoidHom
  refine ⟨hp.toIsQuotientMap, ⟨fun h ↦ hp.continuous_const_smul (e h)⟩, ?_, ?_⟩
  · intro x y
    rw [hp.apply_eq_iff_mem_orbit]
    constructor
    · rintro ⟨g, rfl⟩
      exact ⟨e.symm g, show e (e.symm g) • y = g • y by rw [e.apply_symm_apply]⟩
    · rintro ⟨h, rfl⟩
      exact ⟨e h, rfl⟩
  · intro x
    obtain ⟨U, hU, h⟩ := hp.disjoint x
    exact ⟨U, hU, fun g hg ↦ e.injective (by simpa only [map_one] using h (e g) hg)⟩

/-- Any two regular quotients of acyclic spaces with the same deck group have isomorphic
singular homology. -/
def singularHomologyIsoOfAcyclicRegularCovers {E X F Y G : Type u}
    [TopologicalSpace E] [TopologicalSpace X] [TopologicalSpace F] [TopologicalSpace Y]
    [Group G] [MulAction G E] [MulAction G F] [PathConnectedSpace E] [PathConnectedSpace F]
    {p : E → X} {q : F → Y} (hp : IsQuotientCoveringMap p G) (hq : IsQuotientCoveringMap q G)
    (R : Type) [CommRing R] [IsNoetherianRing R]
    (he : ∀ n, IsZero (SingularHomology R E (n + 1)))
    (hf : ∀ n, IsZero (SingularHomology R F (n + 1))) (n : ℕ) :
    SingularHomology R X n ≅ SingularHomology R Y n := by
  letI := hp.toContinuousConstSMul
  letI := hq.toContinuousConstSMul
  let P := deckResolution hq R hf
  exact singularHomologyIsoCoinvariantsOfCover hp R he P n ≪≫
    (HomologicalComplex.homologyMapIso (deckCoinvariantComplexIso hq R) n
      ≪≫ (singularHomologyIsoConcrete R Y n).symm)

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Slices.FiniteT0.Aspherical.BouquetRank
section _Consolidated_008

/-!
# The first rational Betti number of a bouquet

The Cayley tree is a contractible regular cover of the bouquet. Its quotient
comparison identifies rational homology with group homology of the free group.
In degree one the latter is the rationalization of the free abelianization.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.Limits MonoidalCategory TensorProduct

namespace TopologyByExample

universe u

/-- Singular homology of a regular quotient of an acyclic cover is group homology with
trivial coefficients. -/
def singularHomologyIsoGroupHomologyOfAcyclicRegularCover
    {E X G : Type} [TopologicalSpace E] [TopologicalSpace X]
    [Group G] [MulAction G E] [PathConnectedSpace E]
    {p : E → X} (hp : IsQuotientCoveringMap p G)
    (R : Type) [CommRing R] [IsNoetherianRing R]
    (he : ∀ n, IsZero (SingularHomology R E (n + 1))) (n : ℕ) :
    SingularHomology R X n ≅ groupHomology (Rep.trivial R G (ULift.{0} R)) n := by
  let _ := hp.toContinuousConstSMul
  let A : Rep.{0} R G := Rep.trivial R G (ULift.{0} R)
  let P := Rep.barResolution R G
  let e : (𝟙_ (Rep.{0} R G)) ≅ A :=
    (Rep.trivialFunctor R G).mapIso
      ((ULift.moduleEquiv : ULift.{0} R ≃ₗ[R] R).symm.toModuleIso)
  let P' : ProjectiveResolution A :=
    { complex := P.complex
      projective := P.projective
      π := P.π ≫ (ChainComplex.single₀ (Rep.{0} R G)).map e.hom
      quasiIso := by infer_instance }
  let F := Rep.coinvariantsFunctor R G
  let eUnit : ((Rep.coinvariantsTensor R G).obj (𝟙_ (Rep.{0} R G))) ≅ F :=
    NatIso.ofComponents (fun V ↦ F.mapIso (λ_ V)) (fun {V W} f ↦ by
      change F.map ((𝟙_ (Rep.{0} R G)) ◁ f) ≫ F.map (λ_ W).hom =
        F.map (λ_ V).hom ≫ F.map f
      rw [← F.map_comp, ← F.map_comp, leftUnitor_naturality])
  let eF : (Rep.coinvariantsTensor R G).obj A ≅ F :=
    (Rep.coinvariantsTensor R G).mapIso e.symm ≪≫ eUnit
  let eChain := (NatIso.mapHomologicalComplex eF (ComplexShape.down ℕ)).app P.complex
  exact singularHomologyIsoCoinvariantsOfCover hp R he P' n ≪≫
    (HomologicalComplex.homologyMapIso eChain n).symm ≪≫ (groupHomologyIso A n P).symm

namespace Bouquet

/-- First rational singular homology of a small bouquet is the free rational vector space
on the indexing type. -/
def singularHomologyOneRatEquivSmall (ι : Type) :
    SingularHomology ℚ (Bouquet ι) 1 ≃ₗ[ℚ] (ι →₀ ℚ) := by
  classical
  let _ := CayleyTree.contractibleSpace (ι := ι)
  let A : Rep.{0} ℚ (FreeGroup ι) := Rep.trivial ℚ (FreeGroup ι) (ULift.{0} ℚ)
  have hac (n : ℕ) : IsZero (SingularHomology ℚ (CayleyTree ι) (n + 1)) :=
    ModuleCat.isZero_iff_subsingleton.mpr (contractible_singularHomology_subsingleton ℚ (by omega))
  let eTop : SingularHomology ℚ (Bouquet ι) 1 ≅ groupHomology A 1 :=
    singularHomologyIsoGroupHomologyOfAcyclicRegularCover CayleyTree.isQuotientCoveringMap_proj
      ℚ hac 1
  let eAb : Additive (Group.Abelianization (FreeGroup ι)) ≃ₗ[ℤ] (ι →₀ ℤ) :=
    (MulEquiv.toAdditive (freeGroupAbelianizationEquiv ι)).toIntLinearEquiv
  let eTensor : (Additive (Group.Abelianization (FreeGroup ι))) ⊗[ℤ] A ≃ₗ[ℤ] (ι →₀ ℚ) :=
    TensorProduct.congr eAb (ULift.moduleEquiv : ULift.{0} ℚ ≃ₗ[ℤ] ℚ) ≪≫ₗ
      TensorProduct.finsuppScalarLeft ℤ ℚ ι
  let eAdd := eTop.toLinearEquiv.toAddEquiv.trans
    ((groupHomology.H1AddEquivOfIsTrivial A).trans eTensor.toAddEquiv)
  exact { eAdd with map_smul' := eAdd.toAddMonoidHom.toRatLinearMap.map_smul }

/-- First rational singular homology of a finite bouquet is the free rational vector space
on the indexing type, in any universe. -/
def singularHomologyOneRatEquiv (ι : Type u) [Finite ι] :
    SingularHomology ℚ (Bouquet ι) 1 ≃ₗ[ℚ] (ι →₀ ℚ) := by
  let _ := Fintype.ofFinite ι
  let e := Fintype.equivFin ι
  exact (Homeomorph.singularHomologyEquiv ℚ (CWComplexes.bouquetCongr e) 1).trans
    ((singularHomologyOneRatEquivSmall _).trans (Finsupp.domLCongr e.symm))

/-- A finite bouquet has one independent rational first homology class per petal. -/
theorem finrank_singularHomologyOneRat (ι : Type u) [Finite ι] :
    Module.finrank ℚ (SingularHomology ℚ (Bouquet ι) 1) = Nat.card ι := by
  let _ := Fintype.ofFinite ι
  rw [(singularHomologyOneRatEquiv ι).finrank_eq, Module.finrank_finsupp_self,
    Nat.card_eq_fintype_card]

end Bouquet

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Slices.FiniteT0.Aspherical.SphereExtension
section _Consolidated_009

/-!
# Extending maps on unit spheres

The cone on a unit sphere is its closed unit ball. A null-homotopy is
constant on the fibre over the centre and descends along the cone map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Metric Topology
open scoped OnePoint unitInterval

namespace TopologyByExample

namespace SphereExtension

variable {E X : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace X]

/-- Inclusion of the unit sphere into the closed unit ball. -/
@[expose] def inclusion : C(sphere (0 : E) 1, closedBall (0 : E) 1) :=
  ⟨Set.inclusion sphere_subset_closedBall, (continuous_inclusion sphere_subset_closedBall)⟩

omit [NormedSpace ℝ E] in
private theorem norm_ball (x : closedBall (0 : E) 1) : ‖(x : E)‖ ≤ 1 := by
  rw [← dist_zero_right]
  exact x.property

omit [NormedSpace ℝ E] in
private theorem norm_sphere (x : sphere (0 : E) 1) : ‖(x : E)‖ = 1 := by
  exact mem_sphere_zero_iff_norm.mp x.property

private def cone : C(I × sphere (0 : E) 1, closedBall (0 : E) 1) where
  toFun p := ⟨(1 - (p.1 : ℝ)) • (p.2 : E), by
    have ht : (0 : ℝ) ≤ p.1 := p.1.property.1
    rw [mem_closedBall, dist_zero_right, norm_smul, Real.norm_eq_abs,
      abs_of_nonneg (sub_nonneg.mpr p.1.property.2), norm_sphere, mul_one]
    linarith⟩
  continuous_toFun := by
    apply Continuous.subtype_mk
    fun_prop

private theorem cone_surjective (h : Nonempty (sphere (0 : E) 1)) :
    Function.Surjective (cone (E := E)) := by
  intro x
  by_cases hx : (x : E) = 0
  · obtain ⟨z⟩ := h
    refine ⟨(1, z), Subtype.ext ?_⟩
    simp only [cone, ContinuousMap.coe_mk, Icc.coe_one, sub_self, zero_smul, hx]
  · let t : I := ⟨1 - ‖(x : E)‖, sub_nonneg.mpr (norm_ball x), sub_le_self _ (norm_nonneg _)⟩
    let z : sphere (0 : E) 1 := ⟨‖(x : E)‖⁻¹ • (x : E), by
      rw [mem_sphere, dist_zero_right, norm_smul, Real.norm_eq_abs,
        abs_of_nonneg (inv_nonneg.mpr (norm_nonneg _)), inv_mul_cancel₀ (norm_ne_zero_iff.mpr hx)]⟩
    refine ⟨(t, z), Subtype.ext ?_⟩
    change (1 - (1 - ‖(x : E)‖)) • (‖(x : E)‖⁻¹ • (x : E)) = _
    rw [sub_sub_cancel, smul_smul, mul_inv_cancel₀ (norm_ne_zero_iff.mpr hx), one_smul]

private theorem cone_eq_of_homotopy {f : C(sphere (0 : E) 1, X)} {x : X}
    (H : f.Homotopy (ContinuousMap.const _ x)) :
    Function.FactorsThrough H.toContinuousMap (cone (E := E)) := by
  rintro ⟨t, z⟩ ⟨s, w⟩ he
  have hval : (1 - (t : ℝ)) • (z : E) = (1 - (s : ℝ)) • (w : E) :=
    congrArg Subtype.val he
  have hn := congrArg norm hval
  simp only [norm_smul, Real.norm_eq_abs, abs_of_nonneg (sub_nonneg.mpr t.property.2),
    abs_of_nonneg (sub_nonneg.mpr s.property.2), norm_sphere, mul_one] at hn
  have hts : t = s := Subtype.ext (by linarith)
  subst s
  by_cases ht : t = 1
  · subst t
    exact (H.apply_one z).trans (H.apply_one w).symm
  · have hd : 1 - (t : ℝ) ≠ 0 := sub_ne_zero.mpr (fun h ↦ ht (Subtype.ext h.symm))
    have hzw : z = w := Subtype.ext
      ((smul_right_injective E hd) hval)
    subst w
    rfl

/-- A null-homotopic map of a unit sphere extends to its closed ball. -/
theorem exists_extension_of_nullhomotopic [ProperSpace E]
    (hs : Nonempty (sphere (0 : E) 1)) (f : C(sphere (0 : E) 1, X))
    (x : X) (h : f.Homotopic (ContinuousMap.const _ x)) :
    ∃ F : C(closedBall (0 : E) 1, X), F.comp inclusion = f := by
  obtain ⟨H⟩ := h
  let : CompactSpace (sphere (0 : E) 1) := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)
  let hq := IsQuotientMap.of_surjective_continuous (cone_surjective hs) cone.continuous
  let F := hq.lift H.toContinuousMap (cone_eq_of_homotopy H)
  refine ⟨F, ?_⟩
  ext z
  have hz : cone (0, z) = inclusion z := Subtype.ext (by simp [cone, inclusion])
  change F (inclusion z) = f z
  rw [← hz]
  exact (DFunLike.congr_fun (hq.lift_comp H.toContinuousMap (cone_eq_of_homotopy H)) (0, z)).trans
    (H.apply_zero z)

/-- Vanishing of the matching homotopy group supplies extensions on Euclidean
unit spheres of positive dimension. -/
theorem exists_extension {n : ℕ}
    (f : C(sphere (0 : EuclideanSpace ℝ (Fin (n + 2))) 1, X))
    (h : ∀ x : X, Subsingleton (HomotopyGroup.Pi (n + 1) X x)) :
    ∃ F : C(closedBall (0 : EuclideanSpace ℝ (Fin (n + 2))) 1, X), F.comp inclusion = f := by
  let e : OnePoint (Fin (n + 1) → ℝ) ≃ₜ sphere (0 : EuclideanSpace ℝ (Fin (n + 2))) 1 :=
    onePointEquivSphereOfFinrankEq (by simp)
  let g := f.comp e.toContinuousMap
  have hg := CubeBoundary.nullhomotopic_of_subsingleton g (h (g ∞))
  have hf : f.Homotopic (ContinuousMap.const _ (g ∞)) := by
    obtain ⟨H⟩ := hg
    exact ⟨(H.compContinuousMap e.symm.toContinuousMap).cast
      (by ext z; simp [g]) (by ext z; rfl)⟩
  exact exists_extension_of_nullhomotopic ⟨e ∞⟩ f (g ∞) hf

end SphereExtension

end TopologyByExample

end

end _Consolidated_009

-- Source: TopologyByExample.Slices.FiniteT0.Aspherical.SimplexGeometry
section _Consolidated_010

/-!
# A standard simplex and its boundary as a ball and sphere

Omit the first barycentric coordinate to obtain a full-dimensional convex set.
The ambient homeomorphism for bounded convex bodies sends this set and its
frontier to the closed ball and sphere.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Metric Topology Convexity
open scoped BigOperators

namespace TopologyByExample

namespace SimplexGeometry

private abbrev E (n : ℕ) := EuclideanSpace ℝ (Fin (n + 1))

private def total (n : ℕ) (p : E n) : ℝ := ∑ i, p i

private theorem continuous_total (n : ℕ) : Continuous (total n) :=
  continuous_finsetSum _ fun _ _ ↦ PiLp.continuous_apply _ _ _

private def chartSet (n : ℕ) : Set (E n) := {p | (∀ i, 0 ≤ p i) ∧ total n p ≤ 1}

private def chartPositive (n : ℕ) : Set (E n) := {p | (∀ i, 0 < p i) ∧ total n p < 1}

private def tail (n : ℕ) (s : StdSimplex ℝ (Fin (n + 2))) : E n :=
  WithLp.toLp 2 (fun i ↦ s.weights i.succ)

private theorem continuous_tail (n : ℕ) : Continuous (tail n) :=
  (PiLp.continuous_toLp 2 _).comp (continuous_pi fun i ↦
    StdSimplex.continuous_weights_apply ℝ i.succ)

private theorem total_tail (n : ℕ) (s : StdSimplex ℝ (Fin (n + 2))) :
    total n (tail n s) = 1 - s.weights 0 := by
  have hs := s.total_of_fintype
  rw [Fin.sum_univ_succ] at hs
  change (∑ i : Fin (n + 1), s.weights i.succ) = _
  linarith

private def omitted (n : ℕ) (p : E n) : Fin (n + 2) → ℝ :=
  Fin.cases (1 - total n p) fun i ↦ p i

private theorem sum_omitted (n : ℕ) (p : E n) : ∑ i, omitted n p i = 1 := by
  rw [Fin.sum_univ_succ]
  change 1 - total n p + total n p = 1
  ring

private def ofChart (n : ℕ) (p : chartSet n) : StdSimplex ℝ (Fin (n + 2)) where
  weights := Finsupp.equivFunOnFinite.symm (omitted n p)
  nonneg i := by
    change 0 ≤ omitted n p i
    refine Fin.cases ?_ (fun j ↦ ?_) i
    · exact sub_nonneg.mpr p.property.2
    · exact p.property.1 j
  total := by
    simpa only [implies_true, Finsupp.sum_fintype,
        Finsupp.equivFunOnFinite_symm_apply_apply] using sum_omitted n p

private theorem ofChart_weights (n : ℕ) (p : chartSet n) (i : Fin (n + 2)) :
    (ofChart n p).weights i = omitted n p i := rfl

private def chart (n : ℕ) : StdSimplex ℝ (Fin (n + 2)) ≃ₜ chartSet n where
  toFun := fun s ↦ ⟨tail n s, fun i ↦ s.weights_nonneg i.succ, by
    rw [total_tail]
    exact sub_le_self _ (s.weights_nonneg 0)⟩
  invFun := ofChart n
  left_inv s := by
    apply StdSimplex.ext
    ext i
    rw [ofChart_weights]
    refine Fin.cases ?_ (fun j ↦ ?_) i
    · change 1 - total n (tail n s) = s.weights 0
      rw [total_tail, sub_sub_cancel]
    · rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_tail n).subtype_mk _
  continuous_invFun := by
    rw [(StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin (n + 2))).continuous_iff]
    apply continuous_pi
    intro i
    change Continuous (fun p : chartSet n ↦ omitted n p i)
    refine Fin.cases ?_ (fun j ↦ ?_) i
    · exact continuous_const.sub ((continuous_total n).comp continuous_subtypeVal)
    · exact (PiLp.continuous_apply _ _ _).comp continuous_subtypeVal

private theorem chartSet_closed (n : ℕ) : IsClosed (chartSet n) := by
  have he : chartSet n = (⋂ i, {p : E n | 0 ≤ p i}) ∩ {p : E n | total n p ≤ 1} := by
    ext p
    simp only [chartSet, mem_ofPred_eq, mem_inter_iff, mem_iInter]
  rw [he]
  exact (isClosed_iInter fun i ↦ isClosed_le continuous_const
    (PiLp.continuous_apply _ _ i)).inter (isClosed_le (continuous_total n) continuous_const)

private theorem chartPositive_open (n : ℕ) : IsOpen (chartPositive n) := by
  have he : chartPositive n = (⋂ i, {p : E n | 0 < p i}) ∩ {p : E n | total n p < 1} := by
    ext p
    simp only [chartPositive, mem_ofPred_eq, mem_inter_iff, mem_iInter]
  rw [he]
  exact (isOpen_iInter_of_finite fun i ↦ isOpen_lt continuous_const
    (PiLp.continuous_apply _ _ i)).inter (isOpen_lt (continuous_total n) continuous_const)

private theorem chartSet_convex (n : ℕ) : Convex ℝ (chartSet n) := by
  intro p hp q hq a b ha hb hab
  refine ⟨fun i ↦ add_nonneg (mul_nonneg ha (hp.1 i)) (mul_nonneg hb (hq.1 i)), ?_⟩
  change (∑ i, (a * p i + b * q i)) ≤ 1
  rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum]
  calc
    a * total n p + b * total n q ≤ a * 1 + b * 1 :=
      add_le_add (mul_le_mul_of_nonneg_left hp.2 ha) (mul_le_mul_of_nonneg_left hq.2 hb)
    _ = 1 := by simpa only [mul_one] using hab

private theorem chartSet_isBounded (n : ℕ) : Bornology.IsBounded (chartSet n) := by
  have hr : range (fun s ↦ ((chart n) s : E n)) = chartSet n := by
    change range (Subtype.val ∘ chart n) = _
    rw [range_comp, (chart n).surjective.range_eq, image_univ, Subtype.range_coe]
  rw [← hr]
  exact (isCompact_range (continuous_subtypeVal.comp (chart n).continuous)).isBounded

private theorem chartPositive_nonempty (n : ℕ) : (chartPositive n).Nonempty := by
  let c : ℝ := (n + 2 : ℝ)⁻¹
  refine ⟨WithLp.toLp 2 (fun _ ↦ c), fun _ ↦ by positivity, ?_⟩
  change (∑ _ : Fin (n + 1), c) < 1
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  dsimp only [c]
  push_cast
  rw [← div_eq_mul_inv, div_lt_one (by positivity)]
  linarith

private theorem pts_gt_zero_near_zero {U : Set ℝ} (hU : IsOpen U) (h0 : 0 ∈ U) :
    ∃ e ∈ U, 0 < e := by
  have hcl : (0 : ℝ) ∈ closure (Ioi 0) := by rw [closure_Ioi]; exact le_rfl
  obtain ⟨e, heU, he⟩ := mem_closure_iff.mp hcl U hU h0
  exact ⟨e, heU, he⟩

private theorem adjoint_interior (n : ℕ) : interior (chartSet n) = chartPositive n := by
  have hsubset : chartPositive n ⊆ chartSet n :=
    fun _ hp ↦ ⟨fun i ↦ (hp.1 i).le, hp.2.le⟩
  apply Subset.antisymm ?_ ((chartPositive_open n).subset_interior_iff.mpr hsubset)
  intro p hp
  have h0 : p ∈ chartSet n := interior_subset hp
  have localTest {dir : E n} :
      ∃ ε : ℝ, p + ε • dir ∈ chartSet n ∧ 0 < ε := by
    let l : ℝ → E n := fun ε ↦ p + ε • dir
    have hl : Continuous l := by dsimp [l]; fun_prop
    obtain ⟨ε, hε, hpos⟩ := pts_gt_zero_near_zero (isOpen_interior.preimage hl)
      (by change p + (0 : ℝ) • dir ∈ interior (chartSet n); simpa using hp)
    exact ⟨ε, interior_subset hε, hpos⟩
  refine ⟨fun i ↦ ?_, ?_⟩
  · by_contra! hi
    let dir : E n := -EuclideanSpace.single i 1
    obtain ⟨ε, hε, hpos⟩ := localTest (dir := dir)
    have hb := hε.1 i
    change 0 ≤ p i + ε * (-EuclideanSpace.single i 1 : E n) i at hb
    simp only [EuclideanSpace.single, PiLp.neg_apply, PiLp.single_eq_same, mul_neg, mul_one,
        le_add_neg_iff_add_le, zero_add] at hb
    linarith
  · by_contra! hh
    let dir : E n := EuclideanSpace.single 0 1
    obtain ⟨ε, hε, hpos⟩ := localTest (dir := dir)
    have hb := hε.2
    change ∑ i, (p i + ε * dir i) ≤ 1 at hb
    have hd : ∑ i, dir i = 1 := by simp only [EuclideanSpace.single, PiLp.single_apply,
        Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte, dir]
    rw [Finset.sum_add_distrib, ← Finset.mul_sum, hd, mul_one] at hb
    exact (not_lt_of_ge hb) (by change 1 ≤ ∑ i, p i at hh; linarith)

private theorem chart_boundary_iff (n : ℕ) (s : StdSimplex ℝ (Fin (n + 2))) :
    s ∈ simplexBoundary (n + 1) ↔ ((chart n s : chartSet n) : E n) ∈ frontier (chartSet n) := by
  rw [frontier, (chartSet_closed n).closure_eq, adjoint_interior]
  have hs := (chart n s).property
  rw [mem_sdiff, and_iff_right hs]
  change (∃ i, s.weights i = 0) ↔ ¬ ((∀ i : Fin (n + 1), 0 < s.weights i.succ) ∧
    total n (tail n s) < 1)
  rw [total_tail]
  constructor
  · rintro ⟨i, hi⟩ ⟨ht, hs⟩
    refine Fin.cases ?_ (fun j ↦ ?_) i hi
    · intro hz
      linarith
    · intro hz
      exact (ht j).ne' hz
  · contrapose!
    intro hh
    exact ⟨fun i ↦ lt_of_le_of_ne (s.weights_nonneg i.succ) (hh i.succ).symm,
      by have := lt_of_le_of_ne (s.weights_nonneg 0) (hh 0).symm; linarith⟩

/-- A simplex is homeomorphic to the closed unit ball in its dimension, with
the homeomorphism sending the boundary to the unit sphere. -/
theorem exists_ball_homeomorph (n : ℕ) :
    ∃ e : StdSimplex ℝ (Fin (n + 2)) ≃ₜ closedBall (0 : EuclideanSpace ℝ (Fin (n + 1))) 1,
      ∀ s, s ∈ simplexBoundary (n + 1) ↔ (e s).val ∈ sphere 0 1 := by
  obtain ⟨h, _, hball, hsphere⟩ :=
    exists_homeomorph_image_interior_closure_frontier_eq_unitBall (chartSet_convex n)
      (by rw [adjoint_interior]; exact chartPositive_nonempty n) (chartSet_isBounded n)
  rw [(chartSet_closed n).closure_eq] at hball
  let e := (chart n).trans
    (h.sets (s := chartSet n) (t := closedBall 0 1)
      (by rw [← hball, preimage_image_eq _ h.injective]))
  refine ⟨e, fun s ↦ (chart_boundary_iff n s).trans ?_⟩
  change _ ↔ h ((chart n s : chartSet n) : E n) ∈ sphere 0 1
  rw [← hsphere, h.injective.mem_set_image]

/-- Asphericity and simple connectivity let every map on a positive-dimensional
simplex boundary extend across its simplex. -/
theorem simplexBoundaryExtension_of_subsingleton_homotopyGroup {X : Type*} [TopologicalSpace X]
    [PathConnectedSpace X] (h : ∀ (x : X) (n : ℕ), 0 < n → Subsingleton (HomotopyGroup.Pi n X x)) :
    SimplexBoundaryExtension X := by
  rintro (_ | n) f
  · exact exists_restrict_simplexBoundary_one f
  · obtain ⟨e, he⟩ := exists_ball_homeomorph (n + 1)
    let inc := SphereExtension.inclusion (E := E (n + 1))
    let b : simplexBoundary (n + 2) ≃ₜ sphere (0 : E (n + 1)) 1 :=
      { toFun := fun s ↦ ⟨(e s.val).val, (he s.val).mp s.property⟩
        invFun := fun z ↦ ⟨e.symm (inc z), (he _).mpr (by
          rw [e.apply_symm_apply]
          exact z.property)⟩
        left_inv := fun s ↦ Subtype.ext (by
          change e.symm ⟨(e s.val).val, _⟩ = s.val
          exact e.symm_apply_apply _)
        right_inv := fun z ↦ Subtype.ext (by
          change (e (e.symm (inc z))).val = z.val
          rw [e.apply_symm_apply]
          rfl)
        continuous_toFun :=
          (continuous_subtypeVal.comp (e.continuous.comp continuous_subtypeVal)).subtype_mk _
        continuous_invFun := (e.symm.continuous.comp inc.continuous).subtype_mk _ }
    obtain ⟨F, hF⟩ := SphereExtension.exists_extension (f.comp b.symm.toContinuousMap)
      (fun x ↦ h x (n + 1) (Nat.succ_pos _))
    refine ⟨F.comp e.toContinuousMap, ?_⟩
    ext s
    have hEq : inc (b s) = e s.val := rfl
    have hh := DFunLike.congr_fun hF (b s)
    change F (inc (b s)) = f (b.symm (b s)) at hh
    change F (e s.val) = f s
    simpa only [hEq, b.symm_apply_apply] using hh

end SimplexGeometry

end TopologyByExample

end

end _Consolidated_010

-- Source: TopologyByExample.Slices.FiniteT0.AsphericalFree
section _Consolidated_011

/-!
# Homology of aspherical spaces with free fundamental groups

The graph comparison is an explicit literature input. McCord's weak comparison
with the order complex and uniqueness of CW models of a (K(G,1)) identify
the homology on each component with that of a bouquet of circles. This file
checks the implications of that comparison for torsion and Euler characteristic.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

universe u

open Topology TopologicalSpace

namespace TopologyByExample.FinitePoset

/-- Homological comparison to a graph for finite aspherical spaces with free fundamental groups.
The rank statement uses the finite free basis of the fundamental group of a connected component. -/
def AsphericalFreeComparison : Prop :=
  ∀ (X : Type u) [TopologicalSpace X] [Finite X] [T0Space X],
    AsphericalSpace X → ∀ (free : ∀ x : X, IsFreeGroup (FundamentalGroup X x)),
      (∀ n, Module.Free ℤ (SingularHomology ℤ X n)) ∧
      (∀ n, 2 ≤ n →
        Subsingleton (SingularHomology ℤ X n) ∧ Subsingleton (SingularHomology ℚ X n)) ∧
      (PreconnectedSpace X → ∀ x : X,
        let : IsFreeGroup (FundamentalGroup X x) := free x
        Finite (IsFreeGroup.Generators (FundamentalGroup X x)) ∧
          Module.finrank ℚ (SingularHomology ℚ X 1) =
            Nat.card (IsFreeGroup.Generators (FundamentalGroup X x)))

/-- Freeness of integral homology excludes torsion in the aspherical free case. -/
theorem torsionFreeHomology_of_aspherical_free (comparison : AsphericalFreeComparison.{u})
    {X : Type u} [TopologicalSpace X] [Finite X] [T0Space X]
    (ha : AsphericalSpace X) (free : ∀ x : X, IsFreeGroup (FundamentalGroup X x)) :
    TorsionFreeHomologySpace X := by
  refine ⟨fun n x k hk hx ↦ ?_⟩
  let : Module.Free ℤ (SingularHomology ℤ X n) := (comparison X ha free).1 n
  let e := (Module.Free.chooseBasis ℤ (SingularHomology ℤ X n)).repr
  have hz : k • e x = 0 := by rw [← map_nsmul, hx, map_zero]
  apply e.injective
  rw [map_zero]
  refine Finsupp.ext fun i ↦ ?_
  have hi : k • e x i = 0 := by simpa only [Finsupp.smul_apply, Finsupp.zero_apply] using
    (congrArg (fun v ↦ v i) hz)
  simpa only [Finsupp.zero_apply] using (smul_eq_zero.mp hi).resolve_left hk

private theorem finrank_one_gt_one_of_nonabelian (comparison : AsphericalFreeComparison.{u})
    {X : Type u} [TopologicalSpace X] [Finite X] [T0Space X]
    (ha : AsphericalSpace X) (free : ∀ x : X, IsFreeGroup (FundamentalGroup X x))
    (hc : PreconnectedSpace X) (hn : ¬ AbelianFundamentalGroupSpace X) :
    1 < Module.finrank ℚ (SingularHomology ℚ X 1) := by
  by_contra! hb
  apply hn
  constructor
  intro x a b
  let : IsFreeGroup (FundamentalGroup X x) := free x
  obtain ⟨hfin, hrank⟩ := (comparison X ha free).2.2 hc x
  let : Finite (IsFreeGroup.Generators (FundamentalGroup X x)) := hfin
  let : Subsingleton (IsFreeGroup.Generators (FundamentalGroup X x)) :=
    Finite.card_le_one_iff_subsingleton.mp (hrank ▸ hb)
  let e := (IsFreeGroup.mulEquiv (FundamentalGroup X x)).symm
  let : IsMulCommutative (FreeGroup (IsFreeGroup.Generators (FundamentalGroup X x))) :=
    FreeGroup.isMulCommutative_iff_subsingleton.mpr inferInstance
  apply e.injective
  simpa only [map_mul] using mul_comm' (e a) (e b)

/-- A connected space in the graph comparison with nonabelian fundamental group has nonzero
Euler characteristic, since its first Betti number is at least two. -/
theorem not_eulerZero_of_aspherical_free_nonabelian (comparison : AsphericalFreeComparison.{u})
    {X : Type u} [TopologicalSpace X] [Finite X] [T0Space X]
    (ha : AsphericalSpace X) (free : ∀ x : X, IsFreeGroup (FundamentalGroup X x))
    (hc : PreconnectedSpace X) (hn : ¬ AbelianFundamentalGroupSpace X) :
    ¬ EulerCharacteristicZeroSpace X := by
  classical
  have hb := finrank_one_gt_one_of_nonabelian comparison ha free hc hn
  have hne : Nonempty X := by
    by_contra h
    have : IsEmpty X := not_nonempty_iff.mp h
    exact hn ⟨fun x ↦ isEmptyElim x⟩
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  let : PathPreconnectedSpace X := FiniteT0.pathPreconnectedSpace_iff_preconnectedSpace.mpr hc
  let : Nonempty X := hne
  let : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  have h0 : Module.finrank ℚ (SingularHomology ℚ X 0) = 1 :=
    (CWComplexes.pathConnectedSingularHomologyZeroEquiv (X := X) ℚ).finrank_eq.trans
      (Module.finrank_self ℚ)
  rintro ⟨N, hvan, _, hsum⟩
  have hN : 2 ≤ N := by
    by_contra! h
    have : Subsingleton (SingularHomology ℚ X 1) := hvan 1 (by omega)
    have hz : Module.finrank ℚ (SingularHomology ℚ X 1) = 0 :=
      Module.finrank_zero_of_subsingleton
    omega
  have hsmall : (∑ n ∈ Finset.range 2,
      (-1 : ℤ) ^ n * (Module.finrank ℚ (SingularHomology ℚ X n) : ℤ)) = 0 := by
    rw [← hsum]
    apply Finset.sum_subset (Finset.range_mono hN)
    intro i _ hi
    have : Subsingleton (SingularHomology ℚ X i) :=
      ((comparison X ha free).2.1 i (by simp only [Finset.mem_range] at hi; omega)).2
    simp only [Int.reduceNeg, Module.finrank_zero_of_subsingleton, CharP.cast_eq_zero, mul_zero]
  rw [Finset.sum_range_succ, Finset.sum_range_succ] at hsmall
  simp only [Finset.range_zero, Int.reduceNeg, Finset.sum_empty, pow_zero, h0, Nat.cast_one,
      mul_one, zero_add, pow_one, neg_mul, one_mul] at hsmall
  omega

/-- A simply connected aspherical space has the homology of a point, by the graph comparison
with trivial free fundamental group. -/
theorem acyclic_of_simplyConnected_aspherical (comparison : AsphericalFreeComparison.{u})
    {X : Type u} [TopologicalSpace X] [Finite X] [T0Space X] [SimplyConnectedSpace X]
    (ha : AsphericalSpace X) : AcyclicSpace X := by
  have free (x : X) : IsFreeGroup (FundamentalGroup X x) := by
    let : Unique (FreeGroup Empty) := uniqueOfSubsingleton 1
    let : Unique (FundamentalGroup X x) := uniqueOfSubsingleton 1
    exact IsFreeGroup.ofMulEquiv (MulEquiv.ofUnique : FreeGroup Empty ≃* FundamentalGroup X x)
  refine ⟨inferInstance, fun n hn ↦ ?_⟩
  by_cases heq : n = 1
  · subst n
    exact (simplyConnected_trivialFirstHomology (X := X)).out
  · exact ((comparison X ha free).2.1 n (by omega)).1

end TopologyByExample.FinitePoset

end

end _Consolidated_011

-- Source: TopologyByExample.Slices.FiniteT0.BeatDefs
section _Consolidated_012

/-!
# Beat points of finite posets

A point `x` of a partial order is a *down beat point* if the points strictly below `x` have a
greatest element, and an *up beat point* if the points strictly above `x` have a least element.
Removing a beat point from a finite space does not change its homotopy type, and a finite space
without beat points is a *minimal finite space* (or *core*), in the terminology of Stong.

Besides the absolute notions on a partial order, this file defines the same notions relative to
a finset `s` of an ambient partial order, which is the form used by dismantling certificates:
`IsBeatPointIn s x` says that `x ∈ s` is a beat point of the subposet `s`.

## Main definitions

* `TopologyByExample.FinitePoset.IsDownBeatPoint`, `IsUpBeatPoint`, `IsBeatPoint`.
* `TopologyByExample.FinitePoset.IsDownBeatPointIn`, `IsUpBeatPointIn`, `IsBeatPointIn`: the
  relative notions for a finset of an ambient partial order.
* `TopologyByExample.FinitePoset.HasNoBeatPointIn`: the finset is beat-point free.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

variable {α : Type*} [PartialOrder α]

/-- `x` is a down beat point: the points strictly below `x` have a greatest element `y`. -/
def IsDownBeatPoint (x : α) : Prop :=
  ∃ y, y < x ∧ ∀ z, z < x → z ≤ y

/-- `x` is an up beat point: the points strictly above `x` have a least element `y`. -/
def IsUpBeatPoint (x : α) : Prop :=
  ∃ y, x < y ∧ ∀ z, x < z → y ≤ z

/-- `x` is a beat point: a down beat point or an up beat point. -/
def IsBeatPoint (x : α) : Prop :=
  IsDownBeatPoint x ∨ IsUpBeatPoint x

/-- `x ∈ s` is a down beat point of the subposet `s`. -/
def IsDownBeatPointIn (s : Finset α) (x : α) : Prop :=
  x ∈ s ∧ ∃ y ∈ s, y < x ∧ ∀ z ∈ s, z < x → z ≤ y

/-- `x ∈ s` is an up beat point of the subposet `s`. -/
def IsUpBeatPointIn (s : Finset α) (x : α) : Prop :=
  x ∈ s ∧ ∃ y ∈ s, x < y ∧ ∀ z ∈ s, x < z → y ≤ z

/-- `x ∈ s` is a beat point of the subposet `s`. -/
def IsBeatPointIn (s : Finset α) (x : α) : Prop :=
  IsDownBeatPointIn s x ∨ IsUpBeatPointIn s x

/-- The subposet `s` has no beat points. -/
def HasNoBeatPointIn (s : Finset α) : Prop :=
  ∀ x ∈ s, ¬ IsBeatPointIn s x

section Decidable

variable [DecidableEq α] [DecidableLE α] [DecidableLT α]

instance (s : Finset α) (x : α) : Decidable (IsDownBeatPointIn s x) := by
  unfold IsDownBeatPointIn
  infer_instance

instance (s : Finset α) (x : α) : Decidable (IsUpBeatPointIn s x) := by
  unfold IsUpBeatPointIn
  infer_instance

instance (s : Finset α) (x : α) : Decidable (IsBeatPointIn s x) := by
  unfold IsBeatPointIn
  infer_instance

instance (s : Finset α) : Decidable (HasNoBeatPointIn s) := by
  unfold HasNoBeatPointIn
  infer_instance

variable [Fintype α]

instance (x : α) : Decidable (IsDownBeatPoint x) := by
  unfold IsDownBeatPoint
  infer_instance

instance (x : α) : Decidable (IsUpBeatPoint x) := by
  unfold IsUpBeatPoint
  infer_instance

instance (x : α) : Decidable (IsBeatPoint x) := by
  unfold IsBeatPoint
  infer_instance

end Decidable

/-- On the whole type, the relative and absolute notions of down beat point agree. -/
theorem isDownBeatPointIn_univ_iff [Fintype α] (x : α) :
    IsDownBeatPointIn Finset.univ x ↔ IsDownBeatPoint x := by
  simp only [IsDownBeatPointIn, Finset.mem_univ, forall_const, true_and, IsDownBeatPoint]

/-- On the whole type, the relative and absolute notions of up beat point agree. -/
theorem isUpBeatPointIn_univ_iff [Fintype α] (x : α) :
    IsUpBeatPointIn Finset.univ x ↔ IsUpBeatPoint x := by
  simp only [IsUpBeatPointIn, Finset.mem_univ, forall_const, true_and, IsUpBeatPoint]

/-- On the whole type, the relative and absolute notions of beat point agree. -/
theorem isBeatPointIn_univ_iff [Fintype α] (x : α) :
    IsBeatPointIn Finset.univ x ↔ IsBeatPoint x := by
  rw [IsBeatPointIn, IsBeatPoint, isDownBeatPointIn_univ_iff, isUpBeatPointIn_univ_iff]

end TopologyByExample.FinitePoset

end

end _Consolidated_012

-- Source: TopologyByExample.Slices.FiniteT0.Code
section _Consolidated_013

/-!
# Codes for finite posets

A *poset code* lists, for each point `i` of a finite poset whose points are labelled
`0, …, n - 1`, the bit mask `down i` of the points below it: bit `j` of `down i` is set exactly
when `j ≤ i`. The labels must form a linear extension (`j ≤ i` implies `j ≤ i` as numbers).
This is the representation `Order` of the finite-poset search.

The space of a code carries the topology of upper sets, so the order is the specialization
order in which closed points are minimal and open points are maximal; this is the convention of
`TopologyByExample.FiniteT0` and of the finite-space study.

The checks are written as structural recursions over the list of masks, so that every test on a
code runs by `decide +kernel`, using the kernel's arithmetic on numerals for the masks.

## Main definitions

* `TopologyByExample.FinitePoset.rowsWF`: the Boolean well-formedness check of a list of masks
  (reflexive, labelled along a linear extension, transitive).
* `TopologyByExample.FinitePoset.Code`: a list of masks together with a proof that it is
  well formed.
* `TopologyByExample.FinitePoset.Code.Space`: the points of a code, a finite partial order with
  the upper set topology; it is a finite T₀ space.
* `TopologyByExample.FinitePoset.allIdx`, `anyIdx`, `orIdx`: indexed traversals of a list of
  masks, with their specifications.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open Set Topology

/-! ### Indexed traversals of lists of masks -/

/-- `allIdx f l k` checks `f (k + i) l[i]` for every index `i` of `l`. It is written with the
recursor, which the kernel reduces faster than a compiled structural recursion. -/
def allIdx (f : ℕ → ℕ → Bool) (l : List ℕ) : ℕ → Bool :=
  l.rec (fun _ ↦ true) fun a _ ih k ↦ f k a && ih (k + 1)

/-- `anyIdx f l k` checks `f (k + i) l[i]` for some index `i` of `l`. -/
def anyIdx (f : ℕ → ℕ → Bool) (l : List ℕ) : ℕ → Bool :=
  l.rec (fun _ ↦ false) fun a _ ih k ↦ f k a || ih (k + 1)

/-- `orIdx f l k` is the bitwise disjunction of `f (k + i) l[i]` over the indices of `l`. -/
def orIdx (f : ℕ → ℕ → ℕ) (l : List ℕ) : ℕ → ℕ :=
  l.rec (fun _ ↦ 0) fun a _ ih k ↦ f k a ||| ih (k + 1)

/-- `allIdx` on the empty list. -/
@[simp] theorem allIdx_nil (f : ℕ → ℕ → Bool) (k : ℕ) : allIdx f [] k = true := rfl

/-- `allIdx` on a cons. -/
@[simp] theorem allIdx_cons (f : ℕ → ℕ → Bool) (a : ℕ) (l : List ℕ) (k : ℕ) :
    allIdx f (a :: l) k = (f k a && allIdx f l (k + 1)) := rfl

/-- `anyIdx` on the empty list. -/
@[simp] theorem anyIdx_nil (f : ℕ → ℕ → Bool) (k : ℕ) : anyIdx f [] k = false := rfl

/-- `anyIdx` on a cons. -/
@[simp] theorem anyIdx_cons (f : ℕ → ℕ → Bool) (a : ℕ) (l : List ℕ) (k : ℕ) :
    anyIdx f (a :: l) k = (f k a || anyIdx f l (k + 1)) := rfl

/-- `orIdx` on the empty list. -/
@[simp] theorem orIdx_nil (f : ℕ → ℕ → ℕ) (k : ℕ) : orIdx f [] k = 0 := rfl

/-- `orIdx` on a cons. -/
@[simp] theorem orIdx_cons (f : ℕ → ℕ → ℕ) (a : ℕ) (l : List ℕ) (k : ℕ) :
    orIdx f (a :: l) k = (f k a ||| orIdx f l (k + 1)) := rfl

/-- Specification of `allIdx`. -/
theorem allIdx_eq_true {f : ℕ → ℕ → Bool} {l : List ℕ} {k : ℕ} :
    allIdx f l k = true ↔ ∀ i (h : i < l.length), f (k + i) l[i] = true := by
  induction l generalizing k with
  | nil => simp only [allIdx_nil, List.length_nil, not_lt_zero, IsEmpty.forall_iff, implies_true]
  | cons a l ih =>
    simp only [allIdx_cons, Bool.and_eq_true, ih, List.length_cons]
    constructor
    · rintro ⟨h0, h⟩ i hi
      cases i with
      | zero => simpa only [add_zero, List.getElem_cons_zero] using h0
      | succ i =>
        have := h i (by omega)
        simpa only [List.getElem_cons_succ, Nat.add_assoc, Nat.add_comm 1 i] using this
    · intro h
      refine ⟨by simpa using h 0 (by omega), fun i hi ↦ ?_⟩
      have := h (i + 1) (by omega)
      simpa only [Nat.add_assoc, Nat.add_comm 1 i, List.getElem_cons_succ] using this

/-- Specification of `anyIdx`. -/
theorem anyIdx_eq_true {f : ℕ → ℕ → Bool} {l : List ℕ} {k : ℕ} :
    anyIdx f l k = true ↔ ∃ i, ∃ h : i < l.length, f (k + i) l[i] = true := by
  induction l generalizing k with
  | nil => simp only [anyIdx_nil, Bool.false_eq_true, List.length_nil, not_lt_zero,
      IsEmpty.exists_iff, exists_const]
  | cons a l ih =>
    simp only [anyIdx_cons, Bool.or_eq_true, ih, List.length_cons]
    constructor
    · rintro (h0 | ⟨i, hi, h⟩)
      · exact ⟨0, by omega, by simpa using h0⟩
      · exact ⟨i + 1, by omega, by simpa [Nat.add_assoc, Nat.add_comm 1 i] using h⟩
    · rintro ⟨i, hi, h⟩
      cases i with
      | zero => exact Or.inl (by simpa using h)
      | succ i =>
        exact Or.inr ⟨i, by omega, by simpa [Nat.add_assoc, Nat.add_comm 1 i] using h⟩

/-- Specification of `orIdx`. -/
theorem testBit_orIdx {f : ℕ → ℕ → ℕ} {l : List ℕ} {k j : ℕ} :
    (orIdx f l k).testBit j = true ↔
      ∃ i, ∃ h : i < l.length, (f (k + i) l[i]).testBit j = true := by
  induction l generalizing k with
  | nil => simp only [orIdx_nil, Nat.zero_testBit, Bool.false_eq_true, List.length_nil,
      not_lt_zero, IsEmpty.exists_iff, exists_const]
  | cons a l ih =>
    simp only [orIdx_cons, Nat.testBit_lor, Bool.or_eq_true, ih, List.length_cons]
    constructor
    · rintro (h0 | ⟨i, hi, h⟩)
      · exact ⟨0, by omega, by simpa using h0⟩
      · exact ⟨i + 1, by omega, by simpa [Nat.add_assoc, Nat.add_comm 1 i] using h⟩
    · rintro ⟨i, hi, h⟩
      cases i with
      | zero => exact Or.inl (by simpa using h)
      | succ i =>
        exact Or.inr ⟨i, by omega, by simpa [Nat.add_assoc, Nat.add_comm 1 i] using h⟩

/-! ### Bit tests and bit counting -/

/-- Bit `j` of `m`, written with operations that the kernel evaluates on numerals. -/
def bit (m j : ℕ) : Bool := Nat.beq (Nat.land (Nat.shiftRight m j) 1) 1

/-- `bit` is `Nat.testBit`. -/
@[simp] theorem bit_eq_testBit (m j : ℕ) : bit m j = m.testBit j := by
  change Nat.beq ((m >>> j) &&& 1) 1 = _
  rw [Nat.testBit, Nat.and_comm 1, Nat.and_one_is_mod]
  rcases Nat.mod_two_eq_zero_or_one (m >>> j) with h | h
  · simp [h]; rfl
  · simp only [h, Nat.beq_refl, Nat.reduceBNe]

/-- Clearing the low bit removes exactly one element of the support. -/
private theorem clear_low_bit (m : ℕ) (hm : m ≠ 0) :
    ∃ j, m.testBit j = true ∧ ∀ i,
      (m &&& (m - 1)).testBit i = true ↔ i ≠ j ∧ m.testBit i = true := by
  by_cases odd : m % 2 = 1
  · refine ⟨0, Nat.mod_two_eq_one_iff_testBit_zero.mp odd, ?_⟩
    intro i
    rw [Nat.testBit_and, Bool.and_eq_true]
    cases i with
    | zero =>
      have h : (m - 1).testBit 0 ≠ true := fun h ↦ by
        have := Nat.mod_two_eq_one_iff_testBit_zero.mpr h
        omega
      simp only [Nat.testBit_zero, decide_eq_true_eq, h, Bool.false_eq_true, and_false, ne_eq,
          not_true_eq_false, false_and]
    | succ i =>
      rw [Nat.testBit_succ, Nat.testBit_succ, show (m - 1) / 2 = m / 2 by omega]
      simp only [and_self, ne_eq, Nat.add_eq_zero_iff, one_ne_zero, and_false, not_false_eq_true,
          true_and]
  · obtain ⟨j, hj, he⟩ := clear_low_bit (m / 2) (by omega)
    refine ⟨j + 1, by rwa [Nat.testBit_succ], ?_⟩
    rintro (_ | i)
    · simp only [Nat.testBit_zero, Nat.and_mod_two_eq_one, odd, false_and, decide_false,
        Bool.false_eq_true, ne_eq, Nat.right_eq_add, Nat.add_eq_zero_iff, one_ne_zero, and_false,
        not_false_eq_true]
    · rw [Nat.testBit_and, Nat.testBit_succ, Nat.testBit_succ,
        show (m - 1) / 2 = m / 2 - 1 by omega, ← Nat.testBit_and, he]
      simp only [ne_eq, Nat.add_right_cancel_iff]
termination_by m

/-- Count set bits by clearing one per step, up to the given fuel. -/
def countBits (k : ℕ) : ℕ → ℕ :=
  k.rec (fun _ ↦ 0) fun _ ih m ↦ bif Nat.beq m 0 then 0 else
    Nat.succ (ih (Nat.land m (Nat.sub m 1)))

private theorem countBits_eq {s : Finset ℕ} {k m : ℕ} (hk : s.card ≤ k)
    (hs : ∀ i, i ∈ s ↔ m.testBit i = true) : countBits k m = s.card := by
  induction k generalizing s m with
  | zero => exact (Nat.eq_zero_of_le_zero hk).symm
  | succ k ih =>
    change (bif Nat.beq m 0 then 0 else Nat.succ (countBits k (m &&& (m - 1)))) = _
    by_cases h : m = 0
    · have : s = ∅ := by ext i; simp only [hs, h, Nat.zero_testBit, Bool.false_eq_true,
        Finset.notMem_empty]
      simp only [h, Nat.beq_refl, zero_tsub, Nat.and_self, Nat.succ_eq_add_one, cond_eq_ite,
          ↓reduceIte, this, Finset.card_empty]
    rw [Bool.eq_false_iff.mpr (mt Nat.beq_eq.mp h), Bool.cond_false]
    obtain ⟨j, hj, he⟩ := clear_low_bit m h
    have hc := Finset.card_erase_add_one ((hs j).mpr hj)
    rw [ih (s := s.erase j) (by omega)]
    · exact hc
    intro i
    rw [Finset.mem_erase, he, hs]

/-- The number of bits set in the low `k` positions of `m`. -/
def popc (k m : ℕ) : ℕ := countBits k (Nat.land m (Nat.sub (Nat.pow 2 k) 1))

/-- `popc k m` counts the set bits below `k`. -/
theorem popc_eq_card (k m : ℕ) :
    popc k m = ((Finset.range k).filter fun i ↦ m.testBit i = true).card := by
  apply countBits_eq
  · exact (Finset.card_filter_le _ _).trans (Finset.card_range k).le
  intro i
  change _ ↔ (m &&& (2 ^ k - 1)).testBit i = true
  simp only [Finset.mem_filter, Finset.mem_range, Nat.and_two_pow_sub_one_eq_mod,
      Nat.testBit_mod_two_pow, Bool.and_eq_true, decide_eq_true_eq]

/-! ### Mask lemmas -/

/-- `a ||| b = b` exactly when every bit of `a` is a bit of `b`. -/
theorem lor_eq_right_iff {a b : ℕ} :
    a ||| b = b ↔ ∀ j, a.testBit j = true → b.testBit j = true := by
  constructor
  · intro h j hj
    rw [← h, Nat.testBit_lor, hj, Bool.true_or]
  · intro h
    refine Nat.eq_of_testBit_eq fun j ↦ ?_
    rw [Nat.testBit_lor]
    cases ha : a.testBit j
    · rfl
    · rw [h j ha]; rfl

/-- The bits of a number below `2 ^ k` are below `k`. -/
theorem lt_of_testBit_of_lt_two_pow {a k j : ℕ} (ha : a < 2 ^ k) (h : a.testBit j = true) :
    j < k := by
  by_contra hj
  have : a < 2 ^ j := ha.trans_le (Nat.pow_le_pow_right (by decide) (by omega))
  rw [Nat.testBit_lt_two_pow this] at h
  exact Bool.false_ne_true h

/-! ### Codes -/

/-- Well-formedness of a list of down masks: each point lies below itself, all points below
`i` carry labels at most `i`, and the relation is transitive. -/
def rowsWF (rows : List ℕ) : Bool :=
  allIdx (fun i r ↦ bit r i && Nat.blt r (2 ^ (i + 1)) &&
    allIdx (fun j s ↦ !bit r j || Nat.beq (s ||| r) r) rows 0) rows 0

/-- A code for a finite poset labelled along a linear extension: bit `j` of the `i`th mask is
set exactly when `j ≤ i`. -/
structure Code where
  /-- The down mask of each point. -/
  rows : List ℕ
  /-- The masks describe a partial order labelled along a linear extension. -/
  wf : rowsWF rows = true

namespace Code

variable (c : Code)

/-- The number of points. -/
def n : ℕ := c.rows.length

/-- The down mask of the point labelled `i` (zero out of range). -/
def row (i : ℕ) : ℕ := c.rows.getD i 0

/-- The down mask of a point given by its label in `Fin c.n`. -/
def down (i : Fin c.n) : ℕ := c.row i

/-- The row of a label in range is the corresponding mask. -/
theorem row_eq_getElem {i : ℕ} (h : i < c.rows.length) : c.row i = c.rows[i] := by
  simp only [row, List.getD_eq_getElem?_getD, List.getElem?_eq_getElem h, Option.getD_some]

/-- The well-formedness conditions, for the labels of a code. -/
theorem wf_spec {i : ℕ} (hi : i < c.n) :
    (c.row i).testBit i = true ∧ c.row i < 2 ^ (i + 1) ∧
      ∀ j < c.n, (c.row i).testBit j = true → c.row j ||| c.row i = c.row i := by
  have h := allIdx_eq_true.mp c.wf i hi
  simp only [Nat.zero_add, Bool.and_eq_true, bit_eq_testBit, Nat.blt_eq] at h
  obtain ⟨⟨h1, h2⟩, h3⟩ := h
  rw [← c.row_eq_getElem hi] at h1 h2
  refine ⟨h1, h2, fun j hj hb ↦ ?_⟩
  have := allIdx_eq_true.mp h3 j hj
  simp only [Nat.zero_add, Bool.or_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true,
    Nat.beq_eq] at this
  rw [c.row_eq_getElem hj, c.row_eq_getElem hi]
  rw [c.row_eq_getElem hi] at hb
  rcases this with h | h
  · rw [h] at hb; exact absurd hb Bool.false_ne_true
  · exact h

/-- The bits of a row are labels of points at most the row's label. -/
theorem le_of_testBit_row {i j : ℕ} (hi : i < c.n) (h : (c.row i).testBit j = true) : j ≤ i :=
  Nat.lt_add_one_iff.mp (lt_of_testBit_of_lt_two_pow (c.wf_spec hi).2.1 h)

/-- The row of an out-of-range label is empty. -/
theorem row_of_le {i : ℕ} (hi : c.n ≤ i) : c.row i = 0 := by
  simp only [row, List.getD_eq_getElem?_getD,
      List.getElem?_eq_none (show c.rows.length ≤ i from hi), Option.getD_none]

/-- The bits of any row are labels of points. -/
theorem lt_of_testBit_row {i j : ℕ} (h : (c.row i).testBit j = true) : j < c.n := by
  by_cases hi : i < c.n
  · exact (c.le_of_testBit_row hi h).trans_lt hi
  · rw [c.row_of_le (not_lt.mp hi), Nat.zero_testBit] at h
    exact absurd h Bool.false_ne_true

/-- The points of a code. -/
@[ext]
structure Space (c : Code) : Type where
  /-- The label of the point. -/
  val : ℕ
  /-- The label is in range. -/
  lt : val < c.n
  deriving DecidableEq

variable {c}

/-- The points of a code are its labels. -/
def equivFin : c.Space ≃ Fin c.n where
  toFun x := ⟨x.val, x.lt⟩
  invFun i := ⟨i.val, i.isLt⟩
  left_inv _ := rfl
  right_inv _ := rfl

/-- The points of a code form a finite type. -/
instance : Fintype c.Space := Fintype.ofEquiv _ equivFin.symm

/-- The points of a code form a finite type. -/
instance : Finite c.Space := Finite.of_fintype _

/-- The number of points of the space of a code. -/
theorem card_space : Fintype.card c.Space = c.n := by
  rw [Fintype.card_congr equivFin, Fintype.card_fin]

/-- The number of points of the space of a code. -/
theorem natCard_space : Nat.card c.Space = c.n := by
  rw [Nat.card_eq_fintype_card, card_space]

/-- The order of a code: `x ≤ y` when bit `x` of the down mask of `y` is set. -/
instance : PartialOrder c.Space where
  le x y := (c.row y.val).testBit x.val = true
  le_refl x := (c.wf_spec x.lt).1
  le_trans x y z hxy hyz := by
    have h := (c.wf_spec z.lt).2.2 y.val y.lt hyz
    rw [← h, Nat.testBit_lor, hxy, Bool.true_or]
  le_antisymm x y hxy hyx := Space.ext <| le_antisymm (c.le_of_testBit_row y.lt hxy)
    (c.le_of_testBit_row x.lt hyx)

/-- The order of a code is read off the down masks. -/
theorem le_iff_testBit {x y : c.Space} : x ≤ y ↔ (c.row y.val).testBit x.val = true :=
  Iff.rfl

/-- The order of a code is decided by a bit test. -/
instance : DecidableLE c.Space := fun x y ↦
  decidable_of_iff ((c.row y.val).testBit x.val = true) le_iff_testBit.symm

/-- The labels form a linear extension of the order. -/
theorem val_le_of_le {x y : c.Space} (h : x ≤ y) : x.val ≤ y.val :=
  c.le_of_testBit_row y.lt h

/-- The topology of a code: the open sets are the upper sets. -/
instance : TopologicalSpace c.Space := Topology.upperSet c.Space

/-- The open sets of a code are its upper sets. -/
instance : Topology.IsUpperSet c.Space := ⟨rfl⟩

/-- The space of a code is T₀. -/
instance : T0Space c.Space := by
  refine t0Space_iff_inseparable _ |>.mpr fun x y h ↦ le_antisymm ?_ ?_
  · exact Topology.IsUpperSet.specializes_iff_le.mp h.specializes'
  · exact Topology.IsUpperSet.specializes_iff_le.mp h.specializes

/-- Membership of a label in a down mask, for a point of the space. -/
theorem testBit_row_iff {x : c.Space} {j : ℕ} :
    (c.row x.val).testBit j = true ↔ ∃ h : j < c.n, (⟨j, h⟩ : c.Space) ≤ x := by
  constructor
  · intro h
    exact ⟨c.lt_of_testBit_row h, h⟩
  · rintro ⟨_, h⟩
    exact h

variable (c)

/-- The up mask of the point labelled `i`. -/
def up (i : ℕ) : ℕ := orIdx (fun j r ↦ if bit r i then 2 ^ j else 0) c.rows 0

variable {c}

/-- Membership of a label in an up mask, for a point of the space. -/
theorem testBit_up_iff {x : c.Space} {j : ℕ} :
    (c.up x.val).testBit j = true ↔ ∃ h : j < c.n, x ≤ (⟨j, h⟩ : c.Space) := by
  rw [up, testBit_orIdx]
  simp only [bit_eq_testBit]
  constructor
  · rintro ⟨i, hi, h⟩
    rw [Nat.zero_add] at h
    split_ifs at h with hb
    · rw [Nat.testBit_two_pow, decide_eq_true_eq] at h
      subst h
      exact ⟨hi, by rw [le_iff_testBit]; simpa [c.row_eq_getElem hi] using hb⟩
    · simp only [Nat.zero_testBit, Bool.false_eq_true] at h
  · rintro ⟨h, hx⟩
    refine ⟨j, h, ?_⟩
    rw [le_iff_testBit, c.row_eq_getElem h] at hx
    split_ifs with h'
    · simp only [zero_add, Nat.testBit_two_pow_self]
    · exact absurd hx h'

/-- Membership of a point in an up mask. -/
theorem testBit_up_iff_le {x y : c.Space} : (c.up x.val).testBit y.val = true ↔ x ≤ y :=
  testBit_up_iff.trans ⟨fun ⟨_, h⟩ ↦ h, fun h ↦ ⟨y.lt, h⟩⟩

/-- A statement about all bits of a down mask is a statement about the points below. -/
theorem forall_testBit_row {y : c.Space} {Q : ℕ → Prop} :
    (∀ j, (c.row y.val).testBit j = true → Q j) ↔ ∀ x : c.Space, x ≤ y → Q x.val :=
  ⟨fun h x hx ↦ h x.val hx, fun h j hj ↦ h ⟨j, c.lt_of_testBit_row hj⟩ hj⟩

/-- Universal quantification over the points of a code is quantification over labels. -/
theorem forall_space {P : c.Space → Prop} :
    (∀ x, P x) ↔ ∀ i (h : i < c.rows.length), P ⟨i, h⟩ :=
  ⟨fun h _ _ ↦ h _, fun h x ↦ h x.val x.lt⟩

/-- Existential quantification over the points of a code is quantification over labels. -/
theorem exists_space {P : c.Space → Prop} :
    (∃ x, P x) ↔ ∃ i, ∃ h : i < c.rows.length, P ⟨i, h⟩ :=
  ⟨fun ⟨x, hx⟩ ↦ ⟨x.val, x.lt, hx⟩, fun ⟨_, _, h⟩ ↦ ⟨_, h⟩⟩

/-- A mask contains every label exactly when its conjunction with the full mask is full. -/
theorem land_full_eq_full_iff {m : ℕ} :
    Nat.beq (m &&& (2 ^ c.n - 1)) (2 ^ c.n - 1) = true ↔
      ∀ x : c.Space, m.testBit x.val = true := by
  rw [Nat.beq_eq]
  constructor
  · intro h x
    have := congrArg (fun k ↦ k.testBit x.val) h
    simp only [Nat.testBit_land, Nat.testBit_two_pow_sub_one, x.lt, decide_true,
      Bool.and_true] at this
    exact this
  · intro h
    refine Nat.eq_of_testBit_eq fun j ↦ ?_
    rw [Nat.testBit_land, Nat.testBit_two_pow_sub_one]
    by_cases hj : j < c.n
    · simp [hj, h ⟨j, hj⟩]
    · simp only [hj, decide_false, Bool.and_false]

/-- `allIdx` over the masks of a code checks a condition at every point. -/
theorem allIdx_points {f : ℕ → ℕ → Bool} {P : c.Space → Prop}
    (h : ∀ x : c.Space, f x.val (c.row x.val) = true ↔ P x) :
    allIdx f c.rows 0 = true ↔ ∀ x, P x := by
  rw [allIdx_eq_true, forall_space]
  refine forall₂_congr fun i hi ↦ ?_
  rw [Nat.zero_add, ← c.row_eq_getElem hi]
  exact h ⟨i, hi⟩

/-- `anyIdx` over the masks of a code checks a condition at some point. -/
theorem anyIdx_points {f : ℕ → ℕ → Bool} {P : c.Space → Prop}
    (h : ∀ x : c.Space, f x.val (c.row x.val) = true ↔ P x) :
    anyIdx f c.rows 0 = true ↔ ∃ x, P x := by
  rw [anyIdx_eq_true, exists_space]
  refine exists₂_congr fun i hi ↦ ?_
  rw [Nat.zero_add, ← c.row_eq_getElem hi]
  exact h ⟨i, hi⟩

/-- `orIdx` over the masks of a code collects bits contributed by the points. -/
theorem testBit_orIdx_points {f : ℕ → ℕ → ℕ} {j : ℕ} :
    (orIdx f c.rows 0).testBit j = true ↔
      ∃ x : c.Space, (f x.val (c.row x.val)).testBit j = true := by
  rw [testBit_orIdx, exists_space]
  refine exists₂_congr fun i hi ↦ ?_
  rw [Nat.zero_add, ← c.row_eq_getElem hi]

/-- Counting the points of a code satisfying a predicate by a mask of their labels. -/
theorem popc_eq_card_filter {P : c.Space → Prop} [DecidablePred P] {m : ℕ}
    (hm : ∀ x : c.Space, m.testBit x.val = true ↔ P x) :
    popc c.n m = (Finset.univ.filter P).card := by
  rw [popc_eq_card]
  refine Finset.card_bij' (fun i hi ↦ ⟨i, by simpa using (Finset.mem_filter.mp hi).1⟩)
    (fun x _ ↦ x.val) (fun i hi ↦ ?_) (fun x hx ↦ ?_) (fun _ _ ↦ rfl) (fun _ _ ↦ rfl)
  · simp only [Finset.mem_filter, Finset.mem_range] at hi
    simpa only [Finset.mem_filter, Finset.mem_univ, true_and] using (hm _).mp hi.2
  · simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hx
    simpa using ⟨x.lt, (hm x).mpr hx⟩

end Code

/-! ### Examples -/

/-- The two-point Sierpiński space: `0 < 1`. -/
def sierpinskiCode : Code := ⟨[1, 3], by decide +kernel⟩

/-- The pseudocircle: two minimal points below two maximal points. -/
def pseudocircleCode : Code := ⟨[1, 2, 7, 11], by decide +kernel⟩

/-- A three-point discrete space. -/
def discrete3Code : Code := ⟨[1, 2, 4], by decide +kernel⟩

/-- A fourteen-point finite model of the circle (`circle_model` in the finite-space study's
constructions). -/
def circleModelCode : Code :=
  ⟨[1, 2, 4, 8, 19, 38, 76, 137, 383, 735, 1029, 2058, 7263, 11439], by decide +kernel⟩

example : rowsWF [1, 3, 2] = false := by decide +kernel
example : rowsWF [3, 3] = false := by decide +kernel

example : (⟨0, by decide⟩ : pseudocircleCode.Space) ≤ ⟨3, by decide⟩ := by decide
example : ¬ (⟨2, by decide⟩ : pseudocircleCode.Space) ≤ ⟨3, by decide⟩ := by decide

end TopologyByExample.FinitePoset

end

end _Consolidated_013

-- Source: TopologyByExample.Slices.FiniteT0.Components
section _Consolidated_014

/-!
# Components of finite spaces

Path components of Alexandrov spaces are clopen. An H-space structure restricts
to the path component containing its unit and extends from any clopen subspace.
The connected case of Stong's theorem follows by minimizing the image of a map
homotopic to the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.FiniteT0

variable {X : Type*} [TopologicalSpace X]

/-- In an Alexandrov space, path components are clopen. -/
theorem isClopen_pathComponent [AlexandrovDiscrete X] (x : X) :
    IsClopen (pathComponent x) := by
  have step {a b : X} (h : a ⤳ b) : Joined a b :=
    (h.joinedIn (F := univ) (mem_univ _) (mem_univ _)).joined
  refine ⟨isOpen_compl_iff.mp ?_, isOpen_iff_forall_specializes.mpr ?_⟩
  · exact isOpen_iff_forall_specializes.mpr fun a b hab hb ha ↦
      hb (Joined.trans ha (step hab))
  · exact fun a b hab hb ↦ Joined.trans hb (step hab).symm

/-- Connected and path components coincide in an Alexandrov space. -/
theorem pathComponent_eq_connectedComponent [AlexandrovDiscrete X] (x : X) :
    pathComponent x = connectedComponent x :=
  (pathComponent_subset_component x).antisymm
    ((isClopen_pathComponent x).connectedComponent_subset (mem_pathComponent_self x))

/-- A function defined by continuous restrictions on either side of a clopen split is
continuous. -/
theorem continuous_clopen_ite {Y : Type*} [TopologicalSpace Y]
    {s : Set X} [DecidablePred (· ∈ s)] (hs : IsClopen s) {f g : X → Y}
    (hf : ContinuousOn f s) (hg : ContinuousOn g sᶜ) :
    Continuous (fun x ↦ if x ∈ s then f x else g x) := by
  refine continuous_piecewise ?_ ?_ ?_
  · simp only [hs.frontier_eq, mem_empty_iff_false, IsEmpty.forall_iff, implies_true]
  · simpa only [hs.isClosed.closure_eq] using hf
  · simpa only [hs.compl.isClosed.closure_eq] using hg

/-- A nonempty clopen subspace is a retract. The retraction fixes its points and sends
the complement to the designated point. -/
noncomputable def clopenRetraction {s : Set X} (hs : IsClopen s) (e : s) : C(X, s) := by
  classical
  refine ⟨fun x ↦ if h : x ∈ s then ⟨x, h⟩ else e, ?_⟩
  have hcont : ContinuousOn (fun x ↦ if h : x ∈ s then (⟨x, h⟩ : s) else e) s := by
    rw [continuousOn_iff_continuous_domRestrict]
    apply continuous_id.congr
    intro x
    change x = (if h : (x : X) ∈ s then ⟨x, h⟩ else e)
    rw [dite_eq_left x.property]
  have hconst : ContinuousOn (fun x ↦ if h : x ∈ s then (⟨x, h⟩ : s) else e) sᶜ :=
    continuousOn_const.congr fun _ hx ↦ dite_eq_right hx
  have h := continuous_clopen_ite hs hcont hconst
  simpa only [ite_self] using h

@[simp] theorem clopenRetraction_apply_subtype {s : Set X} (hs : IsClopen s) (e x : s) :
    clopenRetraction hs e x = x := by
  classical
  exact dite_eq_left x.property

/-- Restrict an H-space structure to a clopen subspace containing its homotopy unit. -/
@[instance_reducible]
noncomputable def hSpaceClopenSubtype {s : Set X} (hs : IsClopen s) (h : HSpace X) (he : h.e ∈ s) :
    HSpace s := by
  let e : s := ⟨h.e, he⟩
  let r := clopenRetraction hs e
  let i : C(s, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  let m : C(s × s, s) := r.comp (h.hmul.comp (i.prodMap i))
  have hr (x : s) : r x = x := clopenRetraction_apply_subtype hs e x
  refine ⟨m, e, ?_, ?_, ?_⟩
  · change r (h.hmul (h.e, h.e)) = e
    rw [h.hmul_e_e]
    exact hr e
  · let F : I × s → s := fun p ↦ r (h.eHmul (p.1, p.2))
    refine ⟨⟨⟨F, ?_⟩, ?_, ?_⟩, ?_⟩
    · exact r.continuous.comp ((map_continuous h.eHmul).comp (continuous_fst.prodMk
        (continuous_subtypeVal.comp continuous_snd)))
    · intro x
      change r (h.eHmul (0, x)) = _
      rw [h.eHmul.apply_zero]
      rfl
    · intro x
      change r (h.eHmul (1, x)) = x
      rw [h.eHmul.apply_one]
      exact hr x
    · intro t x hx
      obtain rfl : x = e := mem_singleton_iff.1 hx
      change r (h.eHmul (t, h.e)) = _
      have hrel : h.eHmul (t, h.e) = h.hmul (h.e, h.e) :=
        h.eHmul.prop' t h.e (mem_singleton _)
      rw [hrel]
      rfl
  · let F : I × s → s := fun p ↦ r (h.hmulE (p.1, p.2))
    refine ⟨⟨⟨F, ?_⟩, ?_, ?_⟩, ?_⟩
    · exact r.continuous.comp ((map_continuous h.hmulE).comp (continuous_fst.prodMk
        (continuous_subtypeVal.comp continuous_snd)))
    · intro x
      change r (h.hmulE (0, x)) = _
      rw [h.hmulE.apply_zero]
      rfl
    · intro x
      change r (h.hmulE (1, x)) = x
      rw [h.hmulE.apply_one]
      exact hr x
    · intro t x hx
      obtain rfl : x = e := mem_singleton_iff.1 hx
      change r (h.hmulE (t, h.e)) = _
      have hrel : h.hmulE (t, h.e) = h.hmul (h.e, h.e) :=
        h.hmulE.prop' t h.e (mem_singleton _)
      rw [hrel]
      rfl

/-- Extend an H-space structure from a clopen subspace, using the identity translations off
the subspace. -/
@[instance_reducible]
noncomputable def hSpaceOfClopenSubtype {s : Set X} (hs : IsClopen s) (h : HSpace s) :
    HSpace X := by
  classical
  let e : X := h.e
  let r := clopenRetraction hs h.e
  let μ : X × X → X := fun p ↦ if p.1 ∈ s then
    if p.2 ∈ s then (h.hmul (r p.1, r p.2) : X) else p.2
    else p.1
  have hprod : Continuous (fun p : X × X ↦ (h.hmul (r p.1, r p.2) : X)) :=
    continuous_subtypeVal.comp (h.hmul.continuous.comp ((r.continuous.comp continuous_fst).prodMk
      (r.continuous.comp continuous_snd)))
  have hμ : Continuous μ := by
    unfold μ
    refine continuous_clopen_ite (hs.preimage continuous_fst) ?_ continuous_fst.continuousOn
    exact (continuous_clopen_ite (hs.preimage continuous_snd) hprod.continuousOn
      continuous_snd.continuousOn).continuousOn
  have he : e ∈ s := h.e.property
  have hre : r e = h.e := clopenRetraction_apply_subtype hs h.e h.e
  refine ⟨⟨μ, hμ⟩, e, ?_, ?_, ?_⟩
  · change μ (e, e) = e
    simp only [he, ↓reduceIte, hre, h.hmul_e_e, μ, e]
  · let F : I × X → X := fun p ↦ if p.2 ∈ s then (h.eHmul (p.1, r p.2) : X) else p.2
    have hF : Continuous F := continuous_clopen_ite (hs.preimage continuous_snd)
      (continuous_subtypeVal.comp ((map_continuous h.eHmul).comp
        (continuous_fst.prodMk (r.continuous.comp continuous_snd)))).continuousOn
      continuous_snd.continuousOn
    refine ⟨⟨⟨F, hF⟩, ?_, ?_⟩, ?_⟩
    · intro x
      change F (0, x) = μ (e, x)
      simp only [ContinuousMap.HomotopyWith.apply_zero, ContinuousMap.comp_apply,
          ContinuousMap.prod_eval, ContinuousMap.const_apply, ContinuousMap.id_apply, he,
          ↓reduceIte, hre, F, μ]
    · intro x
      change F (1, x) = x
      by_cases hx : x ∈ s
      · have hrx : r x = ⟨x, hx⟩ := clopenRetraction_apply_subtype hs h.e ⟨x, hx⟩
        simp only [hx, ↓reduceIte, hrx, ContinuousMap.HomotopyWith.apply_one,
            ContinuousMap.id_apply, F]
      · simp only [hx, ↓reduceIte, F]
    · intro t x hx
      obtain rfl : x = e := mem_singleton_iff.1 hx
      change F (t, e) = μ (e, e)
      rw [show μ (e, e) = e by simp [μ, he, hre, h.hmul_e_e, e]]
      have hrel : h.eHmul (t, h.e) = h.hmul (h.e, h.e) :=
        h.eHmul.prop' t h.e (mem_singleton _)
      simp only [he, ↓reduceIte, hre, hrel, h.hmul_e_e, F, e]
  · let F : I × X → X := fun p ↦ if p.2 ∈ s then (h.hmulE (p.1, r p.2) : X) else p.2
    have hF : Continuous F := continuous_clopen_ite (hs.preimage continuous_snd)
      (continuous_subtypeVal.comp ((map_continuous h.hmulE).comp
        (continuous_fst.prodMk (r.continuous.comp continuous_snd)))).continuousOn
      continuous_snd.continuousOn
    refine ⟨⟨⟨F, hF⟩, ?_, ?_⟩, ?_⟩
    · intro x
      change F (0, x) = μ (x, e)
      simp only [ContinuousMap.HomotopyWith.apply_zero, ContinuousMap.comp_apply,
          ContinuousMap.prod_eval, ContinuousMap.id_apply, ContinuousMap.const_apply, he,
          ↓reduceIte, hre, F, μ]
    · intro x
      change F (1, x) = x
      by_cases hx : x ∈ s
      · have hrx : r x = ⟨x, hx⟩ := clopenRetraction_apply_subtype hs h.e ⟨x, hx⟩
        simp only [hx, ↓reduceIte, hrx, ContinuousMap.HomotopyWith.apply_one,
            ContinuousMap.id_apply, F]
      · simp only [hx, ↓reduceIte, F]
    · intro t x hx
      obtain rfl : x = e := mem_singleton_iff.1 hx
      change F (t, e) = μ (e, e)
      rw [show μ (e, e) = e by simp [μ, he, hre, h.hmul_e_e, e]]
      have hrel : h.hmulE (t, h.e) = h.hmul (h.e, h.e) :=
        h.hmulE.prop' t h.e (mem_singleton _)
      simp only [he, ↓reduceIte, hre, hrel, h.hmul_e_e, F, e]

/-- An Alexandrov space admits an H-space structure exactly when some path component does. -/
theorem admitsHSpaceStructure_iff_pathComponent [AlexandrovDiscrete X] :
    AdmitsHSpaceStructure X ↔ ∃ x : X, AdmitsHSpaceStructure (pathComponent x) := by
  constructor
  · rintro ⟨⟨h⟩⟩
    exact ⟨h.e, ⟨⟨hSpaceClopenSubtype (isClopen_pathComponent h.e) h
      (mem_pathComponent_self _)⟩⟩⟩
  · rintro ⟨x, ⟨⟨h⟩⟩⟩
    exact ⟨⟨hSpaceOfClopenSubtype (isClopen_pathComponent x) h⟩⟩

/-- A surjective continuous self-map of a finite space is a homeomorphism. -/
noncomputable def finiteHomeomorphOfSurjective [Finite X] (f : C(X, X))
    (hf : Function.Surjective f) : X ≃ₜ X := by
  let e : Equiv.Perm X := Equiv.ofBijective f ⟨Finite.injective_iff_surjective.mpr hf, hf⟩
  have he : Continuous e := f.continuous
  refine ⟨e, he, ?_⟩
  obtain ⟨n, hn, hp⟩ := (isOfFinOrder_of_finite e).exists_pow_eq_one
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
  rw [pow_succ] at hp
  have hi : e ^ k = e⁻¹ := eq_inv_of_mul_eq_one_left hp
  change Continuous (⇑(e⁻¹))
  rw [← hi, Equiv.Perm.coe_pow]
  exact he.iterate _

open ContinuousMap in
/-- Every connected finite T₀ H-space is contractible. This is Stong's H-space
theorem in the connected case. -/
theorem contractibleSpace_of_admitsHSpaceStructure [Finite X] [T0Space X] [PreconnectedSpace X]
    (h : AdmitsHSpaceStructure X) : ContractibleSpace X := by
  classical
  obtain ⟨⟨h⟩⟩ := h
  let : Nonempty X := ⟨h.e⟩
  let : ConnectedSpace X := ⟨inferInstance⟩
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := isUpperSet_specializationOrder X
  let : PathPreconnectedSpace X := pathPreconnectedSpace_iff_preconnectedSpace.mpr inferInstance
  let : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  -- Rather than construct a minimal core, use a smallest image of a self-map
  -- homotopic to the identity. Translations induce permutations of that image.
  let P (n : ℕ) := ∃ f : C(X, X), f.Homotopic (ContinuousMap.id X) ∧ (range f).ncard = n
  have hex : ∃ n, P n :=
    ⟨_, ContinuousMap.id X, Homotopic.refl _, rfl⟩
  obtain ⟨f, hf, hcard⟩ := Nat.find_spec hex
  have hleast (g : C(X, X)) (hg : g.Homotopic (ContinuousMap.id X)) :
      (range f).ncard ≤ (range g).ncard := hcard.symm ▸ Nat.find_min' hex ⟨g, hg, rfl⟩
  let A := range f
  let r : C(X, A) := ⟨fun x ↦ ⟨f x, mem_range_self x⟩,
    f.continuous.subtype_mk fun x ↦ mem_range_self x⟩
  let i : C(A, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  have hsurj (g : C(X, X)) (hg : g.Homotopic (ContinuousMap.id X)) :
      Function.Surjective (r.comp (g.comp i)) := by
    let q := f.comp (g.comp f)
    have hq : q.Homotopic (ContinuousMap.id X) := by
      simpa only [id_comp] using hf.comp (hg.comp hf)
    have hrange : range q = range f :=
      eq_of_subset_of_ncard_le (fun _ ⟨x, hx⟩ ↦ ⟨g (f x), hx⟩) (hleast q hq)
    intro y
    have hy : (y : X) ∈ range q := hrange.symm ▸ y.property
    obtain ⟨x, hx⟩ := hy
    exact ⟨r x, Subtype.ext hx⟩
  have hconst (a : X) : (const X h.e).Homotopic (const X a) := by
    let p := (PathPreconnectedSpace.joined h.e a).somePath
    exact ⟨⟨⟨fun t ↦ p t.1, p.continuous.comp continuous_fst⟩,
      fun _ ↦ p.source, fun _ ↦ p.target⟩⟩
  let L (a : X) := h.hmul.comp ((const X a).prodMk (ContinuousMap.id X))
  let R (a : X) := h.hmul.comp ((ContinuousMap.id X).prodMk (const X a))
  have hL (a : X) : (L a).Homotopic (ContinuousMap.id X) :=
    ((Homotopic.refl h.hmul).comp ((hconst a).prodMk (.refl _))).symm.trans
      ⟨h.eHmul.toHomotopy⟩
  have hR (a : X) : (R a).Homotopic (ContinuousMap.id X) :=
    ((Homotopic.refl h.hmul).comp ((Homotopic.refl _).prodMk (hconst a))).symm.trans
      ⟨h.hmulE.toHomotopy⟩
  let : HomogeneousSpace A := ⟨fun x y ↦ by
    obtain ⟨a, ha⟩ := hsurj (R x) (hR x) y
    exact ⟨finiteHomeomorphOfSurjective _ (hsurj (L a) (hL a)), ha⟩⟩
  have : ConnectedSpace A := isConnected_iff_connectedSpace.mp (isConnected_range f.continuous)
  have : DiscreteTopology A := homogeneousSpace_iff_discreteTopology.mp inferInstance
  have hsub : Subsingleton A := ⟨fun a b ↦ by
    have hcl : IsClopen ({b} : Set A) := ⟨isClosed_discrete _, isOpen_discrete _⟩
    have hU : ({b} : Set A) = univ := hcl.eq_univ (singleton_nonempty _)
    exact mem_singleton_iff.mp (hU.symm ▸ mem_univ a)⟩
  exact (contractible_iff_id_nullhomotopic X).mpr ⟨f h.e, hf.symm.trans
    (show f.Homotopic (const X (f h.e)) by
      have heq : f = const X (f h.e) :=
        ContinuousMap.ext fun x ↦ congrArg Subtype.val (hsub.elim (r x) (r h.e))
      rw [← heq])⟩

/-- In a finite T₀ space admitting an H-space structure, some path component is
contractible. -/
theorem exists_contractible_pathComponent [Finite X] [T0Space X]
    (h : AdmitsHSpaceStructure X) : ∃ x : X, ContractibleSpace (pathComponent x) := by
  obtain ⟨x, hx⟩ := admitsHSpaceStructure_iff_pathComponent.mp h
  have : PathConnectedSpace (pathComponent x) :=
    isPathConnected_iff_pathConnectedSpace.mp isPathConnected_pathComponent
  exact ⟨x, contractibleSpace_of_admitsHSpaceStructure hx⟩

/-- The finite aspherical Euler comparison, stated as a deferred literature input.
A component of the finite order complex with abelian fundamental group is a torus
up to homotopy. It contributes one for trivial fundamental group and zero otherwise.
This statement uses the rational Euler sum and counts the corresponding path
components of the original finite space. -/
def AsphericalAbelianEulerFormula (X : Type*) [TopologicalSpace X] : Prop :=
  AsphericalSpace X → AbelianFundamentalGroupSpace X →
    ∀ N : ℕ, (∀ n, N ≤ n → Subsingleton (SingularHomology ℚ X n)) →
      (∀ n, Module.Finite ℚ (SingularHomology ℚ X n)) →
      (∑ n ∈ Finset.range N, (-1 : ℤ) ^ n * (Module.finrank ℚ (SingularHomology ℚ X n) : ℤ)) =
        (Nat.card {c : ZerothHomotopy X // ∃ x : X, ZerothHomotopy.mk x = c ∧
          Subsingleton (FundamentalGroup (pathComponent x) ⟨x, mem_pathComponent_self x⟩)} : ℤ)

/-- Given the finite aspherical Euler comparison, an H-space with abelian fundamental groups
and no higher homotopy has positive Euler characteristic. -/
theorem not_eulerCharacteristicZeroSpace_of_hSpace [Finite X] [T0Space X]
    (formula : AsphericalAbelianEulerFormula X) (ha : AsphericalSpace X)
    (hab : AbelianFundamentalGroupSpace X) (hh : AdmitsHSpaceStructure X) :
    ¬ EulerCharacteristicZeroSpace X := by
  obtain ⟨x, hx⟩ := exists_contractible_pathComponent hh
  have : ContractibleSpace (pathComponent x) := hx
  have : SimplyConnectedSpace (pathComponent x) := inferInstance
  let Q := {c : ZerothHomotopy X // ∃ x : X, ZerothHomotopy.mk x = c ∧
    Subsingleton (FundamentalGroup (pathComponent x) ⟨x, mem_pathComponent_self x⟩)}
  have : Finite (ZerothHomotopy X) := Finite.of_surjective _ ZerothHomotopy.mk_surjective
  have : Nonempty Q := ⟨⟨ZerothHomotopy.mk x, x, rfl, inferInstance⟩⟩
  have hpos : 0 < Nat.card Q := Nat.card_pos
  rintro ⟨N, hn, hf, hz⟩
  have hcount : _ = (Nat.card Q : ℤ) := formula ha hab N hn hf
  rw [hz] at hcount
  exact hpos.ne' (Int.ofNat_eq_zero.mp hcount.symm)

end TopologyByExample.FiniteT0

end

end _Consolidated_014

-- Source: TopologyByExample.Slices.FiniteT0.AsphericalAbelian
section _Consolidated_015

/-!
# Euler characteristic of finite unions of tori

Mayer–Vietoris gives the rational Betti numbers of finite products of circles
and splits homology along a clopen partition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set
open scoped BigOperators

universe u

namespace TopologyByExample.FiniteT0

/-- The product of the indicated number of circles, with the zero-fold product a point. -/
def ProductOfCircles : ℕ → Type
  | 0 => Unit
  | n + 1 => Circle × ProductOfCircles n

noncomputable instance productOfCirclesTopology : (n : ℕ) → TopologicalSpace (ProductOfCircles n)
  | 0 => inferInstanceAs (TopologicalSpace Unit)
  | n + 1 => @instTopologicalSpaceProd _ _ inferInstance (productOfCirclesTopology n)

/-- The product of circles is path connected. -/
theorem productOfCircles_pathConnected (n : ℕ) : PathConnectedSpace (ProductOfCircles n) := by
  induction n with
  | zero => exact inferInstanceAs (PathConnectedSpace Unit)
  | succ n ih =>
    let : PathConnectedSpace (ProductOfCircles n) := ih
    let : PathConnectedSpace (EuclSphere 1) := euclSphere_pathConnected 0
    let : PathConnectedSpace Circle :=
      pathConnectedSpace_of_homotopyEquiv circleHomeomorphEuclSphereOne.toHomotopyEquiv
    exact inferInstanceAs (PathConnectedSpace (Circle × ProductOfCircles n))

/-- The singular Betti number in a fixed degree. -/
noncomputable def rationalBetti (X : Type*) [TopologicalSpace X] (n : ℕ) : ℕ :=
  Module.finrank ℚ (SingularHomology ℚ X n)

/-- The rational Euler sum truncated at the given bound. -/
noncomputable def rationalEulerSum (X : Type*) [TopologicalSpace X] (N : ℕ) : ℤ :=
  ∑ n ∈ Finset.range N, (-1 : ℤ) ^ n * (rationalBetti X n : ℤ)

/-- Homology of a product of finitely many circles is finite-dimensional in each degree. -/
theorem productOfCircles_finiteHomology (r n : ℕ) :
    Module.Finite ℚ (SingularHomology ℚ (ProductOfCircles r) n) := by
  induction r generalizing n with
  | zero =>
    cases n with
    | zero =>
      exact Module.Finite.equiv (pathConnectedSingularHomologyZeroEquiv (X := Unit) ℚ).symm
    | succ n =>
      let : Subsingleton (SingularHomology ℚ Unit (n + 1)) :=
        contractible_singularHomology_subsingleton ℚ (by omega)
      exact inferInstanceAs (Module.Finite ℚ (SingularHomology ℚ Unit (n + 1)))
  | succ r ih =>
    cases n with
    | zero =>
      let : PathConnectedSpace (ProductOfCircles (r + 1)) :=
        productOfCircles_pathConnected _
      exact Module.Finite.equiv
        (pathConnectedSingularHomologyZeroEquiv (X := ProductOfCircles (r + 1)) ℚ).symm
    | succ n =>
      let : Module.Finite ℚ (SingularHomology ℚ (ProductOfCircles r) (n + 1)) := ih _
      let : Module.Finite ℚ (SingularHomology ℚ (ProductOfCircles r) n) := ih _
      exact Module.Finite.equiv (singularHomologyCircleProdSuccEquiv ℚ
        (ProductOfCircles r) n).symm

/-- Rational Betti numbers of an iterated product of circles satisfy Pascal's formula. -/
theorem rationalBetti_productOfCircles (r n : ℕ) :
    rationalBetti (ProductOfCircles r) n = r.choose n := by
  induction r generalizing n with
  | zero =>
    cases n with
    | zero =>
      change Module.finrank ℚ (SingularHomology ℚ Unit 0) = 1
      simpa using (pathConnectedSingularHomologyZeroEquiv (X := Unit) ℚ).finrank_eq
    | succ n =>
      let : Subsingleton (SingularHomology ℚ Unit (n + 1)) :=
        contractible_singularHomology_subsingleton ℚ (by omega)
      change Module.finrank ℚ (SingularHomology ℚ Unit (n + 1)) = 0
      exact Module.finrank_eq_zero_of_subsingleton _ _
  | succ r ih =>
    cases n with
    | zero =>
      let : PathConnectedSpace (ProductOfCircles (r + 1)) := productOfCircles_pathConnected _
      simpa [rationalBetti] using
        (pathConnectedSingularHomologyZeroEquiv (X := ProductOfCircles (r + 1)) ℚ).finrank_eq
    | succ n =>
      let : Module.Finite ℚ (SingularHomology ℚ (ProductOfCircles r) (n + 1)) :=
        productOfCircles_finiteHomology _ _
      let : Module.Finite ℚ (SingularHomology ℚ (ProductOfCircles r) n) :=
        productOfCircles_finiteHomology _ _
      change rationalBetti (Circle × ProductOfCircles r) (n + 1) = _
      rw [rationalBetti, (singularHomologyCircleProdSuccEquiv ℚ (ProductOfCircles r) n).finrank_eq,
        Module.finrank_prod, ← rationalBetti, ← rationalBetti, ih, ih, Nat.choose_succ_succ]
      exact Nat.add_comm ..

/-- A torus has Euler characteristic zero in positive rank and one in rank zero. -/
theorem rationalEulerSum_productOfCircles (r N : ℕ) (h : r < N) :
    rationalEulerSum (ProductOfCircles r) N = if r = 0 then 1 else 0 := by
  have hle : r + 1 ≤ N := h
  simp only [rationalEulerSum, rationalBetti_productOfCircles]
  rw [← Finset.sum_range_add_sum_Ico
    (fun n ↦ (-1 : ℤ) ^ n * (r.choose n : ℤ)) hle]
  have hz : (∑ n ∈ Finset.Ico (r + 1) N, (-1 : ℤ) ^ n * (r.choose n : ℤ)) = 0 :=
    Finset.sum_eq_zero fun n hn ↦ by
      rw [Nat.choose_eq_zero_of_lt (by have := (Finset.mem_Ico.mp hn).1; omega)]
      simp only [Int.reduceNeg, CharP.cast_eq_zero, mul_zero]
  rw [hz, add_zero]
  exact Int.alternating_sum_range_choose

/-- A disjoint open cover induces a product splitting in every singular homology degree. -/
noncomputable def singularHomologyOpenSplit (R : Type) [CommRing R]
    {X : Type*} [TopologicalSpace X] {U V : Set X}
    (hU : IsOpen U) (hV : IsOpen V) (hcover : U ∪ V = univ) (hd : Disjoint U V) (n : ℕ) :
    (SingularHomology R U n × SingularHomology R V n) ≃ₗ[R] SingularHomology R X n := by
  let : IsEmpty (U ∩ V : Set X) :=
    ⟨fun ⟨x, hx⟩ ↦ Set.disjoint_left.mp hd hx.1 hx.2⟩
  refine LinearEquiv.ofBijective (mayerVietorisOut R U V n) ⟨?_, ?_⟩
  · intro p q hpq
    have h0 : mayerVietorisOut R U V n (p - q) = 0 := by rw [map_sub, hpq, sub_self]
    obtain ⟨c, hc⟩ := (mayerVietoris_exact_mid R hU hV hcover n (p - q)).mp h0
    have : Subsingleton (SingularHomology R (U ∩ V : Set X) n) :=
      isEmpty_singularHomology_subsingleton R n
    rw [Subsingleton.elim c 0, map_zero] at hc
    exact sub_eq_zero.mp hc.symm
  · cases n with
    | zero => exact mayerVietoris_surjective_zero R hU hV hcover
    | succ n =>
      intro z
      have : Subsingleton (SingularHomology R (U ∩ V : Set X) n) :=
        isEmpty_singularHomology_subsingleton R n
      exact (mayerVietoris_exact_right R hU hV hcover n z).mp (Subsingleton.elim _ _)

private def subtypePreimageHomeomorph {X : Type*} [TopologicalSpace X] {A W : Set X}
    (h : A ⊆ W) : ((↑) ⁻¹' A : Set W) ≃ₜ A where
  toFun x := ⟨x.val.val, x.property⟩
  invFun x := ⟨⟨x.val, h x.property⟩, x.property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (continuous_subtypeVal.subtype_mk _).subtype_mk _

/-- Betti numbers add over a finite disjoint family of open subspaces. -/
theorem rationalBetti_iUnion_finset {ι X : Type*} [TopologicalSpace X]
    (part : ι → Set X) (ho : ∀ i, IsOpen (part i))
    (hd : Pairwise (fun i j ↦ Disjoint (part i) (part j)))
    (t : Finset ι) (n : ℕ) (hf : ∀ i ∈ t, Module.Finite ℚ (SingularHomology ℚ (part i) n)) :
    Module.Finite ℚ (SingularHomology ℚ (⋃ i ∈ t, part i) n) ∧
      rationalBetti (⋃ i ∈ t, part i) n = ∑ i ∈ t, rationalBetti (part i) n := by
  classical
  induction t using Finset.induction_on with
  | empty =>
    have hempty : (⋃ i ∈ (∅ : Finset ι), part i) = ∅ := by simp only [Finset.notMem_empty,
        iUnion_of_empty, iUnion_empty]
    rw [hempty, Finset.sum_empty]
    let : Subsingleton (SingularHomology ℚ (∅ : Set X) n) :=
      isEmpty_singularHomology_subsingleton ℚ n
    exact ⟨inferInstance, Module.finrank_eq_zero_of_subsingleton _ _⟩
  | @insert i t hi ih =>
    let A : Set X := part i
    let B : Set X := ⋃ j ∈ t, part j
    let W : Set X := ⋃ j ∈ insert i t, part j
    have heq : W = A ∪ B := by simp only [Finset.set_biUnion_insert, W, A, B]
    have ha : A ⊆ W := heq.symm ▸ subset_union_left
    have hb : B ⊆ W := heq.symm ▸ subset_union_right
    have hAB : Disjoint A B := Set.disjoint_left.mpr fun x hx hy ↦ by
      obtain ⟨j, hmem⟩ := mem_iUnion.mp hy
      obtain ⟨hj, hxj⟩ := mem_iUnion.mp hmem
      exact Set.disjoint_left.mp (hd (by rintro rfl; exact hi hj)) hx hxj
    let A' : Set W := (↑) ⁻¹' A
    let B' : Set W := (↑) ⁻¹' B
    have hA' : IsOpen A' := (ho i).preimage continuous_subtypeVal
    have hB' : IsOpen B' := (isOpen_biUnion fun j _ ↦ ho j).preimage continuous_subtypeVal
    have hW : A' ∪ B' = univ := eq_univ_of_forall fun x ↦ by
      change (x : X) ∈ A ∪ B
      rw [← heq]
      exact x.property
    have hd' : Disjoint A' B' := hAB.preimage _
    obtain ⟨hfinite, hsum⟩ := ih fun j hj ↦ hf j (Finset.mem_insert_of_mem hj)
    let : Module.Finite ℚ (SingularHomology ℚ A n) := hf i (Finset.mem_insert_self i t)
    let : Module.Finite ℚ (SingularHomology ℚ B n) := hfinite
    let eA := Homeomorph.singularHomologyEquiv ℚ (subtypePreimageHomeomorph ha) n
    let eB := Homeomorph.singularHomologyEquiv ℚ (subtypePreimageHomeomorph hb) n
    let e : (SingularHomology ℚ A n × SingularHomology ℚ B n) ≃ₗ[ℚ]
        SingularHomology ℚ W n :=
      (eA.symm.prodCongr eB.symm).trans (singularHomologyOpenSplit ℚ hA' hB' hW hd' n)
    constructor
    · exact Module.Finite.equiv e
    · change rationalBetti W n = _
      calc
        rationalBetti W n = rationalBetti A n + rationalBetti B n := by
          rw [rationalBetti, ← e.finrank_eq, Module.finrank_prod]
          rfl
        _ = ∑ j ∈ insert i t, rationalBetti (part j) n := by
          rw [Finset.sum_insert hi, ← hsum]

/-- The clopen fibre over an index of the path-component quotient. -/
def pathComponentFiber {X : Type*} [TopologicalSpace X] (c : ZerothHomotopy X) : Set X :=
  ZerothHomotopy.mk ⁻¹' {c}

/-- Over the component of a chosen point, the quotient fibre is its path component. -/
theorem pathComponentFiber_mk {X : Type*} [TopologicalSpace X] (x : X) :
    pathComponentFiber (ZerothHomotopy.mk x) = pathComponent x :=
  ZerothHomotopy.preimage_singleton_eq_pathComponent x

/-- The rational Betti number of an Alexandrov space with finitely many path components
is the sum of the Betti numbers of those components, when each is finite-dimensional. -/
theorem rationalBetti_eq_sum_pathComponentFiber {X : Type*} [TopologicalSpace X]
    [AlexandrovDiscrete X] [Fintype (ZerothHomotopy X)] (n : ℕ)
    (hf : ∀ c : ZerothHomotopy X, Module.Finite ℚ (SingularHomology ℚ (pathComponentFiber c) n)) :
    rationalBetti X n = ∑ c : ZerothHomotopy X, rationalBetti (pathComponentFiber c) n := by
  have ho (c : ZerothHomotopy X) : IsOpen (pathComponentFiber c) := by
    obtain ⟨x, rfl⟩ := ZerothHomotopy.mk_surjective c
    rw [pathComponentFiber_mk]
    exact (isClopen_pathComponent x).isOpen
  have hd : Pairwise (fun c d : ZerothHomotopy X ↦
      Disjoint (pathComponentFiber c) (pathComponentFiber d)) := by
    intro c d h
    exact (disjoint_singleton.mpr h).preimage _
  have hcover : (⋃ c ∈ (Finset.univ : Finset (ZerothHomotopy X)), pathComponentFiber c) = univ :=
    eq_univ_of_forall fun x ↦ mem_iUnion.2 ⟨ZerothHomotopy.mk x, mem_iUnion.2
      ⟨Finset.mem_univ _, mem_singleton _⟩⟩
  let e := (Homeomorph.setCongr hcover).trans (Homeomorph.Set.univ X)
  calc
    rationalBetti X n = rationalBetti (⋃ c ∈ (Finset.univ : Finset (ZerothHomotopy X)),
        pathComponentFiber c) n := (Homeomorph.singularHomologyEquiv ℚ e n).finrank_eq.symm
    _ = _ := (rationalBetti_iUnion_finset pathComponentFiber ho hd Finset.univ n
      (fun c _ ↦ hf c)).2

/-- A sharp form of the remaining comparison needed for the Euler obstruction.
Each path component has the rational Betti numbers of a torus of some finite rank.
This contains no assertion about Euler characteristic or H-spaces. -/
def RationalTorusBettiProfiles (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ r : ZerothHomotopy X → ℕ,
    ∀ c : ZerothHomotopy X, ∀ n : ℕ,
      Module.Finite ℚ (SingularHomology ℚ (pathComponentFiber c) n) ∧
      rationalBetti (pathComponentFiber c) n = (r c).choose n

/-- A degree bound can be increased without changing the Euler sum if homology vanishes
above the original bound. -/
theorem rationalEulerSum_eq_of_vanish {X : Type*} [TopologicalSpace X] {N M : ℕ} (h : N ≤ M)
    (hv : ∀ n, N ≤ n → Subsingleton (SingularHomology ℚ X n)) :
    rationalEulerSum X M = rationalEulerSum X N := by
  unfold rationalEulerSum
  rw [← Finset.sum_range_add_sum_Ico _ h]
  have hz : (∑ n ∈ Finset.Ico N M, (-1 : ℤ) ^ n * (rationalBetti X n : ℤ)) = 0 := by
    apply Finset.sum_eq_zero
    intro n hn
    let : Subsingleton (SingularHomology ℚ X n) := hv n (Finset.mem_Ico.mp hn).1
    simp only [Int.reduceNeg, rationalBetti, Module.finrank_eq_zero_of_subsingleton,
        CharP.cast_eq_zero, mul_zero]
  rw [hz, add_zero]

/-- With the component Betti comparison, a finite T₀ H-space has nonzero Euler
characteristic. Stong's theorem supplies a contractible component. -/
theorem not_eulerCharacteristicZeroSpace_of_torusBettiProfiles {X : Type*}
    [TopologicalSpace X] [Finite X] [T0Space X]
    (hbetti : RationalTorusBettiProfiles X) (hh : AdmitsHSpaceStructure X) :
    ¬ EulerCharacteristicZeroSpace X := by
  classical
  let : Finite (ZerothHomotopy X) := Finite.of_surjective _ ZerothHomotopy.mk_surjective
  let : Fintype (ZerothHomotopy X) := Fintype.ofFinite _
  obtain ⟨r, hr⟩ := hbetti
  obtain ⟨x, hx⟩ := exists_contractible_pathComponent hh
  let c := ZerothHomotopy.mk x
  have hz : r c = 0 := by
    have : ContractibleSpace (pathComponent x) := hx
    have hsub : Subsingleton (SingularHomology ℚ (pathComponentFiber c) 1) := by
      rw [show pathComponentFiber c = pathComponent x from pathComponentFiber_mk x]
      exact contractible_singularHomology_subsingleton ℚ (by decide)
    let : Subsingleton (SingularHomology ℚ (pathComponentFiber c) 1) := hsub
    have h := (hr c 1).2
    unfold rationalBetti at h
    rw [Module.finrank_eq_zero_of_subsingleton, Nat.choose_one_right] at h
    exact h.symm
  rintro ⟨N, hvanish, _, heuler⟩
  let M := N + (∑ i : ZerothHomotopy X, r i) + 1
  have hNM : N ≤ M := by dsimp [M]; omega
  have hrM (i : ZerothHomotopy X) : r i < M := by
    have hle : r i ≤ ∑ j : ZerothHomotopy X, r j :=
      Finset.single_le_sum (fun _ _ ↦ Nat.zero_le _) (Finset.mem_univ i)
    dsimp only [M]
    omega
  have hsum : rationalEulerSum X M = ∑ i : ZerothHomotopy X, if r i = 0 then 1 else 0 := by
    unfold rationalEulerSum
    simp_rw [rationalBetti_eq_sum_pathComponentFiber _ (fun i ↦ (hr i _).1), Nat.cast_sum,
      Finset.mul_sum]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro i _
    simp_rw [(hr _ _).2]
    simpa only [rationalEulerSum, rationalBetti_productOfCircles] using
      rationalEulerSum_productOfCircles (r i) M (hrM i)
  have hEulerM : rationalEulerSum X M = 0 :=
    (rationalEulerSum_eq_of_vanish hNM hvanish).trans heuler
  have hle : (if r c = 0 then 1 else 0 : ℤ) ≤
      ∑ i : ZerothHomotopy X, if r i = 0 then 1 else 0 :=
    Finset.single_le_sum (f := fun i ↦ if r i = 0 then (1 : ℤ) else 0)
      (fun i _ ↦ by by_cases hi : r i = 0 <;> simp [hi]) (Finset.mem_univ c)
  rw [hz, ite_eq_left rfl, ← hsum, hEulerM] at hle
  omega

/-- Componentwise homology comparison followed by a torus homotopy model gives the
required Betti profiles. The comparison can come from the finite order complex. -/
theorem rationalTorusBettiProfiles_of_models {X : Type u} [TopologicalSpace X]
    {Y : ZerothHomotopy X → Type u} [∀ c, TopologicalSpace (Y c)]
    (comparison : ∀ c n, Nonempty (SingularHomology ℚ (pathComponentFiber c) n ≃ₗ[ℚ]
      SingularHomology ℚ (Y c) n))
    (torus : ∀ c, ∃ r,
      Nonempty (ContinuousMap.HomotopyEquiv (Y c) (ULift.{u} (ProductOfCircles r)))) :
    RationalTorusBettiProfiles X := by
  classical
  choose r hr using torus
  refine ⟨r, fun c n ↦ ?_⟩
  let e : SingularHomology ℚ (pathComponentFiber c) n ≃ₗ[ℚ]
      SingularHomology ℚ (ProductOfCircles (r c)) n :=
    (comparison c n).some.trans ((homotopyEquivSingularHomologyEquiv ℚ (hr c).some n).trans
      (singularHomologyULiftEquiv ℚ (ProductOfCircles (r c)) n).symm)
  let : Module.Finite ℚ (SingularHomology ℚ (ProductOfCircles (r c)) n) :=
    productOfCircles_finiteHomology _ _
  exact ⟨Module.Finite.equiv e.symm, e.finrank_eq.trans (rationalBetti_productOfCircles _ _)⟩

/-- A finite product of circles is aspherical. -/
theorem productOfCircles_aspherical (r : ℕ) : AsphericalSpace (ProductOfCircles r) := by
  induction r with
  | zero => exact CWComplexes.contractible_aspherical (X := Unit)
  | succ r ih =>
    let : PathConnectedSpace (ProductOfCircles r) := productOfCircles_pathConnected r
    exact (CWComplexes.prod_aspherical_iff (X := Circle) (Y := ProductOfCircles r)).mpr
      ⟨CWManifolds.circle_aspherical, ih⟩

/-- The fundamental group of an r-fold product of circles is the integer lattice of rank r. -/
theorem productOfCircles_fundamentalGroup (r : ℕ) (x : ProductOfCircles r) :
    Nonempty (FundamentalGroup (ProductOfCircles r) x ≃* Multiplicative (Fin r → ℤ)) := by
  induction r with
  | zero =>
    change Unit at x
    let : SimplyConnectedSpace Unit := inferInstance
    have hs : Subsingleton (FundamentalGroup Unit x) := inferInstance
    change Nonempty (FundamentalGroup Unit x ≃* Multiplicative (Fin 0 → ℤ))
    exact ⟨{ toFun := fun _ ↦ 1
             invFun := fun _ ↦ 1
             left_inv := fun _ ↦ hs.elim _ _
             right_inv := fun _ ↦ Subsingleton.elim _ _
             map_mul' := fun _ _ ↦ Subsingleton.elim _ _ }⟩
  | succ r ih =>
    change Circle × ProductOfCircles r at x
    rcases x with ⟨x, y⟩
    obtain ⟨eX⟩ := Circle.nonempty_fundamentalGroup_mulEquiv_int x
    obtain ⟨eY⟩ := ih y
    let finish : Multiplicative ℤ × Multiplicative (Fin r → ℤ) ≃*
        Multiplicative (Fin (r + 1) → ℤ) :=
      { toEquiv := Fin.consEquiv (fun _ ↦ ℤ)
        map_mul' := fun a b ↦ by
          change Fin.cons (α := fun _ : Fin (r + 1) ↦ ℤ)
              (Multiplicative.toAdd (a * b).1) (Multiplicative.toAdd (a * b).2) =
            (fun i ↦ Fin.cons (α := fun _ : Fin (r + 1) ↦ ℤ)
              (Multiplicative.toAdd a.1) (Multiplicative.toAdd a.2) i +
              Fin.cons (α := fun _ : Fin (r + 1) ↦ ℤ)
                (Multiplicative.toAdd b.1) (Multiplicative.toAdd b.2) i)
          funext i
          refine Fin.cases ?_ (fun j ↦ ?_) i
          · simp only [Prod.fst_mul, toAdd_mul, Prod.snd_mul, Fin.cons_zero]
          · simp }
    exact ⟨(CWComplexes.prodFundamentalGroupMulEquiv x y).trans
      ((eX.prodCongr eY).trans finish)⟩

/-- An iterated product of circles is a CW complex. -/
theorem productOfCircles_cwComplex (r : ℕ) : CWComplexSpace (ProductOfCircles r) := by
  induction r with
  | zero =>
    change CWComplexSpace Unit
    exact ⟨inferInstance, ⟨inferInstance⟩⟩
  | succ r ih =>
    let : CWComplexSpace Circle := CWManifolds.circle_cwComplexSpace
    let : CWComplexSpace (ProductOfCircles r) := ih
    exact CWComplexes.prod_cwComplex_of_locallyCompact_left
      (X := Circle) (Y := ProductOfCircles r)

/-- Uniqueness of the connected aspherical CW homotopy type with prescribed fundamental group.
This is the classical CW theorem of uniqueness for K(G,1) spaces. -/
def ConnectedAsphericalCWUniqueness : Prop :=
  ∀ (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    [PathConnectedSpace X] [PathConnectedSpace Y] [CWComplexSpace X] [CWComplexSpace Y]
    [AsphericalSpace X] [AsphericalSpace Y] (x : X) (y : Y),
    Nonempty (FundamentalGroup X x ≃* FundamentalGroup Y y) →
      Nonempty (ContinuousMap.HomotopyEquiv X Y)

/-- The CW uniqueness theorem identifies an aspherical CW complex with lattice fundamental
group with the corresponding product of circles. -/
theorem nonempty_homotopyEquiv_productOfCircles_of_lattice
    (huniq : ConnectedAsphericalCWUniqueness.{u})
    {X : Type u} [TopologicalSpace X] [PathConnectedSpace X] [CWComplexSpace X] [AsphericalSpace X]
    (r : ℕ) (x : X) (hlat : Nonempty (FundamentalGroup X x ≃* Multiplicative (Fin r → ℤ))) :
    Nonempty (ContinuousMap.HomotopyEquiv X (ULift.{u} (ProductOfCircles r))) := by
  let : PathConnectedSpace (ProductOfCircles r) := productOfCircles_pathConnected r
  let e : ULift.{u} (ProductOfCircles r) ≃ₜ ProductOfCircles r := Homeomorph.ulift
  let : PathConnectedSpace (ULift.{u} (ProductOfCircles r)) :=
    e.symm.surjective.pathConnectedSpace e.symm.continuous
  let : CWComplexSpace (ProductOfCircles r) := productOfCircles_cwComplex r
  let : CWComplexSpace (ULift.{u} (ProductOfCircles r)) := cwComplexSpace_of_homeomorph e.symm
  let : AsphericalSpace (ProductOfCircles r) := productOfCircles_aspherical r
  let : AsphericalSpace (ULift.{u} (ProductOfCircles r)) := asphericalSpace_of_homeomorph e.symm
  obtain ⟨elat⟩ := hlat
  obtain ⟨y⟩ := (inferInstance : Nonempty (ULift.{u} (ProductOfCircles r)))
  obtain ⟨etor⟩ := productOfCircles_fundamentalGroup r (e y)
  exact huniq X _ x y ⟨elat.trans (etor.symm.trans (Homeomorph.fundamentalGroupMulEquiv e y).symm)⟩

end TopologyByExample.FiniteT0

end

end _Consolidated_015

-- Source: TopologyByExample.Slices.FiniteT0.Aspherical.ComponentHomology
section _Consolidated_016

/-!
# Homology splits over finitely many clopen components

The binary disjoint-cover comparison iterates to arbitrary finite partitions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set

namespace TopologyByExample.FiniteT0

private def preimageSubtypeHomeomorph {X : Type*} [TopologicalSpace X] {U V : Set X}
    (h : U ⊆ V) : ((↑) ⁻¹' U : Set V) ≃ₜ U where
  toFun x := ⟨x.val.val, x.property⟩
  invFun x := ⟨⟨x.val, h x.property⟩, x.property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (continuous_subtypeVal.subtype_mk _).subtype_mk _

private theorem homology_induction_iUnion {ι X : Type*} [TopologicalSpace X]
    (R : Type) [CommRing R] (n : ℕ) (part : ι → Set X) (ho : ∀ i, IsOpen (part i))
    (hd : Pairwise (fun i j ↦ Disjoint (part i) (part j))) (t : Finset ι)
    (P : Set X → Prop)
    (hzero : P ∅)
    (hstep : ∀ {A B W : Set X}, P A → P B →
      Nonempty ((SingularHomology R A n × SingularHomology R B n) ≃ₗ[R]
        SingularHomology R W n) → P W)
    (hpart : ∀ i ∈ t, P (part i)) : P (⋃ i ∈ t, part i) := by
  classical
  induction t using Finset.induction_on with
  | empty => simpa only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty] using hzero
  | @insert i t hi ih =>
    let A : Set X := part i
    let B : Set X := ⋃ j ∈ t, part j
    let W : Set X := ⋃ j ∈ insert i t, part j
    have heq : W = A ∪ B := by simp only [Finset.set_biUnion_insert, W, A, B]
    have ha : A ⊆ W := heq.symm ▸ subset_union_left
    have hb : B ⊆ W := heq.symm ▸ subset_union_right
    have hAB : Disjoint A B := Set.disjoint_left.mpr fun x hx hy ↦ by
      obtain ⟨j, hmem⟩ := mem_iUnion.mp hy
      obtain ⟨hj, hxj⟩ := mem_iUnion.mp hmem
      exact Set.disjoint_left.mp (hd (by rintro rfl; exact hi hj)) hx hxj
    let A' : Set W := (↑) ⁻¹' A
    let B' : Set W := (↑) ⁻¹' B
    have hA' : IsOpen A' := (ho i).preimage continuous_subtypeVal
    have hB' : IsOpen B' := (isOpen_biUnion fun j _ ↦ ho j).preimage continuous_subtypeVal
    have hW : A' ∪ B' = univ := eq_univ_of_forall fun x ↦ by
      change (x : X) ∈ A ∪ B
      rw [← heq]
      exact x.property
    let eA := Homeomorph.singularHomologyEquiv R (preimageSubtypeHomeomorph ha) n
    let eB := Homeomorph.singularHomologyEquiv R (preimageSubtypeHomeomorph hb) n
    exact hstep (hpart i (Finset.mem_insert_self i t))
      (ih fun j hj ↦ hpart j (Finset.mem_insert_of_mem hj))
      ⟨(eA.symm.prodCongr eB.symm).trans
        (singularHomologyOpenSplit R hA' hB' hW (hAB.preimage _) n)⟩

private theorem pathComponentFiber_partition {X : Type*} [TopologicalSpace X]
    [LocallyPathConnectedSpace X] [Fintype (ZerothHomotopy X)] :
    (∀ c : ZerothHomotopy X, IsOpen (pathComponentFiber c)) ∧
    Pairwise (fun i j : ZerothHomotopy X ↦ Disjoint (pathComponentFiber i) (pathComponentFiber j)) ∧
    (⋃ c ∈ (Finset.univ : Finset (ZerothHomotopy X)), pathComponentFiber c) = univ := by
  have ho (c : ZerothHomotopy X) : IsOpen (pathComponentFiber c) := by
    obtain ⟨x, rfl⟩ := ZerothHomotopy.mk_surjective c
    rw [pathComponentFiber_mk]
    exact (IsClopen.pathComponent x).isOpen
  have hd : Pairwise (fun i j : ZerothHomotopy X ↦
      Disjoint (pathComponentFiber i) (pathComponentFiber j)) := by
    intro i j hij
    exact (Set.disjoint_singleton.mpr hij).preimage _
  have hcover : (⋃ c ∈ (Finset.univ : Finset (ZerothHomotopy X)), pathComponentFiber c) =
      univ := eq_univ_of_forall fun x ↦ by
    exact mem_iUnion.mpr ⟨ZerothHomotopy.mk x, by simp [pathComponentFiber]⟩
  exact ⟨ho, hd, hcover⟩

/-- Positive-degree homology vanishes when it vanishes on each of finitely
many open path components. -/
theorem singularHomology_subsingleton_of_pathComponent {X : Type*}
    [TopologicalSpace X] [LocallyPathConnectedSpace X] [Finite X]
    (R : Type) [CommRing R] (n : ℕ)
    (h : ∀ x : X, Subsingleton (SingularHomology R (pathComponent x) n)) :
    Subsingleton (SingularHomology R X n) := by
  classical
  let : Finite (ZerothHomotopy X) := Finite.of_surjective _ ZerothHomotopy.mk_surjective
  let : Fintype (ZerothHomotopy X) := Fintype.ofFinite _
  obtain ⟨ho, hd, hcover⟩ := pathComponentFiber_partition (X := X)
  have huv := homology_induction_iUnion R n pathComponentFiber ho hd Finset.univ
    (fun S ↦ Subsingleton (SingularHomology R S n))
    (isEmpty_singularHomology_subsingleton R n)
    (fun hA hB ⟨e⟩ ↦ e.surjective.subsingleton)
    (fun c _ ↦ by
      obtain ⟨x, rfl⟩ := ZerothHomotopy.mk_surjective c
      rw [pathComponentFiber_mk]
      exact h x)
  rw [hcover] at huv
  exact (Homeomorph.singularHomologyEquiv R (Homeomorph.Set.univ X) n).surjective.subsingleton

/-- Homology is free when it is free on all of finitely many open path components. -/
theorem singularHomology_free_of_pathComponent {X : Type*}
    [TopologicalSpace X] [LocallyPathConnectedSpace X] [Finite X]
    (R : Type) [CommRing R] (n : ℕ)
    (h : ∀ x : X, Module.Free R (SingularHomology R (pathComponent x) n)) :
    Module.Free R (SingularHomology R X n) := by
  classical
  let : Finite (ZerothHomotopy X) := Finite.of_surjective _ ZerothHomotopy.mk_surjective
  let : Fintype (ZerothHomotopy X) := Fintype.ofFinite _
  obtain ⟨ho, hd, hcover⟩ := pathComponentFiber_partition (X := X)
  have hz : Module.Free R (SingularHomology R (∅ : Set X) n) := by
    have := isEmpty_singularHomology_subsingleton R (X := (∅ : Set X)) n
    exact Module.Free.of_subsingleton _ _
  have huv := homology_induction_iUnion R n pathComponentFiber ho hd Finset.univ
    (fun S ↦ Module.Free R (SingularHomology R S n)) hz
    (fun hA hB ⟨e⟩ ↦ Module.Free.of_equiv e)
    (fun c _ ↦ by
      obtain ⟨x, rfl⟩ := ZerothHomotopy.mk_surjective c
      rw [pathComponentFiber_mk]
      exact h x)
  rw [hcover] at huv
  exact Module.Free.of_equiv (Homeomorph.singularHomologyEquiv R (Homeomorph.Set.univ X) n)

end TopologyByExample.FiniteT0

end

end _Consolidated_016

-- Source: TopologyByExample.Slices.FiniteT0.DecideOrder
section _Consolidated_017

/-!
# Order tests for further properties of finite T₀ spaces

For a partial order with the topology of upper sets, almost discreteness, biconnectedness and
the existence of a dispersion point are read off the order, and for finite T₀ spaces unique
homogeneity is read off the cardinality.

## Main results

* `TopologyByExample.FinitePoset.almostDiscreteSpace_iff_isMax`: exactly one point is not
  maximal.
* `TopologyByExample.FinitePoset.uniquelyHomogeneousSpace_iff`: a finite T₀ space is uniquely
  homogeneous exactly when it is discrete with at most two points.
* `TopologyByExample.FinitePoset.exists_lt_of_isPreconnected`: a preconnected set with two
  points contains two distinct comparable points.
* `TopologyByExample.FinitePoset.hasDispersionPoint_iff`: a dispersion point is a point lying
  in every strict comparability.
* `TopologyByExample.FinitePoset.biconnectedSpace_iff`: a finite connected space is
  biconnected exactly when it has at most three points or some point lies in every strict
  comparability.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open Set Topology

section UpperSet

variable {X : Type*} [PartialOrder X] [TopologicalSpace X] [Topology.IsUpperSet X]

/-- Almost discreteness of the upper set topology: exactly one point is not maximal. -/
theorem almostDiscreteSpace_iff_isMax :
    AlmostDiscreteSpace X ↔ ∃ p : X, ¬IsMax p ∧ ∀ x, x ≠ p → IsMax x := by
  simp only [almostDiscreteSpace_iff, FiniteT0.isOpen_singleton_iff_isMax]

/-- Two comparable points form a preconnected set. -/
theorem isPreconnected_pair_of_le {a b : X} (h : a ≤ b) : IsPreconnected ({a, b} : Set X) := by
  have hsub : ({a, b} : Set X) ⊆ closure {b} := by
    rw [Topology.IsUpperSet.closure_eq_lowerClosure]
    rintro x (rfl | rfl) <;> simp [h]
  exact isPreconnected_singleton.subset_closure (by simp) hsub

/-- Two comparable points, in either order, form a preconnected set. -/
theorem isPreconnected_pair_of_le_or_le {a b : X} (h : a ≤ b ∨ b ≤ a) :
    IsPreconnected ({a, b} : Set X) := by
  rcases h with h | h
  · exact isPreconnected_pair_of_le h
  · rw [pair_comm]
    exact isPreconnected_pair_of_le h

/-- A preconnected set with two distinct points contains two distinct comparable points. -/
theorem exists_lt_of_isPreconnected {s : Set X} (hs : IsPreconnected s) {a b : X} (ha : a ∈ s)
    (hb : b ∈ s) (hab : a ≠ b) : ∃ c ∈ s, ∃ d ∈ s, c < d := by
  by_contra hno
  push Not at hno
  have hU : IsOpen (Ici a) :=
    Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici a)
  have hV : IsOpen {z | ∃ c ∈ s, c ≠ a ∧ c ≤ z} :=
    Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
      fun x y hxy ⟨c, hc, hca, hcx⟩ ↦ ⟨c, hc, hca, hcx.trans hxy⟩
  have hcover : s ⊆ Ici a ∪ {z | ∃ c ∈ s, c ≠ a ∧ c ≤ z} := by
    intro z hz
    by_cases h : z = a
    · exact Or.inl (h ▸ le_refl a)
    · exact Or.inr ⟨z, hz, h, le_rfl⟩
  obtain ⟨z, hzs, hza, c, hc, hca, hcz⟩ :=
    hs _ _ hU hV hcover ⟨a, ha, le_refl a⟩ ⟨b, hb, b, hb, hab.symm, le_rfl⟩
  have haz : a = z := by
    by_contra h
    exact hno a ha z hzs (lt_of_le_of_ne hza h)
  subst haz
  exact hno c hc a hzs (lt_of_le_of_ne hcz hca)

/-- The complement of a point is totally disconnected exactly when every strict comparability
involves that point. -/
theorem isTotallyDisconnected_compl_singleton_iff {p : X} :
    IsTotallyDisconnected ({p}ᶜ : Set X) ↔ ∀ x y : X, x ≠ p → y ≠ p → x ≤ y → x = y := by
  constructor
  · intro h x y hx hy hxy
    have := h {x, y} (insert_subset_iff.mpr ⟨hx, singleton_subset_iff.mpr hy⟩)
      (isPreconnected_pair_of_le hxy)
    exact this (mem_insert x {y}) (mem_insert_of_mem x rfl)
  · intro h t ht htc a ha b hb
    by_contra hab
    obtain ⟨c, hc, d, hd, hcd⟩ := exists_lt_of_isPreconnected htc ha hb hab
    exact hcd.ne (h c d (by simpa using ht hc) (by simpa using ht hd) hcd.le)

/-- A dispersion point of the upper set topology of a connected order is a point involved in
every strict comparability. -/
theorem hasDispersionPoint_iff :
    HasDispersionPoint X ↔
      PreconnectedSpace X ∧ ∃ p : X, ∀ x y : X, x ≠ p → y ≠ p → x ≤ y → x = y := by
  constructor
  · intro h
    obtain ⟨p, hp⟩ := h.exists_point
    exact ⟨h.toPreconnectedSpace, p, isTotallyDisconnected_compl_singleton_iff.mp hp⟩
  · rintro ⟨hc, p, hp⟩
    exact { toPreconnectedSpace := hc,
            exists_point := ⟨p, isTotallyDisconnected_compl_singleton_iff.mpr hp⟩ }

/-- In a connected upper set topology, the union of two disjoint preconnected sets, the first
nonempty, extends to a partition of the space into two preconnected sets. -/
theorem exists_preconnected_partition [Finite X] [PreconnectedSpace X] {A B : Set X}
    (hA : IsPreconnected A) (hB : IsPreconnected B) (hAB : Disjoint A B) (hAne : A.Nonempty) :
    ∃ A' B' : Set X, A ⊆ A' ∧ B ⊆ B' ∧ IsPreconnected A' ∧ IsPreconnected B' ∧
      Disjoint A' B' ∧ A' ∪ B' = univ := by
  induction h : (A ∪ B)ᶜ.ncard using Nat.strong_induction_on generalizing A B with
  | _ k ih =>
  by_cases hfull : A ∪ B = univ
  · exact ⟨A, B, subset_rfl, subset_rfl, hA, hB, hAB, hfull⟩
  obtain ⟨x, hx, y, hy, hxy⟩ : ∃ x ∉ A ∪ B, ∃ y ∈ A ∪ B, x ≤ y ∨ y ≤ x := by
    by_contra hno
    push Not at hno
    have hopen : IsOpen (A ∪ B) := by
      refine Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun a b hab ha ↦ ?_
      by_contra hb
      exact (hno b hb a ha).2 hab
    have hclosed : IsClosed (A ∪ B) := by
      refine Topology.IsUpperSet.isClosed_iff_isLower.mpr fun a b hab ha ↦ ?_
      by_contra hb
      exact (hno b hb a ha).1 hab
    rcases isClopen_iff.mp ⟨hclosed, hopen⟩ with h | h
    · obtain ⟨a, ha⟩ := hAne
      exact (h ▸ Or.inl ha : a ∈ (∅ : Set X))
    · exact hfull h
  have hpair := isPreconnected_pair_of_le_or_le hxy
  have hlt (A' : Set X) (hA' : A ∪ B ⊆ A') (hxA' : x ∈ A') : A'ᶜ.ncard < k := by
    rw [← h]
    refine Set.ncard_lt_ncard ?_ (Set.toFinite _)
    refine ⟨compl_subset_compl.mpr hA', fun hsub ↦ ?_⟩
    exact hsub hx hxA'
  have hxA : x ∉ A := fun h ↦ hx (Or.inl h)
  have hxB : x ∉ B := fun h ↦ hx (Or.inr h)
  rcases hy with hyA | hyB
  · have hA2 : IsPreconnected (A ∪ {x, y}) := hA.union y hyA (by simp) hpair
    have hdisj : Disjoint (A ∪ {x, y}) B := by
      refine disjoint_union_left.mpr ⟨hAB, ?_⟩
      rw [disjoint_insert_left, disjoint_singleton_left]
      exact ⟨hxB, hAB.notMem_of_mem_left hyA⟩
    obtain ⟨A', B', h1, h2, h3, h4, h5, h6⟩ :=
      ih _ (hlt _ (by intro z hz; rcases hz with hz | hz <;> simp [hz]) (by simp))
        hA2 hB hdisj (hAne.mono subset_union_left) rfl
    exact ⟨A', B', subset_union_left.trans h1, h2, h3, h4, h5, h6⟩
  · have hB2 : IsPreconnected (B ∪ {x, y}) := hB.union y hyB (by simp) hpair
    have hdisj : Disjoint A (B ∪ {x, y}) := by
      refine disjoint_union_right.mpr ⟨hAB, ?_⟩
      rw [disjoint_insert_right, disjoint_singleton_right]
      exact ⟨hxA, hAB.symm.notMem_of_mem_left hyB⟩
    obtain ⟨A', B', h1, h2, h3, h4, h5, h6⟩ :=
      ih _ (hlt _ (by intro z hz; rcases hz with hz | hz <;> simp [hz]) (by simp))
        hA hB2 hdisj hAne rfl
    exact ⟨A', B', h1, subset_union_left.trans h2, h3, h4, h5, h6⟩

/-- A symmetric irreflexive relation in which no point meets every related pair, every point is
related to some point, and there are at least four points, has two disjoint related pairs. -/
theorem exists_disjoint_pairs {α : Type*} (R : α → α → Prop) (hsymm : ∀ x y, R x y → R y x)
    (hirr : ∀ x, ¬R x x) (hstar : ∀ p, ∃ x y, R x y ∧ x ≠ p ∧ y ≠ p)
    (hiso : ∀ v, ∃ w, R v w) (h4 : ∀ a b c : α, ∃ v, v ≠ a ∧ v ≠ b ∧ v ≠ c) (x₀ : α) :
    ∃ a b c d, R a b ∧ R c d ∧ a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d := by
  by_contra H
  have hmeet : ∀ a b c d, R a b → R c d → a = c ∨ a = d ∨ b = c ∨ b = d := by
    intro a b c d hab hcd
    by_contra hne
    push Not at hne
    exact H ⟨a, b, c, d, hab, hcd, hne.1, hne.2.1, hne.2.2.1, hne.2.2.2⟩
  have hne : ∀ x y, R x y → x ≠ y := fun x y h e ↦ hirr x (e ▸ h)
  obtain ⟨a, b, hab, -, -⟩ := hstar x₀
  -- an edge `b c` avoiding `a`
  obtain ⟨c, hbc, hca⟩ : ∃ c, R b c ∧ c ≠ a := by
    obtain ⟨x, y, hxy, hxa, hya⟩ := hstar a
    rcases hmeet a b x y hab hxy with h | h | h | h
    · exact absurd h.symm hxa
    · exact absurd h.symm hya
    · subst h; exact ⟨y, hxy, hya⟩
    · subst h; exact ⟨x, hsymm _ _ hxy, hxa⟩
  -- an edge `a d` avoiding `b`; it must be `a c`
  have hac : R a c := by
    obtain ⟨x, y, hxy, hxb, hyb⟩ := hstar b
    have hab' := hne a b hab
    have hbc' := hne b c hbc
    rcases hmeet a b x y hab hxy with h | h | h | h
    · subst h
      rcases hmeet b c a y hbc hxy with h' | h' | h' | h'
      · exact absurd h' hab'.symm
      · exact absurd h'.symm hyb
      · exact absurd h' hca
      · exact h' ▸ hxy
    · subst h
      rcases hmeet b c x a hbc hxy with h' | h' | h' | h'
      · exact absurd h'.symm hxb
      · exact absurd h' hab'.symm
      · exact h' ▸ hsymm _ _ hxy
      · exact absurd h' hca
    · exact absurd h.symm hxb
    · exact absurd h.symm hyb
  obtain ⟨v, hva, hvb, hvc⟩ := h4 a b c
  obtain ⟨w, hvw⟩ := hiso v
  have h1 := hmeet a b v w hab hvw
  have h2 := hmeet b c v w hbc hvw
  have h3 := hmeet a c v w hac hvw
  have := hne a b hab
  have := hne b c hbc
  have := hne a c hac
  grind

/-- A finite connected upper set topology is biconnected exactly when it has at most three
points or some point is involved in every strict comparability. -/
theorem biconnectedSpace_iff [Finite X] :
    BiconnectedSpace X ↔ PreconnectedSpace X ∧
      (Nat.card X ≤ 3 ∨ ∃ p : X, ∀ x y : X, x ≠ p → y ≠ p → x ≤ y → x = y) := by
  classical
  have _ := Fintype.ofFinite X
  constructor
  · intro hb
    refine ⟨hb.toPreconnectedSpace, ?_⟩
    by_contra hno
    push Not at hno
    obtain ⟨h4, hstar⟩ := hno
    let R : X → X → Prop := fun x y ↦ x ≠ y ∧ (x ≤ y ∨ y ≤ x)
    have hfour : ∀ a b c : X, ∃ v, v ≠ a ∧ v ≠ b ∧ v ≠ c := by
      intro a b c
      by_contra hv
      push Not at hv
      have hsub : (Finset.univ : Finset X) ⊆ {a, b, c} := fun v _ ↦ by
        by_cases h1 : v = a
        · simp only [h1, Finset.mem_insert, Finset.mem_singleton, true_or]
        by_cases h2 : v = b
        · simp only [h2, Finset.mem_insert, Finset.mem_singleton, true_or, or_true]
        simp only [hv v h1 h2, Finset.mem_insert, Finset.mem_singleton, or_true]
      have := (Finset.card_le_card hsub).trans Finset.card_le_three
      rw [Finset.card_univ, ← Nat.card_eq_fintype_card] at this
      omega
    have hiso : ∀ v : X, ∃ w, R v w := by
      intro v
      by_contra hw
      push Not at hw
      have hopen : IsOpen ({v} : Set X) := by
        refine Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun a b hab ha ↦ ?_
        rw [mem_singleton_iff] at ha ⊢
        subst ha
        by_contra hb
        exact hw b ⟨Ne.symm hb, Or.inl hab⟩
      have hclosed : IsClosed ({v} : Set X) := by
        refine Topology.IsUpperSet.isClosed_iff_isLower.mpr fun a b hab ha ↦ ?_
        rw [mem_singleton_iff] at ha ⊢
        subst ha
        by_contra hb
        exact hw b ⟨Ne.symm hb, Or.inr hab⟩
      rcases isClopen_iff.mp ⟨hclosed, hopen⟩ with h | h
      · exact (singleton_nonempty v).ne_empty h
      · obtain ⟨a, -, -, ha⟩ := hfour v v v
        exact ha (h ▸ mem_univ a : a ∈ ({v} : Set X))
    obtain ⟨x₀⟩ : Nonempty X := Finite.card_pos_iff.mp (by omega)
    obtain ⟨a, b, c, d, hab, hcd, hac, had, hbc, hbd⟩ := exists_disjoint_pairs R
      (fun x y h ↦ ⟨h.1.symm, h.2.symm⟩) (fun x h ↦ h.1 rfl)
      (fun p ↦ by
        obtain ⟨x, y, hx, hy, hxy, hne⟩ := hstar p
        exact ⟨x, y, ⟨hne, Or.inl hxy⟩, hx, hy⟩)
      hiso hfour x₀
    have hdisj : Disjoint ({a, b} : Set X) {c, d} := by
      simp only [disjoint_insert_right, mem_insert_iff, Ne.symm hac, mem_singleton_iff,
          Ne.symm hbc, or_self, not_false_eq_true, disjoint_singleton_right, Ne.symm had,
          Ne.symm hbd, and_self]
    obtain ⟨A', B', h1, h2, h3, h4', h5, h6⟩ := exists_preconnected_partition
      (isPreconnected_pair_of_le_or_le hab.2) (isPreconnected_pair_of_le_or_le hcd.2) hdisj
      (insert_nonempty a {b})
    rcases hb.partition_subsingleton A' B' h3 h4' h5 h6 with h | h
    · exact hab.1 (h (h1 (mem_insert a {b})) (h1 (mem_insert_of_mem a rfl)))
    · exact hcd.1 (h (h2 (mem_insert c {d})) (h2 (mem_insert_of_mem c rfl)))
  · rintro ⟨hc, h⟩
    refine { toPreconnectedSpace := hc, partition_subsingleton := fun s t hs ht hst _ ↦ ?_ }
    by_contra hne
    rw [not_or, Set.not_subsingleton_iff, Set.not_subsingleton_iff] at hne
    obtain ⟨⟨a, ha, b, hb, hab⟩, ⟨c, hc', d, hd, hcd⟩⟩ := hne
    rcases h with h | ⟨p, hp⟩
    · have hac : a ≠ c := fun e ↦ hst.notMem_of_mem_left ha (e ▸ hc')
      have had : a ≠ d := fun e ↦ hst.notMem_of_mem_left ha (e ▸ hd)
      have hbc : b ≠ c := fun e ↦ hst.notMem_of_mem_left hb (e ▸ hc')
      have hbd : b ≠ d := fun e ↦ hst.notMem_of_mem_left hb (e ▸ hd)
      have hcard : ({a, b, c, d} : Finset X).card = 4 := by
        rw [Finset.card_insert_of_notMem (by simp [hab, hac, had]),
          Finset.card_insert_of_notMem (by simp [hbc, hbd]), Finset.card_pair hcd]
      have := hcard ▸ Finset.card_le_univ ({a, b, c, d} : Finset X)
      rw [← Nat.card_eq_fintype_card] at this
      omega
    · have hmem (u : Set X) (hu : IsPreconnected u) (x y : X) (hx : x ∈ u) (hy : y ∈ u)
          (hxy : x ≠ y) : p ∈ u := by
        obtain ⟨e, he, f, hf, hef⟩ := exists_lt_of_isPreconnected hu hx hy hxy
        by_contra hpu
        exact hef.ne (hp e f (fun h ↦ hpu (h ▸ he)) (fun h ↦ hpu (h ▸ hf)) hef.le)
      exact hst.notMem_of_mem_left (hmem s hs a b ha hb hab) (hmem t ht c d hc' hd hcd)

end UpperSet

section Topological

variable {X : Type*} [TopologicalSpace X] [T0Space X] [Finite X]

/-- A finite T₀ space is uniquely homogeneous exactly when it is discrete with at most two
points. -/
theorem uniquelyHomogeneousSpace_iff :
    UniquelyHomogeneousSpace X ↔ DiscreteTopology X ∧ Nat.card X ≤ 2 := by
  classical
  constructor
  · intro h
    have hhom : HomogeneousSpace X := ⟨fun x y ↦ (h.out x y).exists⟩
    have hd := FiniteT0.homogeneousSpace_iff_discreteTopology.mp hhom
    refine ⟨hd, ?_⟩
    by_contra hc
    push Not at hc
    rw [← Set.ncard_univ, Set.two_lt_ncard_iff] at hc
    obtain ⟨x, y, z, -, -, -, hxy, hxz, hyz⟩ := hc
    let e : X ≃ₜ X := ⟨Equiv.swap y z, continuous_of_discreteTopology,
      continuous_of_discreteTopology⟩
    have he : e x = x := Equiv.swap_apply_of_ne_of_ne hxy hxz
    have := (h.out x x).unique (y₂ := Homeomorph.refl X) he rfl
    have hy := congrArg (fun f : X ≃ₜ X ↦ f y) this
    simp only [Homeomorph.refl_apply] at hy
    exact hyz (Equiv.swap_apply_left y z ▸ hy).symm
  · rintro ⟨hd, hc⟩
    refine ⟨fun x y ↦ ⟨⟨Equiv.swap x y, continuous_of_discreteTopology,
      continuous_of_discreteTopology⟩, Equiv.swap_apply_left x y, fun k hk ↦ ?_⟩⟩
    ext z
    change k z = Equiv.swap x y z
    by_cases hz : z = x
    · subst hz
      rw [hk, Equiv.swap_apply_left]
    · have h1 : k z ≠ y := fun e ↦ hz (k.injective (e.trans hk.symm))
      have h2 : Equiv.swap x y z ≠ y := fun e ↦
        hz ((Equiv.swap x y).injective (e.trans (Equiv.swap_apply_left x y).symm))
      by_contra h3
      have : 2 < (univ : Set X).ncard :=
        (Set.two_lt_ncard_iff (s := univ)).mpr ⟨y, k z, Equiv.swap x y z, mem_univ _,
          mem_univ _, mem_univ _, Ne.symm h1, Ne.symm h2, h3⟩
      rw [Set.ncard_univ] at this
      omega

end Topological

end TopologyByExample.FinitePoset

end

end _Consolidated_017
