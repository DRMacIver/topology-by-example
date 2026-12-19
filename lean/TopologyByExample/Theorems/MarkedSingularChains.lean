/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AveragedCones
import all TopologyByExample.Theorems.AveragedCones
import all TopologyByExample.Slices.FiniteT0.BundlePart01
import all TopologyByExample.Theorems.SingularHomologyHurewicz
public import TopologyByExample.Theorems.AbelianCoverHomology
import TopologyByExample.Theorems.PathComponentTorsion

/-!
# Path markings on singular simplices

The cones in `AveragedCones` lift to a contraction on integral chains of
marked simplices. This gives an acyclic complex with a free action of the
fundamental group even when the space has no universal covering space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Convexity Function
open Path.Homotopic.Quotient

namespace TopologyByExample.AveragedCones

variable {X : Type*} [TopologicalSpace X] {x : X}

private abbrev Marked (x : X) (n : ℕ) := Σ s : Simplex X n, Mark x s

private def side {n : ℕ} (a : Marked x (n + 1)) (i : Fin (n + 2)) : Marked x n :=
  ⟨face a.1 i, faceMark a.2 i⟩

private theorem side_swap {n : ℕ} (a : Marked x (n + 2)) (i : Fin (n + 3)) (j : Fin (n + 2)) :
    side (side a i) j = side (side a (i.succAbove j)) (j.predAbove i) := by
  let k (f : C(Δ n, Δ (n + 2))) : Marked x n := ⟨a.1.comp f, res a.2 f⟩
  exact congrArg k (stdFaceMap_comp_swap i j)

private theorem side_injective {n : ℕ} {a b : Marked x (n + 1)} (h : a.1 = b.1)
    (he : side a 0 = side b 0) : a = b := by
  obtain ⟨s, u⟩ := a
  obtain ⟨t, v⟩ := b
  change s = t at h
  subst t
  have huv : u = v := (res_bijective s (stdFaceMap 0)).1 (eq_of_heq (Sigma.mk.inj he).2)
  rw [huv]

private theorem edge_target (s : Simplex X 0) (u : Mark x s) : face (edge s u) 0 = s := by
  ext t
  rw [Subsingleton.elim t (StdSimplex.single 0)]
  let p := representative (u.val (.single 0))
  change pathToSimplex p (stdFaceMap 0 (.single 0)) = _
  rw [show stdFaceMap (0 : Fin 2) (.single 0) = (.single 1 : Δ 1) by
    simp [stdFaceMap, StdSimplex.map_single]]
  exact (congrArg p StdSimplex.homeomorphI_single_one).trans p.target

section

variable [AsphericalSpace X]

private theorem lift_cone {n : ℕ} (a : Marked x n) :
    ∃ b : Marked x (n + 1), b.1 = markedCone x n a.1 a.2 ∧ side b 0 = a := by
  have lift (s : Simplex X (n + 1)) (t : Marked x n) (h : face s 0 = t.1) :
      ∃ b : Marked x (n + 1), b.1 = s ∧ side b 0 = t := by
    obtain ⟨v, w⟩ := t
    change face s 0 = v at h
    subst v
    obtain ⟨u, hu⟩ := (res_bijective (x := x) s (stdFaceMap 0)).2 w
    exact ⟨⟨s, u⟩, rfl, congrArg (Sigma.mk (face s 0)) hu⟩
  apply lift
  cases n with
  | zero => exact edge_target _ _
  | succ n => exact cone_zero _ _ _

private def liftCone {n : ℕ} (a : Marked x n) := (lift_cone a).choose

private theorem liftCone_fst {n : ℕ} (a : Marked x n) :
    (liftCone a).1 = markedCone x n a.1 a.2 := (lift_cone a).choose_spec.1

private theorem liftCone_base {n : ℕ} (a : Marked x n) : side (liftCone a) 0 = a :=
  (lift_cone a).choose_spec.2

