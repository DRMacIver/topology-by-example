/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.CWTorus
public import TopologyByExample.Theorems.TinyBundle041
import all TopologyByExample.Theorems.SingularHomologySubdivision
public import TopologyByExample.Slices.FiniteT0.BundlePart01
import all TopologyByExample.Slices.FiniteT0.BundlePart01

/-!
# Detecting integral singular homology of a product of circles on finite subproducts

A cycle has only finitely many simplex faces. Choose real lifts coordinatewise.
The discrepancies on those faces are integral multiples of the period. The
coordinate rows of the resulting integer matrix span a finitely generated
module. Retaining generators gives a finite projection whose composite with
a suitable monomial map acts as the identity on this homology class.

Written with Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public noncomputable section

open Set Topology Convexity CategoryTheory
open scoped BigOperators

namespace TopologyByExample.TorusCompression

private theorem zero_torsion {X : Type} [TopologicalSpace X] (x : SingularHomology ℤ X 0)
    (k : ℕ) (hk : k ≠ 0) (hx : k • x = 0) : x = 0 := by
  let e := singularHomologyZeroEquivFinsupp ℤ X
  apply e.injective
  have h : k • e x = 0 := by rw [← map_nsmul, hx, map_zero]
  rw [map_zero]
  ext i
  simpa [hk] using congrArg (fun v : ZerothHomotopy X →₀ ℤ ↦ v i) h

/-- Multiplication by a circle preserves torsion-free integral homology,
with no assumption on the path components of the other factor. -/
theorem circle_prod {X : Type} [TopologicalSpace X] [h : TorsionFreeHomologySpace X] :
    TorsionFreeHomologySpace (Circle × X) := by
  constructor
  rintro (_ | n)
  · exact zero_torsion
  intro x k hk hx
  let e := singularHomologyCircleProdSuccEquiv ℤ X n
  apply e.injective
  rw [map_zero]
  have h0 : k • e x = 0 := by rw [← map_nsmul, hx, map_zero]
  exact Prod.ext (h.out _ _ k hk (congrArg Prod.fst h0)) (h.out _ _ k hk (congrArg Prod.snd h0))

variable {I : Type}

private abbrev D (n : ℕ) := StdSimplex ℝ (Fin (n + 1))

private theorem ctr (n : ℕ) : ContractibleSpace (D n) := by
  let : ContractibleSpace (simplexCarrier n) :=
    (simplexConvex n).contractibleSpace ⟨_, ((simplexHomeomorph n) (StdSimplex.single 0)).property⟩
  exact (simplexHomeomorph n).contractibleSpace_iff.mpr inferInstance

private theorem lift_exists {n : ℕ} (s : C(D n, Circle)) : ∃ f : C(D n, ℝ),
    ∀ t, Circle.exp (f t) = s t := by
  let := ctr n
  let : LocallyPathConnectedSpace (simplexCarrier n) :=
    (simplexConvex n).locallyPathConnectedSpace _
  let : LocallyPathConnectedSpace (D n) := (simplexHomeomorph n).symm.locallyPathConnectedSpace
  let a : D n := StdSimplex.single 0
  obtain ⟨x, hx⟩ := Circle.exp_surjective (s a)
  obtain ⟨f, hf, _⟩ := Circle.isCoveringMap_exp.existsUnique_continuousMap_lifts s a x hx
  exact ⟨f, congrFun hf.2⟩

private def lift {n : ℕ} (s : C(D n, I → Circle)) (i : I) : C(D n, ℝ) :=
  (lift_exists ⟨fun t ↦ s t i, (continuous_apply i).comp s.continuous⟩).choose

private theorem exp_lift {n : ℕ} (s : C(D n, I → Circle)) (i : I) (t : D n) :
    Circle.exp (lift s i t) = s t i :=
  (lift_exists ⟨fun t ↦ s t i, (continuous_apply i).comp s.continuous⟩).choose_spec t

