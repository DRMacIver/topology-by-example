/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.Aspherical.Boundary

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
  nonneg j := by simp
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
  | empty => simp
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
  simp [concreteBoundary_single, Fin.sum_univ_two]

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
    simp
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