private theorem liftCone_side {n : ℕ} (a : Marked x (n + 1)) (i : Fin (n + 2)) :
    side (liftCone a) i.succ = liftCone (side a i) := by
  apply side_injective
  · change face (liftCone a).1 i.succ = _
    rw [liftCone_fst, liftCone_fst, cone_succ]
    rfl
  · have he := side_swap (liftCone a) 0 i
    simpa only [Fin.succAbove_zero, Fin.predAbove_right_zero, liftCone_base] using he.symm

omit [AsphericalSpace X] in
private theorem start_mark {a b y : X} (q : Path a b) (p : Path x y)
    (he : ∀ t, q t = p t) {u : P x a} {v : P x b}
    (h : u.trans (mk q) = v) (hv : HEq v (mk p)) : HEq u (refl x) := by
  have ha : a = x := q.source.symm.trans ((he 0).trans p.source)
  have hb : b = y := q.target.symm.trans ((he 1).trans p.target)
  subst a b
  have hq : q = p := Path.ext (funext he)
  rw [hq, eq_of_heq hv] at h
  have hh := congrArg (·.trans (mk p).symm) h
  rw [trans_assoc, trans_symm, trans_refl] at hh
  exact heq_of_eq hh

private def origin (x : X) : Marked x 0 :=
  ⟨ContinuousMap.const _ x, fun _ ↦ refl x, fun a b ↦ by
    have hab : a = b := Subsingleton.elim _ _
    subst b
    rw [tr_refl]
    exact trans_refl (refl x)⟩

omit [AsphericalSpace X] in
private theorem origin_of_mark (a : Marked x 0) (h : a.1 (.single 0) = x)
    (hu : HEq (a.2.val (.single 0)) (refl x)) : a = origin x := by
  obtain ⟨s, u⟩ := a
  have hs : s = ContinuousMap.const _ x := by
    ext t
    rwa [Subsingleton.elim t (StdSimplex.single 0)]
  subst s
  exact congrArg (Sigma.mk (ContinuousMap.const _ x))
    ((atPoint _ (.single 0)).injective (eq_of_heq hu))

private theorem liftCone_tip (a : Marked x 0) : side (liftCone a) 1 = origin x := by
  let s := (liftCone a).1
  let u := (liftCone a).2
  let p := representative (a.2.val (.single 0))
  have hs : s = pathToSimplex p := liftCone_fst a
  have hv : HEq (u.val (.single 1)) (mk p) := by
    have h := congrArg (fun b : Marked x 0 ↦
      (⟨b.1 (.single 0), b.2.val (.single 0)⟩ : Σ y : X, P x y)) (liftCone_base a)
    have hv' := (Sigma.mk.inj h).2
    change HEq (u.val (stdFaceMap 0 (.single 0))) (a.2.val (.single 0)) at hv'
    rw [show stdFaceMap (0 : Fin 2) (.single 0) = (.single 1 : Δ 1) by
      simp [stdFaceMap, StdSimplex.map_single]] at hv'
    rw [show mk p = _ from representative_mk _]
    exact hv'
  have hm : (u.val (.single 0)).trans (mk (simplexToPath s)) = u.val (.single 1) := by
    rw [← show tr s (.single 0) (.single 1) = mk (simplexToPath s) from
      tr_path s (simplexToPath (ContinuousMap.id (Δ 1)))]
    exact u.property _ _
  have he (t) : simplexToPath s t = p t := by
    simp [hs, simplexToPath, pathToSimplex]
  have hz : stdFaceMap (1 : Fin 2) (.single 0) = (.single 0 : Δ 1) := by
    simp [stdFaceMap, StdSimplex.map_single]
  apply origin_of_mark
  · change s (stdFaceMap 1 (.single 0)) = x
    rw [hz, hs]
    exact (congrArg p StdSimplex.homeomorphI_single_zero).trans p.source
  · change HEq (u.val (stdFaceMap 1 (.single 0))) (refl x)
    rw [hz]
    exact start_mark _ p he hm hv

