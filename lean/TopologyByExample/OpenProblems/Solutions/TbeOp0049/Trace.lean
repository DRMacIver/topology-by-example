/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Convex.Contractible
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# Fixed points from controlled singular chains

We use a finite-rank trace on free modules with possibly infinite bases. For a
contractible space the contraction gives a recurrence for traces of chain maps.
The constant singular simplices contribute in cancelling pairs in positive degrees.
A sufficiently controlled chain map forces a diagonal entry for the induced action
of any self-map, hence a fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder

open Set Function Convexity CategoryTheory AlgebraicTopology

variable {R : Type} [CommRing R]

section Trace

variable {I J K : Type}

/-- A common finite set of basis elements supports all outputs. -/
def FiniteOutput (A : (I →₀ R) →ₗ[R] (J →₀ R)) : Prop :=
  ∃ s : Finset J, ∀ x, (A x).support ⊆ s

/-- Matrix multiplication with an explicitly bounded summation domain. -/
private theorem coord_apply (A : (I →₀ R) →ₗ[R] (J →₀ R))
    (x : I →₀ R) {s : Finset I} (hs : x.support ⊆ s) (j : J) :
    A x j = ∑ i ∈ s, x i * A (Finsupp.single i 1) j := by
  have hx : x = ∑ i ∈ s, x i • Finsupp.single i (1 : R) := by
    simpa [Finsupp.smul_single] using (x.sum_single.symm.trans
      (x.sum_of_support_subset hs Finsupp.single (fun _ _ ↦ Finsupp.single_zero _)))
  conv_lhs => rw [hx]
  simp only [map_sum, map_smul, Finsupp.coe_finsetSum, Finset.sum_apply, Finsupp.smul_apply,
    smul_eq_mul]

/-- Postcomposition preserves finite output. -/
theorem FiniteOutput.post {A : (I →₀ R) →ₗ[R] (J →₀ R)} (ha : FiniteOutput A)
    (B : (J →₀ R) →ₗ[R] (K →₀ R)) : FiniteOutput (B.comp A) := by
  classical
  obtain ⟨s, hs⟩ := ha
  refine ⟨s.biUnion fun j ↦ (B (Finsupp.single j 1)).support, fun x k hk ↦ ?_⟩
  by_contra h
  apply Finsupp.mem_support_iff.mp hk
  rw [LinearMap.comp_apply, coord_apply B _ (hs x)]
  refine Finset.sum_eq_zero fun j hj ↦ mul_eq_zero_of_right _ ?_
  exact Finsupp.notMem_support_iff.mp (fun hk' ↦ h (Finset.mem_biUnion.mpr ⟨j, hj, hk'⟩))

/-- Precomposition preserves finite output. -/
theorem FiniteOutput.pre {A : (J →₀ R) →ₗ[R] (K →₀ R)} (ha : FiniteOutput A)
    (B : (I →₀ R) →ₗ[R] (J →₀ R)) : FiniteOutput (A.comp B) :=
  ha.imp fun _ hs x ↦ hs (B x)

/-- A sum of two maps with finite output has finite output. -/
theorem FiniteOutput.add {A B : (I →₀ R) →ₗ[R] (J →₀ R)}
    (ha : FiniteOutput A) (hb : FiniteOutput B) : FiniteOutput (A + B) := by
  classical
  obtain ⟨s, hs⟩ := ha
  obtain ⟨t, ht⟩ := hb
  exact ⟨s ∪ t, fun x ↦ Finsupp.support_add.trans (Finset.union_subset_union (hs x) (ht x))⟩

/-- The diagonal sum in the canonical basis, used for maps of finite output. -/
private def diagonalSum (A : (I →₀ R) →ₗ[R] (I →₀ R)) : R :=
  ∑ᶠ i, A (Finsupp.single i 1) i