private theorem face_defect {n : ℕ} (s : C(D (n + 1), I → Circle)) (j : Fin (n + 2)) (i : I) :
    ∃ m : ℤ, ∀ t : D n,
      lift s i (stdFaceMap j t) - lift (s.comp (stdFaceMap j)) i t = m • (2 * Real.pi) := by
  let := ctr n
  let g (t : D n) := lift s i (stdFaceMap j t) - lift (s.comp (stdFaceMap j)) i t
  have hg (t : D n) : Circle.exp (g t) = 1 := by
    simp [g, Circle.exp_sub, exp_lift]
  let a : D n := StdSimplex.single 0
  obtain ⟨m, hm⟩ := Circle.exp_eq_one.mp (hg a)
  refine ⟨m, fun t ↦ ?_⟩
  have e := Circle.isCoveringMap_exp.const_of_comp
    (show Continuous g from ((lift s i).continuous.comp (stdFaceMap j).continuous).sub
      (lift (s.comp (stdFaceMap j)) i).continuous) (fun x y ↦ (hg x).trans (hg y).symm) t a
  exact e.trans (by rw [zsmul_eq_mul]; exact hm)

private structure Model (I : Type) where
  r : ℕ
  idx : Fin r → I
  coeff : I → Fin r → ℤ

private theorem span_rows {J : Type} [Finite J] (d : J → I → ℤ) :
    ∃ M : Model I, ∀ j i, (∑ k, M.coeff i k * d j (M.idx k)) = d j i := by
  classical
  let row (i : I) (j : J) := d j i
  obtain ⟨F, hF, he⟩ := (Submodule.fg_span_iff_fg_span_finset_subset (R := ℤ) (range row)).mp
    (IsNoetherian.noetherian _)
  let e := (Fintype.equivFin F).symm
  choose idx hidx using fun k ↦ hF (e k).property
  have hr : range (row ∘ idx) = (F : Set (J → ℤ)) := by
    ext a
    constructor
    · rintro ⟨k, rfl⟩
      rw [Function.comp_apply, hidx]
      exact (e k).property
    intro ha
    obtain ⟨k, hk⟩ := e.surjective ⟨a, ha⟩
    exact ⟨k, (hidx k).trans (congrArg Subtype.val hk)⟩
  have hm (i) : row i ∈ Submodule.span ℤ (range (row ∘ idx)) := by
    rw [hr, ← he]
    exact Submodule.subset_span (mem_range_self i)
  choose c hc using fun i ↦ (Submodule.mem_span_range_iff_exists_fun ℤ).mp (hm i)
  refine ⟨⟨_, idx, c⟩, fun j i ↦ ?_⟩
  have eq := congrFun (hc i) j
  rw [Finset.sum_apply] at eq
  simp only [Pi.smul_apply] at eq
  simpa only [zsmul_eq_mul, Int.cast_id, Function.comp_apply, row] using eq

private def Model.proj (M : Model I) : C(I → Circle, Fin M.r → Circle) :=
  ⟨fun x k ↦ x (M.idx k), continuous_pi fun _ ↦ continuous_apply _⟩

private def Model.extend (M : Model I) : C(Fin M.r → Circle, I → Circle) :=
  ⟨fun x i ↦ ∏ k, x k ^ M.coeff i k, continuous_pi fun i ↦ by fun_prop⟩

private def Model.err (M : Model I) {n : ℕ} (s : C(D n, I → Circle)) : C(D n, I → ℝ) :=
  ⟨fun t i ↦ lift s i t - ∑ k, M.coeff i k • lift s (M.idx k) t,
    continuous_pi fun i ↦ by fun_prop⟩

private theorem exp_sum {J : Type} (f : J → ℝ) (F : Finset J) :
    Circle.exp (∑ j ∈ F, f j) = ∏ j ∈ F, Circle.exp (f j) := by
  classical
  induction F using Finset.induction_on with
  | empty => simp
  | insert j F hj ih => rw [Finset.sum_insert hj, Finset.prod_insert hj, Circle.exp_add, ih]