end

open CWComplexes.CyclicChains

private abbrev Chains (x : X) (n : ℕ) := Marked x n →₀ ℤ

private def boundary (x : X) (n : ℕ) : Chains x (n + 1) →ₗ[ℤ] Chains x n :=
  ∑ i : Fin (n + 2), (-1 : ℤ) ^ i.val • project (fun a ↦ side a i)

private theorem boundary_singleton {n : ℕ} (a : Marked x (n + 1)) (r : ℤ) :
    boundary x n (Finsupp.single a r) =
      ∑ i : Fin (n + 2), (-1 : ℤ) ^ i.val • Finsupp.single (side a i) r := by
  simp only [boundary, LinearMap.sum_apply, LinearMap.smul_apply, project,
    Finsupp.lmapDomain_apply, Finsupp.mapDomain_single]

private theorem square_zero (n : ℕ) (z : Chains x (n + 2)) :
    boundary x n (boundary x (n + 1) z) = 0 := by
  rw [← z.sum_single]
  simp only [Finsupp.sum, map_sum, boundary_singleton, map_smul]
  refine Finset.sum_eq_zero fun a _ ↦ ?_
  exact alternating_faces_cancel ℤ n (fun i j ↦ Finsupp.single (side (side a i) j) (z a))
    (fun i j ↦ congrArg (fun b ↦ Finsupp.single b (z a)) (side_swap a i j).symm)

private theorem boundary_edge (a : Marked x 1) (r : ℤ) :
    boundary x 0 (Finsupp.single a r) =
      Finsupp.single (side a 0) r - Finsupp.single (side a 1) r := by
  rw [boundary_singleton, Fin.sum_univ_two, Fin.val_zero, Fin.val_one, pow_zero, pow_one,
    neg_smul, one_smul, one_smul, sub_eq_add_neg]

private theorem projects (n : ℕ) (z : Chains x (n + 1)) :
    concreteBoundary ℤ X n (project Sigma.fst z) = project Sigma.fst (boundary x n z) := by
  rw [← z.sum_single]
  simp only [Finsupp.sum, map_sum, boundary_singleton, map_smul, project,
    Finsupp.lmapDomain_apply, Finsupp.mapDomain_single, concreteBoundary_single]
  rfl

variable [AsphericalSpace X]

private def contract (x : X) (n : ℕ) : Chains x n →ₗ[ℤ] Chains x (n + 1) := project liftCone