private theorem diag_finite {A : (I →₀ R) →ₗ[R] (I →₀ R)} (ha : FiniteOutput A) :
    HasFiniteSupport (fun i ↦ A (Finsupp.single i 1) i) := by
  obtain ⟨s, hs⟩ := ha
  exact s.finite_toSet.subset fun _ hi ↦ hs _ (Finsupp.mem_support_iff.mpr hi)

private theorem diagonalSum_add {A B : (I →₀ R) →ₗ[R] (I →₀ R)} (ha : FiniteOutput A)
    (hb : FiniteOutput B) : diagonalSum (A + B) = diagonalSum A + diagonalSum B :=
  finsum_add_distrib (diag_finite ha) (diag_finite hb)

private theorem diagonalSum_comp {A : (I →₀ R) →ₗ[R] (J →₀ R)} (ha : FiniteOutput A)
    (B : (J →₀ R) →ₗ[R] (I →₀ R)) :
    diagonalSum (B.comp A) = diagonalSum (A.comp B) := by
  classical
  obtain ⟨s, hs⟩ := ha
  let t := s.biUnion fun j ↦ (B (Finsupp.single j 1)).support
  have ht (j : J) (hj : j ∈ s) : (B (Finsupp.single j 1)).support ⊆ t :=
    fun _ hk ↦ Finset.mem_biUnion.mpr ⟨j, hj, hk⟩
  have hleft : support (fun i ↦ B (A (Finsupp.single i 1)) i) ⊆ t := by
    apply support_subset_iff'.mpr
    intro i hi
    rw [coord_apply B _ (hs _)]
    refine Finset.sum_eq_zero fun j hj ↦ mul_eq_zero_of_right _ ?_
    exact Finsupp.notMem_support_iff.mp fun hk ↦ hi (ht j hj hk)
  have hright : support (fun j ↦ A (B (Finsupp.single j 1)) j) ⊆ s :=
    fun _ hj ↦ hs _ (Finsupp.mem_support_iff.mpr hj)
  unfold diagonalSum
  simp only [LinearMap.comp_apply]
  rw [finsum_eq_sum_of_support_subset _ hleft, finsum_eq_sum_of_support_subset _ hright]
  simp_rw [fun i ↦ coord_apply B _ (hs (Finsupp.single i 1)) i]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun j hj ↦ ?_
  rw [coord_apply A _ (ht j hj)]
  exact Finset.sum_congr rfl fun _ _ ↦ mul_comm _ _

end Trace

section Chains

variable {X : Type} [TopologicalSpace X]