private theorem Model.exp_err (M : Model I) {n : ℕ} (s : C(D n, I → Circle))
    (t : D n) (i : I) :
    Circle.exp (M.err s t i) = s t i / M.extend (M.proj (s t)) i := by
  simp [Model.err, Model.extend, Model.proj, Circle.exp_sub, exp_sum, exp_lift]

private def Model.graph (M : Model I) {n : ℕ} (s : C(D n, I → Circle)) :
    C(D n, (I → Circle) × (I → ℝ)) := s.prodMk (M.err s)

private theorem model_exists {n : ℕ} (F : Finset C(D (n + 1), I → Circle)) :
    ∃ M : Model I, ∀ s ∈ F, ∀ j : Fin (n + 2),
      (M.graph s).comp (stdFaceMap j) = M.graph (s.comp (stdFaceMap j)) := by
  choose d hd using fun p : F × Fin (n + 2) ↦ fun i ↦ face_defect p.1.val p.2 i
  obtain ⟨M, hM⟩ := span_rows d
  refine ⟨M, fun s hs j ↦ ContinuousMap.ext fun t ↦ Prod.ext rfl (funext fun i ↦ ?_)⟩
  let p : F × Fin (n + 2) := (⟨s, hs⟩, j)
  change lift s i (stdFaceMap j t) - ∑ k, M.coeff i k • lift s (M.idx k) (stdFaceMap j t) =
    lift (s.comp (stdFaceMap j)) i t - ∑ k, M.coeff i k • lift (s.comp (stdFaceMap j)) (M.idx k) t
  rw [sub_eq_sub_iff_sub_eq_sub, ← Finset.sum_sub_distrib]
  have h (i : I) : lift s i (stdFaceMap j t) - lift (s.comp (stdFaceMap j)) i t =
      d p i • (2 * Real.pi) := hd p i t
  simp only [← smul_sub, h, ← mul_smul, ← Finset.sum_smul, hM]

private abbrev Aux (I : Type) := (I → Circle) × (I → ℝ)

private def project : C(Aux I, I → Circle) := ⟨Prod.fst, continuous_fst⟩

private def modify : C(Aux I, I → Circle) :=
  ⟨fun p i ↦ p.1 i / Circle.exp (p.2 i), continuous_pi fun i ↦ by fun_prop⟩

private theorem deformation : (project (I := I)).Homotopic modify := by
  refine ⟨⟨⟨fun p i ↦ p.2.1 i / Circle.exp (p.1.val * p.2.2 i), ?_⟩, ?_, ?_⟩⟩
  · exact continuous_pi fun i ↦ by fun_prop
  · intro x
    ext i
    simp [project]
  intro x
  ext i
  simp [modify]

private def Model.graphMap (M : Model I) (n : ℕ) :
    ConcreteChain ℤ (I → Circle) n →ₗ[ℤ] ConcreteChain ℤ (Aux I) n :=
  Finsupp.lmapDomain ℤ ℤ M.graph

private theorem Model.graphMap_single (M : Model I) (n : ℕ)
    (s : C(D n, I → Circle)) (a : ℤ) :
    M.graphMap n (Finsupp.single s a) = Finsupp.single (M.graph s) a :=
  Finsupp.mapDomain_single

private theorem Model.project_graph (M : Model I) (n : ℕ) (z : ConcreteChain ℤ (I → Circle) n) :
    concreteMapChain ℤ project n (M.graphMap n z) = z := by
  induction z using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy]
  | single s a => rw [Model.graphMap_single, concreteMapChain_single]; rfl

private theorem Model.modify_graph (M : Model I) (n : ℕ) (z : ConcreteChain ℤ (I → Circle) n) :
    concreteMapChain ℤ modify n (M.graphMap n z) =
      concreteMapChain ℤ (M.extend.comp M.proj) n z := by
  induction z using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy]
  | single s a =>
    rw [Model.graphMap_single, concreteMapChain_single, concreteMapChain_single]
    congr 1
    apply ContinuousMap.ext
    intro t
    funext i
    change s t i / Circle.exp (M.err s t i) = M.extend (M.proj (s t)) i
    rw [M.exp_err, div_div_cancel]