private theorem contraction (n : ℕ) (z : Chains x (n + 1)) :
    boundary x (n + 1) (contract x (n + 1) z) + contract x n (boundary x n z) = z := by
  conv => rhs; rw [← z.sum_single]
  conv => lhs; rw [← z.sum_single]
  simp only [Finsupp.sum, map_sum, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun a _ ↦ ?_
  simp only [contract, project, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single,
    boundary_singleton, Fin.sum_univ_succ (n := n + 2), Fin.val_zero, pow_zero, one_smul,
    liftCone_base, Fin.val_succ, liftCone_side, pow_succ, mul_neg_one, neg_smul,
    Finset.sum_neg_distrib, Finsupp.mapDomain_finsetSum, Finsupp.mapDomain_smul]
  abel

private theorem exact_positive (n : ℕ) (z : Chains x (n + 1)) (hz : boundary x n z = 0) :
    z ∈ LinearMap.range (boundary x (n + 1)) := by
  refine ⟨contract x (n + 1) z, ?_⟩
  simpa only [hz, map_zero, add_zero] using contraction n z

private theorem exact_zero (z : Chains x 0) :
    z ∈ LinearMap.range (boundary x 0) ↔ augmentation (Marked x 0) z = 0 := by
  constructor
  · rintro ⟨y, rfl⟩
    rw [← y.sum_single]
    simp only [Finsupp.sum, map_sum, boundary_edge, map_sub,
      augmentation, Finsupp.lsum_single, LinearMap.id_apply, sub_self,
      Finset.sum_const_zero]
  intro hz
  have h : boundary x 0 (contract x 0 z) + Finsupp.lsingle (R := ℤ) (origin x)
      (augmentation (Marked x 0) z) = z := by
    rw [← z.sum_single]
    simp only [Finsupp.sum, map_sum, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun a _ ↦ ?_
    simp only [contract, project, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single,
      boundary_edge, liftCone_tip, liftCone_base, augmentation, Finsupp.lsum_single,
      LinearMap.id_apply, Finsupp.lsingle_apply, sub_add_cancel]
  exact ⟨contract x 0 z, by simpa only [hz, map_zero, add_zero] using h⟩


section Action

private def prefixMark {n : ℕ} {s : Simplex X n} (g : FundamentalGroup X x) (u : Mark x s) :
    Mark x s :=
  ⟨fun t ↦ (FundamentalGroup.toPath g).trans (u.val t),
    fun a b ↦ by rw [trans_assoc, u.property]⟩

local instance action [AbelianFundamentalGroupSpace X] (x : X) (n : ℕ) :
    MulAction (FundamentalGroup X x) (Marked x n) where
  smul g a := ⟨a.1, prefixMark g a.2⟩
  one_smul a := by
    refine congrArg (Sigma.mk a.1) (Subtype.ext (funext fun t ↦ ?_))
    exact refl_trans _
  mul_smul g h a := by
    rw [AbelianFundamentalGroupSpace.out x g h]
    refine congrArg (Sigma.mk a.1) (Subtype.ext (funext fun t ↦ ?_))
    exact trans_assoc _ _ _

variable [AbelianFundamentalGroupSpace X]

local instance free (x : X) (n : ℕ) :
    IsCancelSMul (FundamentalGroup X x) (Marked x n) := by
  constructor
  intro g h a he
  have he' : prefixMark g a.2 = prefixMark h a.2 := eq_of_heq (Sigma.mk.inj he).2
  let u := a.2.val (.single 0)
  have ht : (FundamentalGroup.toPath g).trans u = (FundamentalGroup.toPath h).trans u :=
    congrArg (fun w : Mark x a.1 ↦ w.val (.single 0)) he'
  have hh := congrArg (·.trans u.symm) ht
  rw [trans_assoc, trans_assoc, trans_symm, trans_refl, trans_refl] at hh
  exact congrArg FundamentalGroup.fromPath hh

omit [AsphericalSpace X] in
private theorem fibres (n : ℕ) (a b : Marked x n) :
    a.1 = b.1 ↔ ∃ g : FundamentalGroup X x, g • b = a := by
  constructor
  · obtain ⟨s, u⟩ := a
    obtain ⟨t, v⟩ := b
    change s = t → _
    rintro rfl
    let p : Δ n := .single 0
    refine ⟨FundamentalGroup.fromPath ((u.val p).trans (v.val p).symm), ?_⟩
    refine congrArg (Sigma.mk s) ((atPoint s p).injective ?_)
    change ((u.val p).trans (v.val p).symm).trans (v.val p) = u.val p
    rw [trans_assoc, symm_trans, trans_refl]
  rintro ⟨g, rfl⟩
  rfl

omit [AsphericalSpace X] in
private theorem equivariant (n : ℕ) (g : FundamentalGroup X x) (z : Chains x (n + 1)) :
    boundary x n (translate g z) = translate g (boundary x n z) := by
  rw [← z.sum_single]
  simp only [Finsupp.sum, map_sum, boundary_singleton, map_smul, translate,
    Finsupp.lmapDomain_apply, Finsupp.mapDomain_single]
  rfl

universe u

/-- To prove a property using the singular chains of an aspherical path connected
space with abelian fundamental group, one may work with a free, augmented acyclic
complex whose orbits give the singular simplices. -/
public theorem of_marked_chains {Y G : Type u} [TopologicalSpace Y] [PathConnectedSpace Y]
    [AsphericalSpace Y] [CommGroup G] (y : Y) (e : G ≃* FundamentalGroup Y y) {Q : Prop}
    (h : ∀ (A : ℕ → Type u) [∀ n, MulAction G (A n)] [∀ n, IsCancelSMul G (A n)]
      (d : ∀ n, (A (n + 1) →₀ ℤ) →ₗ[ℤ] (A n →₀ ℤ)),
      (∀ n z, d n (d (n + 1) z) = 0) →
      (∀ n (g : G) z, d n (translate g z) = translate g (d n z)) →
      (∀ z, z ∈ LinearMap.range (d 0) ↔ augmentation (A 0) z = 0) →
      (∀ n z, d n z = 0 → z ∈ LinearMap.range (d (n + 1))) →
      ∀ (π : ∀ n, A n → SheetCover.Simplex Y n),
        (∀ n, Surjective (π n)) → (∀ n a b, π n a = π n b ↔ ∃ g : G, g • b = a) →
        (∀ n z, concreteBoundary ℤ Y n (project (π (n + 1)) z) = project (π n) (d n z)) →
        Q) : Q := by
  have : AbelianFundamentalGroupSpace Y := by
    refine ⟨fun a g k ↦ ?_⟩
    let f := (FundamentalGroup.fundamentalGroupMulEquivOfPathConnected a y).trans e.symm
    exact f.injective (by rw [map_mul, map_mul, mul_comm])
  let _ : ∀ n, MulAction G (Marked y n) := fun _ ↦ MulAction.compHom _ e.toMonoidHom
  have : ∀ n, IsCancelSMul G (Marked y n) :=
    fun _ ↦ ⟨fun g k a he ↦ e.injective (IsCancelSMul.right_cancel (e g) (e k) a he)⟩
  refine h (Marked y) (boundary y) square_zero (fun n g ↦ equivariant n (e g))
    exact_zero exact_positive (fun _ ↦ Sigma.fst) ?_ ?_ projects
  · intro n s
    exact ⟨⟨s, (atPoint s (.single 0)).symm (mk (PathConnectedSpace.somePath y _))⟩, rfl⟩
  intro n a b
  rw [fibres]
  constructor
  · rintro ⟨g, hg⟩
    obtain ⟨k, rfl⟩ := e.surjective g
    exact ⟨k, hg⟩
  rintro ⟨g, hg⟩
  exact ⟨e g, hg⟩

/-- On a path connected aspherical space with torsion-free abelian fundamental group,
the integral singular homology is torsion-free. -/
public theorem of_pathConnected [PathConnectedSpace X]
    [TorsionFreeFundamentalGroupSpace X] : TorsionFreeHomologySpace X := by
  let x : X := Classical.arbitrary _
  let _ : CommGroup (FundamentalGroup X x) :=
    { (inferInstance : Group (FundamentalGroup X x)) with
      mul_comm := AbelianFundamentalGroupSpace.out x }
  apply of_marked_chains x (MulEquiv.refl _)
  intro A _ _ d dd de h0 hp π onto orbit proj
  exact chains_torsionFree A d dd de h0 hp (TorsionFreeFundamentalGroupSpace.out x)
    π onto orbit proj

end Action

/-- Asphericity and torsion-free abelian fundamental groups imply that all integral
singular homology groups are torsion-free. -/
public theorem torsionFreeHomology [AbelianFundamentalGroupSpace X]
    [TorsionFreeFundamentalGroupSpace X] : TorsionFreeHomologySpace X :=
  torsionFreeHomology_of_aspherical_components fun _ _ _ _ _ _ ↦ of_pathConnected

end TopologyByExample.AveragedCones