/-- The linear maps between successive degrees coming from a topological homotopy. -/
theorem concrete_homotopy (R : Type) [CommRing R] {Y : Type} [TopologicalSpace Y]
    {f g : C(X, Y)}
    (h : f.Homotopic g) :
    ∃ H : ∀ n, ConcreteChain R X n →ₗ[R] ConcreteChain R Y (n + 1),
      concreteMapChain R f 0 =
        (concreteBoundary R Y 0).comp (H 0) + concreteMapChain R g 0 ∧
      ∀ n, concreteMapChain R f (n + 1) =
        (H n).comp (concreteBoundary R X n) +
          (concreteBoundary R Y (n + 1)).comp (H (n + 1)) + concreteMapChain R g (n + 1) := by
  obtain ⟨h⟩ := h
  let e := singularChainComplexIsoConcrete R X
  let e' := singularChainComplexIsoConcrete R Y
  have h' : Homotopy (concreteSingularChainMap R f) (concreteSingularChainMap R g) := by
    have K := TopCat.Homotopy.singularChainComplexFunctorObjMap
      (f := TopCat.ofHom f) (g := TopCat.ofHom g) h (ModuleCat.of R (ULift.{0} R))
    have L := (K.compRight e'.hom).compLeft e.inv
    dsimp only [e, e'] at L
    rw [singularChainComplexIsoConcrete_naturality, singularChainComplexIsoConcrete_naturality,
      Iso.inv_hom_id_assoc, Iso.inv_hom_id_assoc] at L
    exact L
  refine ⟨fun n ↦ (h'.hom n (n + 1)).hom, ?_, ?_⟩
  · have h0 := h'.comm 0
    rw [Homotopy.dNext_zero_chainComplex, zero_add, Homotopy.prevD_chainComplex,
      concreteSingularChainComplex_d_succ] at h0
    exact congrArg ModuleCat.Hom.hom h0
  · intro n
    have hn := h'.comm (n + 1)
    rw [Homotopy.dNext_succ_chainComplex, Homotopy.prevD_chainComplex,
      concreteSingularChainComplex_d_succ, concreteSingularChainComplex_d_succ] at hn
    exact congrArg ModuleCat.Hom.hom hn

/-- The constant simplex in degree `n`. -/
private def pt (x : X) (n : ℕ) : C(StdSimplex ℝ (Fin (n + 1)), X) :=
  ContinuousMap.const _ x

private theorem constant_range (x : X) (n : ℕ) (c : ConcreteChain R X n) :
    ∃ r, concreteMapChain R (ContinuousMap.const X x) n c = Finsupp.single (pt x n) r := by
  induction c using Finsupp.induction_linear with
  | zero => exact ⟨0, by simp⟩
  | add a b ha hb =>
    obtain ⟨u, hu⟩ := ha
    obtain ⟨v, hv⟩ := hb
    exact ⟨u + v, by rw [map_add, hu, hv, Finsupp.single_add]⟩
  | single s r =>
    exact ⟨r, by rw [concreteMapChain_single]; rfl⟩

private theorem boundary_constant (x : X) (n : ℕ) (r : R) :
    concreteBoundary R X (2 * n + 1) (Finsupp.single (pt x (2 * n + 2)) r) =
      Finsupp.single (pt x (2 * n + 1)) r := by
  rw [concreteBoundary_single]
  change (∑ i : Fin (2 * n + 3), (-1 : R) ^ i.val •
    Finsupp.single (pt x (2 * n + 1)) r) = _
  rw [← Finset.sum_smul, Fin.sum_neg_one_pow, ite_eq_right (by simp [Nat.even_iff]), one_smul]

/-- A degree-preserving endomorphism of the singular chains, vanishing in high degrees
and with finite output in the remaining degrees. The condition with the constant map
is preservation of the augmentation on zero-chains. -/
structure FiniteChainMap (R X : Type) [CommRing R] [TopologicalSpace X] where
  /-- Action on the chains in a given degree. -/
  map : ∀ n, ConcreteChain R X n →ₗ[R] ConcreteChain R X n
  /-- The action commutes with the boundary. -/
  comm : ∀ n, (concreteBoundary R X n).comp (map (n + 1)) =
    (map n).comp (concreteBoundary R X n)
  /-- Each degree has a common finite supporting set. -/
  finite : ∀ n, FiniteOutput (map n)
  /-- Only finitely many degrees contribute. -/
  cutoff : ∃ N, ∀ n ≥ N, map n = 0
  /-- The sum of the coefficients of a zero-chain is preserved. -/
  aug : ∀ x : X, (concreteMapChain R (ContinuousMap.const X x) 0).comp (map 0) =
    concreteMapChain R (ContinuousMap.const X x) 0

namespace FiniteChainMap

variable (B : FiniteChainMap R X)

private theorem constant_trace (x : X) (n : ℕ) :
    diagonalSum ((concreteMapChain R (ContinuousMap.const X x) n).comp (B.map n)) =
      concreteMapChain R (ContinuousMap.const X x) n
        (B.map n (Finsupp.single (pt x n) 1)) (pt x n) := by
  unfold diagonalSum
  refine finsum_eq_single _ (pt x n) ?_
  intro s hs
  rw [LinearMap.comp_apply]
  obtain ⟨r, hr⟩ := constant_range x n (B.map n (Finsupp.single s 1))
  rw [hr, Finsupp.single_eq_of_ne hs]

/-- Adjacent positive odd and even dimensions of the constant chain map contribute
equal traces. -/
private theorem constant_trace_pair (x : X) (n : ℕ) :
    diagonalSum ((concreteMapChain R (ContinuousMap.const X x) (2 * n + 2)).comp
      (B.map (2 * n + 2))) =
    diagonalSum ((concreteMapChain R (ContinuousMap.const X x) (2 * n + 1)).comp
      (B.map (2 * n + 1))) := by
  let a := ContinuousMap.const X x
  let k := 2 * n + 1
  have h : (concreteBoundary R X k).comp
      ((concreteMapChain R a (k + 1)).comp (B.map (k + 1))) =
      ((concreteMapChain R a k).comp (B.map k)).comp (concreteBoundary R X k) := by
    rw [← LinearMap.comp_assoc, concreteBoundary_comp_mapChain, LinearMap.comp_assoc,
      B.comm, LinearMap.comp_assoc]
  have he := LinearMap.congr_fun h (Finsupp.single (pt x (k + 1)) 1)
  dsimp only [LinearMap.comp_apply, k, a] at he
  obtain ⟨r, hr⟩ := constant_range x (2 * n + 2)
    (B.map (2 * n + 2) (Finsupp.single (pt x (2 * n + 2)) 1))
  rw [hr, boundary_constant, boundary_constant] at he
  rw [B.constant_trace, B.constant_trace, hr, ← he,
    Finsupp.single_eq_same, Finsupp.single_eq_same]

/-- A finite-rank chain map preserving the augmentation has a nonzero diagonal entry
after pushforward by a nullhomotopic map. -/
theorem exists_nonzero_diagonal [Nontrivial R] {f : C(X, X)} (hf : f.Nullhomotopic) :
    ∃ (n : ℕ) (s : C(StdSimplex ℝ (Fin (n + 1)), X)),
      concreteMapChain R f n (B.map n (Finsupp.single s 1)) s ≠ 0 := by
  obtain ⟨x, hx⟩ := hf
  obtain ⟨H, h0, hs⟩ := concrete_homotopy R hx
  by_contra! h
  have hzero (n : ℕ) : diagonalSum ((concreteMapChain R f n).comp (B.map n)) = 0 := by
    simp [diagonalSum, h]
  let d := concreteBoundary R X
  let K := fun n ↦ (H n).comp (B.map n)
  let A := fun n ↦ (concreteMapChain R (ContinuousMap.const X x) n).comp (B.map n)
  let t := fun n ↦ diagonalSum ((d n).comp (K n))
  have hK (n : ℕ) : FiniteOutput (K n) := (B.finite n).post _
  have hA (n : ℕ) : FiniteOutput (A n) := (B.finite n).post _
  have ht : t 0 + 1 = 0 := by
    have he := hzero 0
    rw [h0, LinearMap.add_comp, LinearMap.comp_assoc] at he
    change diagonalSum ((d 0).comp (K 0) + A 0) = 0 at he
    rw [diagonalSum_add ((hK 0).post _) (hA 0)] at he
    have ha : diagonalSum (A 0) = 1 := by
      unfold A
      rw [B.constant_trace]
      have ha := LinearMap.congr_fun (B.aug x) (Finsupp.single (pt x 0) 1)
      rw [LinearMap.comp_apply, concreteMapChain_single] at ha
      rw [ha]
      exact Finsupp.single_eq_same
    rw [ha] at he
    exact he
  have hsucc (n : ℕ) : t n + t (n + 1) + diagonalSum (A (n + 1)) = 0 := by
    have he := hzero (n + 1)
    rw [hs, LinearMap.add_comp, LinearMap.add_comp, LinearMap.comp_assoc, B.comm] at he
    change diagonalSum ((K n).comp (d n) + (d (n + 1)).comp (K (n + 1)) + A (n + 1)) = 0 at he
    have hl := (hK n).pre (d n)
    have hr := (hK (n + 1)).post (d (n + 1))
    rw [diagonalSum_add (hl.add hr) (hA _), diagonalSum_add hl hr,
      ← diagonalSum_comp (hK n)] at he
    exact he
  have hpair (n : ℕ) : t (2 * n + 2) = t (2 * n) := by
    have he : diagonalSum (A (2 * n + 2)) = diagonalSum (A (2 * n + 1)) :=
      B.constant_trace_pair x n
    have h1 := hsucc (2 * n)
    have h2 := hsucc (2 * n + 1)
    rw [he, add_comm (t (2 * n + 1))] at h2
    exact add_right_cancel (add_right_cancel (h2.trans h1.symm))
  have heven (n : ℕ) : t (2 * n) = t 0 := by
    induction n with
    | zero => rfl
    | succ n ih => rw [Nat.mul_succ, hpair, ih]
  obtain ⟨N, hN⟩ := B.cutoff
  have hempty : t (2 * N) = 0 := by
    simp [t, K, hN (2 * N) (by omega), diagonalSum]
  rw [← heven N, hempty, zero_add] at ht
  exact one_ne_zero ht

/-- A nonzero coefficient witnesses the return of an output simplex to the input
simplex under the continuous map. -/
theorem exists_return [Nontrivial R] {f : C(X, X)} (hf : f.Nullhomotopic) :
    ∃ (n : ℕ) (t : C(StdSimplex ℝ (Fin (n + 1)), X)),
      B.map n (Finsupp.single (f.comp t) 1) t ≠ 0 := by
  obtain ⟨n, s, hs⟩ := B.exists_nonzero_diagonal hf
  let c := B.map n (Finsupp.single s 1)
  rw [coord_apply (concreteMapChain R f n) c (Finset.Subset.refl _)] at hs
  obtain ⟨t, ht, hne⟩ := Finset.exists_ne_zero_of_sum_ne_zero hs
  have hst : s = f.comp t := by
    by_contra h
    rw [concreteMapChain_single, Finsupp.single_eq_of_ne h, mul_zero] at hne
    exact hne rfl
  exact ⟨n, t, hst ▸ Finsupp.mem_support_iff.mp ht⟩

/-- An output simplex need only approach the input simplex at one common parameter. -/
def Controlled (W : Set (X × X)) : Prop :=
  ∀ n (s t : C(StdSimplex ℝ (Fin (n + 1)), X)),
    B.map n (Finsupp.single s 1) t ≠ 0 → ∃ u, (s u, t u) ∈ W

end FiniteChainMap

/-- The approximation property needed for the finite-rank trace argument. There is no
homotopy assumption on the approximating chain maps. -/
def ChainApproximation (R X : Type) [CommRing R] [TopologicalSpace X] : Prop :=
  ∀ W : Set (X × X), IsOpen W → diagonal X ⊆ W →
    ∃ B : FiniteChainMap R X, B.Controlled W

/-- For contractible Hausdorff spaces controlled finite chain maps force fixed points. -/
theorem fixedPoint_of_chainApproximation [T2Space X] [ContractibleSpace X] [Nontrivial R]
    (h : ChainApproximation R X) (f : X → X) (hf : Continuous f) : ∃ x, f x = x := by
  by_contra! hfree
  let W := {p : X × X | f p.2 ≠ p.1}
  have ho : IsOpen W := isOpen_ne_fun (hf.comp continuous_snd) continuous_fst
  have hw : diagonal X ⊆ W := fun p hp hfp ↦ hfree p.2 (hfp.trans (mem_diagonal_iff.mp hp))
  obtain ⟨B, hb⟩ := h W ho hw
  let F : C(X, X) := ⟨f, hf⟩
  have hn : F.Nullhomotopic := (id_nullhomotopic X).comp_left F
  obtain ⟨n, t, ht⟩ := B.exists_return hn
  obtain ⟨u, hu⟩ := hb n (F.comp t) t ht
  exact hu rfl

end Chains

end TopologyByExample.OpenProblems.Schauder