private theorem lift_cycle {n : ℕ} (z : ConcreteChain ℤ (I → Circle) (n + 1))
    (hz : concreteBoundary ℤ (I → Circle) n z = 0) :
    ∃ M : Model I, concreteBoundary ℤ (Aux I) n (M.graphMap (n + 1) z) = 0 := by
  obtain ⟨M, hM⟩ := model_exists z.support
  refine ⟨M, ?_⟩
  have hz' : z = ∑ s ∈ z.support, Finsupp.single s (z s) := z.sum_single.symm
  calc
    _ = M.graphMap n (concreteBoundary ℤ (I → Circle) n z) := by
      rw [hz', map_sum, map_sum, map_sum, map_sum]
      refine Finset.sum_congr rfl fun s hs ↦ ?_
      rw [Model.graphMap_single, concreteBoundary_single, concreteBoundary_single, map_sum]
      refine Finset.sum_congr rfl fun i _ ↦ ?_
      rw [map_smul, Model.graphMap_single, hM s hs i]
    _ = 0 := by rw [hz, map_zero]

section Representatives

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {n : ℕ}

private abbrev K (X : Type) [TopologicalSpace X] := concreteSingularChainComplex ℤ X

private def classOf (z : (K X).cycles n) : SingularHomology ℤ X n :=
  (singularHomologyIsoConcrete ℤ X n).inv ((K X).homologyπ n z)

private theorem classOf_surjective (x : SingularHomology ℤ X n) :
    ∃ z : (K X).cycles n, classOf z = x := by
  let e := singularHomologyIsoConcrete ℤ X n
  obtain ⟨z, hz⟩ := (ModuleCat.epi_iff_surjective ((K X).homologyπ n)).mp inferInstance (e.hom x)
  refine ⟨z, ?_⟩
  change e.inv ((K X).homologyπ n z) = x
  rw [hz, ← ConcreteCategory.comp_apply, e.hom_inv_id, ModuleCat.id_apply]

private theorem classOf_map (f : C(X, Y)) (z : (K X).cycles n) :
    singularHomologyMap ℤ f n (classOf z) =
      classOf (HomologicalComplex.cyclesMap (concreteSingularChainMap ℤ f) n z) := by
  let e := singularHomologyIsoConcrete ℤ X n
  let d := singularHomologyIsoConcrete ℤ Y n
  have h : singularHomologyMap ℤ f n ≫ d.hom =
      e.hom ≫ HomologicalComplex.homologyMap (concreteSingularChainMap ℤ f) n :=
    singularHomologyIsoConcrete_naturality ℤ f n
  apply (ModuleCat.mono_iff_injective d.hom).mp inferInstance
  change d.hom (singularHomologyMap ℤ f n (e.inv ((K X).homologyπ n z))) =
    d.hom (d.inv ((K Y).homologyπ n
      (HomologicalComplex.cyclesMap (concreteSingularChainMap ℤ f) n z)))
  rw [← ConcreteCategory.comp_apply, h, ConcreteCategory.comp_apply,
    ← ConcreteCategory.comp_apply (f := e.inv), e.inv_hom_id, ModuleCat.id_apply,
    ← ConcreteCategory.comp_apply (f := d.inv), d.inv_hom_id, ModuleCat.id_apply,
    ← ConcreteCategory.comp_apply, HomologicalComplex.homologyπ_naturality]
  rfl

private theorem classOf_eq_of_chains {Z : Type} [TopologicalSpace Z] (f : C(X, Z)) (g : C(Y, Z))
    (z : (K X).cycles n) (w : (K Y).cycles n)
    (h : concreteMapChain ℤ f n ((K X).iCycles n z) =
      concreteMapChain ℤ g n ((K Y).iCycles n w)) :
    singularHomologyMap ℤ f n (classOf z) = singularHomologyMap ℤ g n (classOf w) := by
  rw [classOf_map, classOf_map]
  apply congrArg classOf
  apply (ModuleCat.mono_iff_injective ((K Z).iCycles n)).mp inferInstance
  rw [← ConcreteCategory.comp_apply, ← ConcreteCategory.comp_apply,
    HomologicalComplex.cyclesMap_i, HomologicalComplex.cyclesMap_i]
  exact h

private theorem boundary_eq_zero (z : (K X).cycles (n + 1)) :
    concreteBoundary ℤ X n ((K X).iCycles (n + 1) z) = 0 := by
  have h := (K X).iCycles_d (n + 1) n
  unfold K at h
  rw [concreteSingularChainComplex_d_succ] at h
  exact congrArg (fun f ↦ f z) h

private theorem cycles_of_boundary (z : ConcreteChain ℤ X (n + 1))
    (hz : concreteBoundary ℤ X n z = 0) :
    ∃ w : (K X).cycles (n + 1), (K X).iCycles (n + 1) w = z := by
  let S := (K X).sc (n + 1)
  have he : S.g z = 0 := by
    unfold S K
    rw [chainComplex_sc_g_eq, ConcreteCategory.comp_apply,
      concreteSingularChainComplex_d_succ, ModuleCat.ofHom_apply, hz, map_zero]
  refine ⟨S.moduleCatCyclesIso.inv ⟨z, he⟩, ?_⟩
  change S.iCycles (S.moduleCatCyclesIso.inv ⟨z, he⟩) = z
  rw [← ConcreteCategory.comp_apply, ShortComplex.moduleCatCyclesIso_inv_iCycles]
  rfl

end Representatives

/-- Every positive-dimensional homology class of a product of circles is fixed by
an endomorphism factoring through projection to finitely many coordinates. -/
theorem finite_projection {n : ℕ} (x : SingularHomology ℤ (I → Circle) (n + 1)) :
    ∃ (r : ℕ) (j : Fin r → I) (g : C(Fin r → Circle, I → Circle)),
      singularHomologyMap ℤ (g.comp ⟨fun t k ↦ t (j k), continuous_pi fun _ ↦ continuous_apply _⟩)
        (n + 1) x = x := by
  obtain ⟨z, rfl⟩ := classOf_surjective x
  let c := (K (I → Circle)).iCycles (n + 1) z
  obtain ⟨M, hM⟩ := lift_cycle c (boundary_eq_zero z)
  obtain ⟨w, hw⟩ := cycles_of_boundary _ hM
  refine ⟨M.r, M.idx, M.extend, ?_⟩
  have hp := classOf_eq_of_chains project (ContinuousMap.id (I → Circle)) w z
    (by rw [hw, M.project_graph, concreteMapChain_id]; rfl)
  have hm := classOf_eq_of_chains modify (M.extend.comp M.proj) w z
    (by rw [hw, M.modify_graph])
  rw [singularHomologyMap_id, ModuleCat.id_apply,
    singularHomologyMap_congr_homotopic ℤ deformation] at hp
  exact hm.symm.trans hp

/-- Every product of circles has torsion-free integral singular homology. -/
theorem torsionFreeHomology (I : Type) : TorsionFreeHomologySpace (I → Circle) := by
  constructor
  rintro (_ | n)
  · exact zero_torsion
  intro x k hk hx
  obtain ⟨r, j, g, hg⟩ := finite_projection x
  let p : C(I → Circle, Fin r → Circle) :=
    ⟨fun t i ↦ t (j i), continuous_pi fun _ ↦ continuous_apply _⟩
  have hp : singularHomologyMap ℤ p (n + 1) x = 0 :=
    (CWComplexes.torus_torsionFreeHomology r).out _ _ k hk
      (by rw [← map_nsmul, hx, map_zero])
  change singularHomologyMap ℤ (g.comp p) (n + 1) x = x at hg
  rw [singularHomologyMap_comp, ConcreteCategory.comp_apply, hp, map_zero] at hg
  exact hg.symm

/-- The countable torus. -/
theorem countable_torus : TorsionFreeHomologySpace (ℕ → Circle) :=
  torsionFreeHomology ℕ

end TopologyByExample.TorusCompression
