/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWManifoldBase
public import TopologyByExample.Theorems.CWHopfProducts
public import TopologyByExample.Theorems.CWHopfProjection
public import TopologyByExample.Theorems.PromotedHurewiczAcyclicProof
public import TopologyByExample.Theorems.SparseTwin029
import TopologyByExample.Theorems.SparseTwin032
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Theorems.CWHopf`

Sparse DAG bundle of 16 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CWHopfRetraction
section _Consolidated_001

/-!
# Tensoring retractions onto homology

The homotopy first projects the left factor and then projects the right factor,
with the sign dictated by the degree in the left factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

namespace Retraction

variable {A B : Chains.{u}} (p : Retraction A) (q : Retraction B)

/-- Tensor homotopy, with the left factor projected in the second term. -/
def tensorH : V (A.B × B.B) →ₗ[𝕜] V (A.B × B.B) :=
  extend fun z ↦ tens (p.h (e z.1)) (e z.2) +
    tens (sign A (p.R.app (e z.1))) (q.h (e z.2))

theorem tensorH_tens (x : V A.B) (y : V B.B) :
    tensorH p q (tens x y) = tens (p.h x) y + tens (sign A (p.R.app x)) (q.h y) := by
  induction x using lin with
  | zero => simp only [map_zero, LinearMap.zero_apply, add_zero]
  | add a b ha hb => simp only [map_add, LinearMap.add_apply, ha, hb, add_add_add_comm]
  | smul r a ha => simp only [map_smul, LinearMap.smul_apply, ha, smul_add]
  | basis i =>
    induction y using lin with
    | zero => simp only [map_zero, add_zero]
    | add a b ha hb => simp only [map_add, ha, hb, add_add_add_comm]
    | smul r a ha => simp only [map_smul, ha, smul_add]
    | basis j => simp only [tensorH, tens_e, extend_e]

theorem tensorH_mem {n : ℕ} {x : V (A.B × B.B)} (hx : x ∈ G (tensor A B).g n) :
    tensorH p q x ∈ G (tensor A B).g (n + 1) := by
  refine glin hx (by simp only [map_zero, zero_mem]) (fun a b ha hb ↦ ?_) (fun r a ha ↦ ?_) ?_
  · rw [map_add]
    exact Submodule.add_mem _ ha hb
  · rw [map_smul]
    exact Submodule.smul_mem _ r ha
  rintro ⟨i, j⟩ (h : A.g i + B.g j = n)
  subst n
  rw [← tens_e, tensorH_tens, sign_mem A (p.R.g (e_mem _ _))]
  refine Submodule.add_mem _ ?_ ?_
  · rw [show A.g i + B.g j + 1 = A.g i + 1 + B.g j by omega]
    exact tens_mem A B (p.hg (e_mem _ _)) (e_mem _ _)
  exact tens_mem A B (n := A.g i) (m := B.g j + 1)
    (Submodule.smul_mem _ _ (p.R.g (e_mem _ _))) (q.hg (e_mem _ _))

theorem tensorH_d (x : V (A.B × B.B)) : (tensor A B).d (tensorH p q x) +
    tensorH p q ((tensor A B).d x) = x - (tmap p.R q.R).app x := by
  induction x using lin with
  | zero => simp only [map_zero, add_zero, sub_self]
  | add _ _ ha hb =>
    simp only [map_add]
    rw [add_add_add_comm, ha, hb]
    abel
  | smul _ _ ha => simp only [map_smul, ← smul_add, ha, smul_sub]
  | basis z =>
    obtain ⟨i, j⟩ := z
    have hh : sign A (p.h (e i)) = -p.h (sign A (e i)) := by
      rw [sign_mem A (p.hg (e_mem _ _)), sign_e, map_smul, pow_succ]
      simp only [mul_neg, mul_one, neg_smul]
    have hs : sign A (sign A (p.R.app (e i))) = p.R.app (e i) := by
      rw [sign_mem A (p.R.g (e_mem _ _)), map_smul, sign_mem A (p.R.g (e_mem _ _)),
        smul_smul, ← mul_pow]
      simp only [mul_neg, mul_one, neg_neg, one_pow, one_smul]
    have hz : A.d (sign A (p.R.app (e i))) = 0 := by
      rw [sign_mem A (p.R.g (e_mem _ _)), map_smul, p.closed, smul_zero]
    rw [← tens_e, tensorH_tens, map_add, d_tens, d_tens, d_tens, map_add,
      tensorH_tens, tensorH_tens, tmap_tens, hs, hz, hh, ← p.R.d, p.closed,
      ← p.R.sign_app, hs, eq_sub_of_add_eq (p.dh _), eq_sub_of_add_eq (q.dh _)]
    simp only [map_zero, LinearMap.zero_apply, map_neg, LinearMap.neg_apply,
      map_sub, LinearMap.sub_apply]
    abel

/-- Retraction of the tensor complex onto the tensor product of representative cycles. -/
def tensor : Retraction (Hopf.tensor A B) where
  R := tmap p.R q.R
  closed := by
    intro x
    induction x using lin with
    | zero => simp only [map_zero]
    | add a b ha hb => simp only [map_add, ha, hb, add_zero]
    | smul r a ha => simp only [map_smul, ha, smul_zero]
    | basis z =>
      obtain ⟨i, j⟩ := z
      rw [← tens_e, tmap_tens, d_tens, p.closed, q.closed]
      simp only [map_zero, LinearMap.zero_apply, add_zero]
  h := tensorH p q
  hg := tensorH_mem p q
  dh := tensorH_d p q

theorem collapse (idemp : ∀ y, p.R.app (p.R.app y) = p.R.app y)
    (ha : A.Acyclic) (a : A.B) (ha0 : A.g a = 0) (x : V A.B) :
    p.R.app x = aug A.g x • p.R.app (e a) := by
  have vanish {n : ℕ} {z : V A.B} (hz : z ∈ G A.g n) (hc : A.Cycle z) :
      p.R.app z = 0 := by
    obtain ⟨y, _, hy⟩ := ha n z hz hc
    rw [← hy, ← p.R.d, p.closed]
  induction x using lin with
  | zero => simp only [map_zero, zero_smul]
  | add a b ha hb => simp only [map_add, ha, hb, add_smul]
  | smul r a ha => simp only [map_smul, ha, smul_eq_mul, mul_smul]
  | basis i =>
    by_cases hi : A.g i = 0
    · have h := vanish (Submodule.sub_mem (G A.g 0)
        (hi ▸ e_mem A.g i) (ha0 ▸ e_mem A.g a))
        ⟨by rw [map_sub, A.dz i hi, A.dz a ha0, sub_zero], by simp [hi, ha0]⟩
      rw [map_sub, sub_eq_zero] at h
      simp only [h, aug_e, hi, ↓reduceIte, one_smul]
    have h := vanish (p.R.g (e_mem _ i)) ⟨p.closed _, by rw [p.R.a]; simp [hi]⟩
    rw [idemp] at h
    simp only [h, aug_e, hi, ↓reduceIte, zero_smul]

end Retraction

variable {X : Type u} [TopologicalSpace X]

theorem Split.idempotent (s : Split X) (y : V (SX X)) : s.P (s.P y) = s.P y := by
  induction y using lin with
  | zero => simp only [map_zero]
  | add _ _ ha hb => simp only [map_add, ha, hb]
  | smul _ _ ha => simp only [map_smul, ha]
  | basis z =>
    obtain ⟨n, t⟩ := z
    rw [← incl_e, s.P_incl, s.P_incl, s.pi]

/-- The tensor complex on two contractible spaces has trivial reduced homology. -/
theorem tensor_sing_acyclic (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    [ContractibleSpace X] [ContractibleSpace Y] : (tensor (sing X) (sing Y)).Acyclic := by
  obtain ⟨p⟩ := exists_split X
  obtain ⟨q⟩ := exists_split Y
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  let a : SX X := ⟨0, ContinuousMap.const _ x⟩
  let b : SX Y := ⟨0, ContinuousMap.const _ y⟩
  let r := p.retraction.tensor q.retraction
  have he (z : V (SX X × SX Y)) : r.R.app z =
      aug (tensor (sing X) (sing Y)).g z • tens (p.P (e a)) (q.P (e b)) := by
    induction z using lin with
    | zero => simp only [map_zero, zero_smul]
    | add _ _ ha hb => simp only [map_add, ha, hb, add_smul]
    | smul _ _ ha => simp only [map_smul, ha, smul_eq_mul, mul_smul]
    | basis z =>
      obtain ⟨i, j⟩ := z
      change (tmap p.retraction.R q.retraction.R).app _ = _
      rw [← tens_e, tmap_tens, aug_tens,
        p.retraction.collapse p.idempotent (sing_acyclic X) a rfl,
        q.retraction.collapse q.idempotent (sing_acyclic Y) b rfl,
        map_smul, map_smul, LinearMap.smul_apply, smul_comm, mul_smul]
      rfl
  intro n z hz hc
  refine ⟨r.h z, r.hg hz, ?_⟩
  have h := r.dh z
  rw [hc.1, map_zero, add_zero, he, hc.2, zero_smul, sub_zero] at h
  exact h

end TopologyByExample.CWComplexes.Hopf

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CWHopfCounit
section _Consolidated_002

/-!
# Tensor projections and naturality of augmentation

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

variable {I J : Type*}

/-- Evaluate a linear functional on the first tensor factor. -/
def cap (f : V I →ₗ[𝕜] 𝕜) : V (I × J) →ₗ[𝕜] V J :=
  lift (f.smulRight LinearMap.id)

/-- Evaluate a linear functional on the second tensor factor. -/
def capR (f : V J →ₗ[𝕜] 𝕜) : V (I × J) →ₗ[𝕜] V I :=
  lift (f.smulRight LinearMap.id).flip

@[simp]
theorem cap_tens (f : V I →ₗ[𝕜] 𝕜) (x : V I) (y : V J) :
    cap f (tens x y) = f x • y := by simp only [cap, lift_tens, LinearMap.coe_smulRight,
        LinearMap.smul_apply, LinearMap.id_coe, id_eq]

@[simp]
theorem capR_tens (f : V J →ₗ[𝕜] 𝕜) (x : V I) (y : V J) :
    capR f (tens x y) = f y • x := by simp only [capR, lift_tens, LinearMap.flip_apply,
        LinearMap.coe_smulRight, LinearMap.smul_apply, LinearMap.id_coe, id_eq]

private theorem aug_sign (A : Chains.{u}) (x : V A.B) : aug A.g (sign A x) = aug A.g x := by
  induction x using lin with
  | zero => simp only [map_zero]
  | add _ _ ha hb => simp only [map_add, ha, hb]
  | smul _ _ ha => simp only [map_smul, ha, smul_eq_mul]
  | basis i =>
    rw [sign_e, map_smul, aug_e]
    split <;> simp_all

universe v
variable {E : Type v} [CategoryTheory.Category.{u} E]

/-- Tensor projection to the first factor. -/
def fst (A B : Chains.{u}) : Morphism (tensor A B) A where
  app := capR (aug B.g)
  d x := by
    induction x using lin with
    | zero => simp only [map_zero]
    | add _ _ ha hb => simp only [map_add, ha, hb]
    | smul _ _ ha => simp only [map_smul, ha]
    | basis p =>
      obtain ⟨i, j⟩ := p
      rw [← tens_e, d_tens, map_add, capR_tens, capR_tens, capR_tens, B.ad]
      simp only [zero_smul, add_zero, map_smul]
  g := by
    intro n x hx
    refine glin hx (by simp) (fun a b ha hb ↦ ?_) (fun r a ha ↦ ?_) (fun z hz ↦ ?_)
    · rw [map_add]
      exact Submodule.add_mem _ ha hb
    · rw [map_smul]
      exact Submodule.smul_mem _ _ ha
    · obtain ⟨i, j⟩ := z
      change A.g i + B.g j = n at hz
      rw [← tens_e, capR_tens, aug_e]
      split
      · rename_i h
        simp only [h, add_zero] at hz
        rw [one_smul, ← hz]
        exact e_mem _ _
      · simp only [zero_smul, zero_mem]
  a x := by
    induction x using lin with
    | zero => simp only [map_zero]
    | add _ _ ha hb => simp only [map_add, ha, hb]
    | smul _ _ ha => simp only [map_smul, ha, smul_eq_mul]
    | basis p =>
      obtain ⟨i, j⟩ := p
      rw [← tens_e, aug_tens, capR_tens, map_smul, smul_eq_mul, mul_comm]

theorem fst_map {A B C D : Chains.{u}} (f : Morphism A C) (g : Morphism B D) (x) :
    capR (aug D.g) ((tmap f g).app x) = f.app (capR (aug B.g) x) := by
    induction x using lin with
    | zero => simp only [map_zero]
    | add _ _ ha hb => simp only [map_add, ha, hb]
    | smul _ _ ha => simp only [map_smul, ha]
    | basis p =>
      obtain ⟨i, j⟩ := p
      rw [← tens_e, tmap_tens, capR_tens, capR_tens, g.a, map_smul]

/-- Natural projection to factor one. -/
def projOne (F T : Diagram E) : Transform (pair F T) F :=
  mkTransform (fun X ↦ fst (F.obj X) (T.obj X))
    (fun a x ↦ fst_map (F.act a) (T.act a) x)

/-- Tensor projection to the second factor. -/
def snd (A B : Chains.{u}) : Morphism (tensor A B) B where
  app := cap (aug A.g)
  d x := by
    induction x using lin with
    | zero => simp only [map_zero]
    | add _ _ ha hb => simp only [map_add, ha, hb]
    | smul _ _ ha => simp only [map_smul, ha]
    | basis p =>
      obtain ⟨i, j⟩ := p
      rw [← tens_e, d_tens, map_add, cap_tens, cap_tens, cap_tens, A.ad, aug_sign]
      simp only [zero_smul, zero_add, map_smul]
  g := by
    intro n x hx
    refine glin hx (by simp) (fun a b ha hb ↦ ?_) (fun r a ha ↦ ?_) (fun z hz ↦ ?_)
    · rw [map_add]
      exact Submodule.add_mem _ ha hb
    · rw [map_smul]
      exact Submodule.smul_mem _ _ ha
    · obtain ⟨i, j⟩ := z
      change A.g i + B.g j = n at hz
      rw [← tens_e, cap_tens, aug_e]
      split
      · rename_i h
        simp only [h, zero_add] at hz
        rw [one_smul, ← hz]
        exact e_mem _ _
      · simp only [zero_smul, zero_mem]
  a x := by
    induction x using lin with
    | zero => simp only [map_zero]
    | add _ _ ha hb => simp only [map_add, ha, hb]
    | smul _ _ ha => simp only [map_smul, ha, smul_eq_mul]
    | basis p =>
      obtain ⟨i, j⟩ := p
      rw [← tens_e, aug_tens, cap_tens, map_smul, smul_eq_mul]

theorem snd_map {A B C D : Chains.{u}} (f : Morphism A C) (g : Morphism B D) (x) :
    cap (aug C.g) ((tmap f g).app x) = g.app (cap (aug A.g) x) := by
    induction x using lin with
    | zero => simp only [map_zero]
    | add _ _ ha hb => simp only [map_add, ha, hb]
    | smul _ _ ha => simp only [map_smul, ha]
    | basis p =>
      obtain ⟨i, j⟩ := p
      rw [← tens_e, tmap_tens, cap_tens, cap_tens, f.a, map_smul]

/-- Natural projection to factor two. -/
def projTwo (F T : Diagram E) : Transform (pair F T) T :=
  mkTransform (fun X ↦ snd (F.obj X) (T.obj X))
    (fun a x ↦ snd_map (F.act a) (T.act a) x)

end TopologyByExample.CWComplexes.Hopf

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.CWAbelian
section _Consolidated_003

/-!
# Abelian fundamental groups of rationally acyclic spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.CWComplexes

variable {X : Type*} [TopologicalSpace X]

/-- Finite generation turns the torsion in positive degrees into finite groups. -/
theorem rationallyAcyclic_finite_homology [RationallyAcyclicSpace X]
    [h : FinitelyGeneratedHomologySpace X] (m : ℕ) :
    Finite (SingularHomology ℤ X (m + 1)) := by
  have hfg := h.fg (m + 1)
  have heq : (SingularHomology ℤ X (m + 1)).isModule =
      AddCommGroup.toIntModule _ := Subsingleton.elim _ _
  rw [heq] at hfg
  have := Module.Finite.iff_addGroup_fg.mp hfg
  exact AddCommGroup.finite_of_fg_isAddTorsion _ (rationallyAcyclic_homology_torsion m)

/-- In degree one this gives finiteness of the fundamental group when it is abelian. -/
theorem rationallyAcyclic_fgHomology_abelian_finiteFundamentalGroup
    [h : RationallyAcyclicSpace X] [FinitelyGeneratedHomologySpace X]
    [AbelianFundamentalGroupSpace X] : FiniteFundamentalGroupSpace X := by
  have := h.pathConnected
  have := rationallyAcyclic_finite_homology (X := X) 0
  refine ⟨fun x ↦ ?_⟩
  exact Finite.of_equiv _ (Multiplicative.ofAdd.trans
    (abelianFundamentalGroupMulEquivH1 x).symm.toEquiv)

end TopologyByExample.CWComplexes

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.CWHopfUnit
section _Consolidated_004

/-!
# Units for the product induced by an H-space multiplication

The projection of the cross product of two cycles agrees up to a boundary
with evaluation of the augmentation on the omitted factor. For the unit
cycle the naturality of the cross product reduces multiplication to the
left or right unit map, which is homotopic to the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

open CategoryTheory

universe u

private def pr₁ : Transform prodSing.{u} first :=
  mkTransform (fun _ ↦ singMap ContinuousMap.fst) (by
    intro X Y f x
    exact (singMap_comp ContinuousMap.fst (f.1.hom.prodMap f.2.hom) x).symm.trans
      (singMap_comp f.1.hom ContinuousMap.fst x))

private def pr₂ : Transform prodSing.{u} second :=
  mkTransform (fun _ ↦ singMap ContinuousMap.snd) (by
    intro X Y f x
    exact (singMap_comp ContinuousMap.snd (f.1.hom.prodMap f.2.hom) x).symm.trans
      (singMap_comp f.2.hom ContinuousMap.snd x))

private lemma first_exact : freePair.{u}.Exact first := fun i ↦ sing_exact i.1

private lemma second_exact : freePair.{u}.Exact second := fun i ↦ sing_exact i.2

variable {X : Type u} [TopologicalSpace X]

private lemma project_homotopic (s : Split X) (f : C(X, X))
    (hf : f.Homotopic (ContinuousMap.id X)) (x : V (SX X)) :
    s.P ((singMap f).app (s.P x)) = s.P x := by
  induction x using lin with
  | zero => simp only [map_zero]
  | add _ _ ha hb => simp only [map_add, ha, hb]
  | smul _ _ ha => simp only [map_smul, ha]
  | basis i =>
    obtain ⟨n, σ⟩ := i
    rw [← incl_e, s.P_incl, singMap_incl, s.P_incl, s.homotopy _ _ hf, concreteMapChain_id,
      LinearMap.id_apply, s.pi]

private lemma project_homologous (s : Split X) (f : C(X, X))
    (hf : f.Homotopic (ContinuousMap.id X)) (x : V (SX X)) (hx : s.P x = x)
    (u w : V (SX X)) (hw : (sing X).d w = u - x) : s.P ((singMap f).app u) = x := by
  have h := s.kills ((singMap f).app w)
  rw [(singMap f).d, hw, map_sub, map_sub, sub_eq_zero] at h
  rw [h]
  simpa only [hx] using project_homotopic s f hf x

private lemma cross_nat (f g : C(X, X)) (x y : V (SX X)) :
    cross.app (TopCat.of X, TopCat.of X) (tens ((singMap f).app x) ((singMap g).app y)) =
    (singMap (f.prodMap g)).app (cross.app (TopCat.of X, TopCat.of X) (tens x y)) := by
  let a : (TopCat.of X, TopCat.of X) ⟶ (TopCat.of X, TopCat.of X) :=
    (TopCat.ofHom f, TopCat.ofHom g)
  have h := cross.nat a (tens x y)
  rw [pair_map] at h
  exact h

variable [HSpace X]

/-- The singular zero-simplex at the distinguished point of an H-space. -/
def one : V (SX X) := e ⟨0, ContinuousMap.const _ HSpace.e⟩

theorem one_mem : one ∈ G (sing X).g 0 := e_mem _ _

theorem d_one : (sing X).d one = 0 := (sing X).d_zero one_mem

theorem aug_one : aug (sing X).g one = 1 := by rw [one, aug_e]; rfl

private lemma constant_one :
    (singMap (ContinuousMap.const X (HSpace.e : X))).app one = one := by
  rw [one, singMap_e]
  rfl

theorem unit_left (s : Split X) (x : V (SX X)) (hx : s.P x = x) :
    s.P ((singMap HSpace.hmul).app (cross.app (TopCat.of X, TopCat.of X) (tens one x))) = x := by
  have hdx := s.closed x
  rw [hx] at hdx
  have hcy : (tensor (sing X) (sing X)).d (tens one x) = 0 := by
    rw [d_tens, d_one, hdx]
    simp only [map_zero, LinearMap.zero_apply, add_zero]
  obtain ⟨w, hw⟩ := freePair.homologous second_exact (pr₂.comp cross) (projTwo first second)
    (TopCat.of X, TopCat.of X) (x := tens one x) hcy
  let y := cross.app (TopCat.of X, TopCat.of X) (tens one x)
  change (sing X).d w = (singMap ContinuousMap.snd).app y - cap (aug (sing X).g) (tens one x)
    at hw
  rw [cap_tens, aug_one, one_smul] at hw
  have h := cross_nat (ContinuousMap.const X HSpace.e) (ContinuousMap.id X) one x
  rw [constant_one, singMap_id] at h
  rw [h, ← singMap_comp]
  let f := HSpace.hmul.comp ((ContinuousMap.const X HSpace.e).prodMk (ContinuousMap.id X))
  change s.P ((singMap (f.comp ContinuousMap.snd)).app y) = x
  rw [singMap_comp]
  exact project_homologous s f ⟨HSpace.eHmul.toHomotopy⟩ x hx _ w hw

theorem unit_right (s : Split X) (x : V (SX X)) (hx : s.P x = x) :
    s.P ((singMap HSpace.hmul).app (cross.app (TopCat.of X, TopCat.of X) (tens x one))) = x := by
  have hdx := s.closed x
  rw [hx] at hdx
  have hcy : (tensor (sing X) (sing X)).d (tens x one) = 0 := by
    rw [d_tens, d_one, hdx]
    simp only [map_zero, LinearMap.zero_apply, add_zero]
  obtain ⟨w, hw⟩ := freePair.homologous first_exact (pr₁.comp cross) (projOne first second)
    (TopCat.of X, TopCat.of X) (x := tens x one) hcy
  let y := cross.app (TopCat.of X, TopCat.of X) (tens x one)
  change (sing X).d w = (singMap ContinuousMap.fst).app y -
    capR (aug (sing X).g) (tens x one) at hw
  rw [capR_tens, aug_one, one_smul] at hw
  have h := cross_nat (ContinuousMap.id X) (ContinuousMap.const X HSpace.e) x one
  rw [constant_one, singMap_id] at h
  rw [h, ← singMap_comp]
  let f := HSpace.hmul.comp ((ContinuousMap.id X).prodMk (ContinuousMap.const X HSpace.e))
  change s.P ((singMap (f.comp ContinuousMap.fst)).app y) = x
  rw [singMap_comp]
  exact project_homologous s f ⟨HSpace.hmulE.toHomotopy⟩ x hx _ w hw

end TopologyByExample.CWComplexes.Hopf

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.CWHopfTrace
section _Consolidated_005

/-!
# Euler characteristic from a graded commutator

A degree-raising map and a lowering map whose graded commutator is the identity
force the alternating sum of dimensions to vanish. The argument works in odd
and even degree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

open LinearMap Finset

/-- The supertrace of a graded commutator is zero. -/
theorem trace_zero (H : ℕ → Type*) [∀ n, AddCommGroup (H n)] [∀ n, Module 𝕜 (H n)]
    [∀ n, Module.Finite 𝕜 (H n)] (N : ℕ) (hN : ∀ n, N ≤ n → Subsingleton (H n))
    (m : ℕ) (_hm : 0 < m) (M : ∀ n, H n →ₗ[𝕜] H (m + n)) (D : ∀ n, H (m + n) →ₗ[𝕜] H n)
    (hlo : ∀ n < m, ∀ x, D n (M n x) = x)
    (hhi : ∀ n, ∀ x, D (m + n) (M (m + n) x) = x + (-1 : 𝕜) ^ m • M n (D n x)) :
    (↑(∑ n ∈ range N, (-1 : ℤ) ^ n * (Module.finrank 𝕜 (H n) : ℤ) : ℤ) : 𝕜) = 0 := by
  let t (n : ℕ) := (-1 : 𝕜) ^ n * trace 𝕜 _ (D n ∘ₗ M n)
  let e (n : ℕ) := (-1 : 𝕜) ^ n * (Module.finrank 𝕜 (H n) : 𝕜)
  let f (n : ℕ) := t n - e n
  have low (n : ℕ) (hn : n < m) : f n = 0 := by
    have he : D n ∘ₗ M n = LinearMap.id := LinearMap.ext (hlo n hn)
    simp only [f, t, e, he, trace_id, sub_self]
  have high (n : ℕ) : f (m + n) = t n := by
    have he : D (m + n) ∘ₗ M (m + n) =
        LinearMap.id + (-1 : 𝕜) ^ m • (M n ∘ₗ D n) := LinearMap.ext (hhi n)
    dsimp only [f, t, e]
    rw [he, map_add, trace_id, map_smul, smul_eq_mul, trace_comp_comm', pow_add]
    have hs : (-1 : 𝕜) ^ m * (-1) ^ m = 1 := by rw [← mul_pow]; simp only [mul_neg, mul_one,
        neg_neg, one_pow]
    linear_combination (-1 : 𝕜) ^ n * trace 𝕜 _ (D n ∘ₗ M n) * hs
  have top (n : ℕ) : f (N + n) = 0 := by
    have := hN (N + n) (by omega)
    have he : D (N + n) ∘ₗ M (N + n) = LinearMap.id := LinearMap.ext fun _ ↦
      Subsingleton.elim _ _
    simp only [f, t, e, he, trace_id, sub_self]
  have eq : ∑ n ∈ range (m + N), f n = ∑ n ∈ range N, t n := by
    rw [sum_range_add, sum_eq_zero (fun i hi ↦ low i (mem_range.mp hi)), zero_add]
    exact sum_congr rfl fun i _ ↦ high i
  rw [Nat.add_comm m N, sum_range_add, sum_eq_zero (s := range m) (fun i _ ↦ top i),
    add_zero] at eq
  simp only [f, sum_sub_distrib, sub_eq_self] at eq
  unfold e at eq
  push_cast
  exact eq

end TopologyByExample.CWComplexes.Hopf

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.CWHopfTensorBraid
section _Consolidated_006

/-!
# Graded interchange of the two middle factors

Interchanging a degree `n` and a degree `m` factor multiplies the tensor by
`(-1)^(n*m)`. Lowering either degree by one changes this coefficient by the
sign of the other factor, so the interchange is a chain map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

variable (A B : Chains.{u})

theorem sign_tens (x : V A.B) (y : V B.B) :
    sign (tensor A B) (tens x y) = tens (sign A x) (sign B y) := by
  induction x using lin with
  | zero => simp only [map_zero, LinearMap.zero_apply]
  | add x x' hx hx' => simp only [map_add, LinearMap.add_apply, hx, hx']
  | smul r x hx => simp [hx]
  | basis i =>
    induction y using lin with
    | zero => simp
    | add y y' hy hy' => simp [hy, hy']
    | smul r y hy => simp only [map_smul, hy, sign_e, LinearMap.smul_apply]
    | basis j =>
      rw [sign_mem (tensor A B) (tens_mem A B (e_mem _ _) (e_mem _ _)), sign_e, sign_e]
      rw [pow_add, mul_smul]
      simp only [map_smul, LinearMap.smul_apply]
      exact smul_comm _ _ _

theorem sign_grading {n : ℕ} {x : V A.B} (hx : x ∈ G A.g n) : sign A x ∈ G A.g n := by
  rw [sign_mem A hx]
  exact Submodule.smul_mem _ _ hx

/-- The graded interchange on the product basis. -/
def braidLinear : V ((A.B × A.B) × B.B × B.B) →ₗ[𝕜] V ((A.B × B.B) × A.B × B.B) :=
  extend fun p ↦ (-1 : 𝕜) ^ (A.g p.1.2 * B.g p.2.1) • e ((p.1.1, p.2.1), p.1.2, p.2.2)

private theorem interchange {n m : ℕ} {x : V A.B} {y : V B.B}
    (hx : x ∈ G A.g n) (hy : y ∈ G B.g m) (a : V A.B) (b : V B.B) :
    braidLinear A B (tens (tens a x) (tens y b)) =
      (-1 : 𝕜) ^ (n * m) • tens (tens a y) (tens x b) := by
  refine glin hx (by simp) (fun u v hu hv ↦ by simp [hu, hv, smul_add])
    (fun r u hu ↦ by
      simp only [map_smul, LinearMap.smul_apply, hu]
      exact smul_comm _ _ _) (fun i hi ↦ ?_)
  refine glin hy (by simp) (fun u v hu hv ↦ by simp [hu, hv, smul_add])
    (fun r u hu ↦ by
      simp only [map_smul, LinearMap.smul_apply, hu]
      exact smul_comm _ _ _) (fun j hj ↦ ?_)
  induction a using lin with
  | zero => simp only [map_zero, LinearMap.zero_apply, smul_zero]
  | add _ _ ha hb => simp only [map_add, LinearMap.add_apply, ha, hb, smul_add]
  | smul _ _ ha => simp only [map_smul, LinearMap.smul_apply, ha]; exact smul_comm _ _ _
  | basis k =>
    induction b using lin with
    | zero => simp only [tens_e, map_zero, smul_zero]
    | add _ _ ha hb => simp only [map_add, ha, hb, smul_add]
    | smul _ _ ha => simp only [map_smul, ha]; exact smul_comm _ _ _
    | basis l => simp only [braidLinear, tens_e, extend_e, hi, hj]

private theorem interchange_dx {n m : ℕ} {x : V A.B} {y : V B.B}
    (hx : x ∈ G A.g n) (hy : y ∈ G B.g m) (a : V A.B) (b : V B.B) :
    braidLinear A B (tens (tens a (A.d x)) (tens y b)) =
      (-1 : 𝕜) ^ (n * m) • tens (tens a (sign B y)) (tens (A.d x) b) := by
  cases n with
  | zero => simp only [A.d_zero hx, map_zero, LinearMap.zero_apply, zero_mul, pow_zero, smul_zero]
  | succ n =>
    rw [interchange A B (A.d_mem hx) hy, sign_mem B hy]
    simp only [Nat.add_sub_cancel, Nat.succ_mul, pow_add, map_smul, LinearMap.smul_apply,
      smul_smul, mul_assoc]
    rw [← mul_pow]
    norm_num

private theorem interchange_dy {n m : ℕ} {x : V A.B} {y : V B.B}
    (hx : x ∈ G A.g n) (hy : y ∈ G B.g m) (a : V A.B) (b : V B.B) :
    braidLinear A B (tens (tens a (sign A x)) (tens (B.d y) b)) =
      (-1 : 𝕜) ^ (n * m) • tens (tens a (B.d y)) (tens x b) := by
  cases m with
  | zero => simp only [B.d_zero hy, map_zero, LinearMap.zero_apply, mul_zero, pow_zero, smul_zero]
  | succ m =>
    rw [interchange A B (sign_grading A hx) (B.d_mem hy), sign_mem A hx]
    simp only [Nat.add_sub_cancel, Nat.mul_succ, pow_add, map_smul, LinearMap.smul_apply,
      smul_smul]

private theorem interchange_d {n m : ℕ} {x : V A.B} {y : V B.B}
    (hx : x ∈ G A.g n) (hy : y ∈ G B.g m) (a : V A.B) (b : V B.B) :
    (tensor (tensor A B) (tensor A B)).d
      (braidLinear A B (tens (tens a x) (tens y b))) =
      braidLinear A B ((tensor (tensor A A) (tensor B B)).d
        (tens (tens a x) (tens y b))) := by
  rw [interchange A B hx hy, map_smul, d_tens, d_tens, d_tens, d_tens, d_tens, d_tens,
    sign_tens, sign_tens]
  simp only [map_add, LinearMap.add_apply,
    interchange_dx A B hx hy, interchange_dy A B hx hy,
    interchange A B (sign_grading A hx) (sign_grading B hy), interchange A B hx hy, smul_add]
  exact add_add_add_comm _ _ _ _

/-- Interchange the middle tensor factors with the Koszul sign. -/
def braid : Morphism (tensor (tensor A A) (tensor B B)) (tensor (tensor A B) (tensor A B)) where
  app := braidLinear A B
  d := by
    intro z
    induction z using lin with
    | zero => simp only [map_zero]
    | add _ _ ha hb => simp only [map_add, ha, hb]
    | smul _ _ ha => simp only [map_smul, ha]
    | basis p =>
      obtain ⟨⟨i, j⟩, k, l⟩ := p
      simpa only [tens_e] using
        interchange_d A B (e_mem _ j) (e_mem _ k) (e i) (e l)
  g := by
    intro n z hz
    refine glin hz (by simp) (fun a b ha hb ↦ ?_) (fun r a ha ↦ ?_) (fun p hp ↦ ?_)
    · rw [map_add]
      exact Submodule.add_mem _ ha hb
    · rw [map_smul]
      exact Submodule.smul_mem _ r ha
    obtain ⟨⟨i,j⟩, k,l⟩ := p
    change A.g i + A.g j + (B.g k + B.g l) = n at hp
    rw [← hp, add_add_add_comm, braidLinear, extend_e]
    exact Submodule.smul_mem _ _ (e_mem (tensor (tensor A B) (tensor A B)).g ((i,k),j,l))
  a := by
    intro z
    induction z using lin with
    | zero => simp only [map_zero]
    | add _ _ ha hb => simp only [map_add, ha, hb]
    | smul _ _ ha => simp only [map_smul, ha, smul_eq_mul]
    | basis p =>
      obtain ⟨⟨i, j⟩, k, l⟩ := p
      rw [braidLinear, extend_e, map_smul, aug_e, aug_e]
      simp only [tensorDegree, smul_eq_mul]
      by_cases hj : A.g j = 0
      · simp only [hj, zero_mul, pow_zero, zero_add, Nat.add_eq_zero_iff, and_assoc, mul_ite,
          mul_one, mul_zero, add_zero]
      · simp only [Nat.add_eq_zero_iff, hj, false_and, and_false, ↓reduceIte, mul_zero]

theorem braid_tens {n m : ℕ} {x : V A.B} {y : V B.B}
    (hx : x ∈ G A.g n) (hy : y ∈ G B.g m) (a : V A.B) (b : V B.B) :
    (braid A B).app (tens (tens a x) (tens y b)) =
      (-1 : 𝕜) ^ (n * m) • tens (tens a y) (tens x b) :=
  interchange A B hx hy a b

end TopologyByExample.CWComplexes.Hopf

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.CWHopfCartan
section _Consolidated_007

/-!
# Naturality of the diagonal and its compatibility with the cross product

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

open CategoryTheory

variable {A B C D : Chains.{u}}

/-- Exactness of tensor products on contractible models. -/
theorem tensor_exact (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    [ContractibleSpace X] [ContractibleSpace Y] :
    (tensor (sing X) (sing Y)).Acyclic ∧ ∃ b, (tensor (sing X) (sing Y)).g b = 0 := by
  obtain ⟨x, hx⟩ := sing_vertex X
  obtain ⟨y, hy⟩ := sing_vertex Y
  exact ⟨tensor_sing_acyclic X Y, (x, y), congrArg₂ (· + ·) hx hy⟩

theorem diag_exact : freeSing.{u}.Exact (pair singular singular) := by
  intro i
  have := model_contractible.{u} i.down
  exact tensor_exact (Δ i.down) (Δ i.down)

/-- A natural chain diagonal, unique up to homotopy. -/
def diag : Transform singular.{u} (pair singular singular) := freeSing.transform diag_exact

theorem cross_exact : freePair.{u}.Exact (pair prodSing prodSing) := by
  intro i
  let X := Δ.{u} i.1.down
  let Y := Δ.{u} i.2.down
  have hx : ContractibleSpace X := model_contractible _
  have hy : ContractibleSpace Y := model_contractible _
  exact tensor_exact (X × Y) (X × Y)

theorem braid_natural (f : Morphism A C) (g : Morphism B D) (x) :
    (braid C D).app ((tmap (tmap f f) (tmap g g)).app x) =
      (tmap (tmap f g) (tmap f g)).app ((braid A B).app x) := by
  induction x using lin with
  | zero => simp only [map_zero]
  | add _ _ ha hb => simp only [map_add, ha, hb]
  | smul _ _ ha => simp only [map_smul, ha]
  | basis z =>
    obtain ⟨⟨i, j⟩, k, l⟩ := z
    rw [← tens_e, ← tens_e i j, ← tens_e k l, tmap_tens, tmap_tens, tmap_tens,
      braid_tens _ _ (f.g (e_mem _ j)) (g.g (e_mem _ k)),
      braid_tens _ _ (e_mem _ j) (e_mem _ k), map_smul, tmap_tens, tmap_tens, tmap_tens]

private def diagProd : Transform prodSing.{u} (pair prodSing prodSing) :=
  mkTransform (fun X ↦ diag.atObj (TopCat.of (X.1 × X.2))) (by
    intro X Y a x
    exact diag.nat (TopCat.ofHom (a.1.hom.prodMap a.2.hom)) x)

private def diagFirst : Transform first.{u} (pair first first) :=
  mkTransform (fun X ↦ diag.atObj X.1) (by intro X Y a x; exact diag.nat a.1 x)

private def diagSecond : Transform second.{u} (pair second second) :=
  mkTransform (fun X ↦ diag.atObj X.2) (by intro X Y a x; exact diag.nat a.2 x)

private def switch : Transform (pair (pair first.{u} first) (pair second second))
    (pair (pair first second) (pair first second)) :=
  mkTransform (fun X ↦ braid (sing X.1) (sing X.2)) (by
    intro X Y a x
    exact braid_natural (singMap a.1.hom) (singMap a.2.hom) x)

/-- Homology of total chains. -/
def Related (A : Chains.{u}) (x y : V A.B) := ∃ z, A.d z = x - y

theorem Related.map {x y : V A.B} (h : Related A x y) (f : Morphism A B) :
    Related B (f.app x) (f.app y) := by
  obtain ⟨z, hz⟩ := h
  exact ⟨f.app z, by rw [f.d, hz, map_sub]⟩

theorem Related.trans {x y z : V A.B} (h : Related A x y) (g : Related A y z) :
    Related A x z := by
  obtain ⟨a, ha⟩ := h
  obtain ⟨b, hb⟩ := g
  exact ⟨a + b, by rw [map_add, ha, hb]; abel⟩

theorem Related.eq {x y : V A.B} (h : Related A x y) (p : Retraction A) :
    p.R.app x = p.R.app y := by
  obtain ⟨z, hz⟩ := h
  rw [← sub_eq_zero, ← map_sub, ← hz, ← p.R.d, p.closed]

theorem Retraction.related (p : Retraction A) {x : V A.B} (hx : A.d x = 0) :
    Related A x (p.R.app x) :=
  ⟨p.h x, by simpa only [hx, map_zero, add_zero] using p.dh x⟩

variable (X : Type u) [TopologicalSpace X]

/-- Diagonal on one space. -/
abbrev δ : Morphism (sing X) (tensor (sing X) (sing X)) :=
  diag.atObj (TopCat.of X)

/-- Cross product on two copies of one space. -/
abbrev χ : Morphism (tensor (sing X) (sing X)) (sing (X × X)) :=
  cross.atObj (TopCat.of X, TopCat.of X)

/-- The diagonal of a product is homologous to the product of diagonals
after interchanging the middle two factors with the Koszul sign. -/
theorem cartan {z : V (SX X × SX X)} (hz : (tensor (sing X) (sing X)).d z = 0) :
    Related (tensor (sing (X × X)) (sing (X × X)))
      ((δ (X × X)).app ((χ X).app z))
      ((tmap (χ X) (χ X)).app ((braid (sing X) (sing X)).app
        ((tmap (δ X) (δ X)).app z))) :=
  freePair.homologous cross_exact (diagProd.comp cross)
    ((cross.prod cross).comp (switch.comp (diagFirst.prod diagSecond)))
    (TopCat.of X, TopCat.of X) hz

end TopologyByExample.CWComplexes.Hopf

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.CWHopfCompatibility
section _Consolidated_008

/-!
# Projected operations on representative cycles

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

variable {A B C : Chains.{u}}

theorem through (f : Morphism A B) (p : Retraction A) (q : Retraction B)
    {x : V A.B} (hx : A.d x = 0) :
    q.R.app (f.app x) = q.R.app (f.app (p.R.app x)) :=
  ((p.related hx).map f).eq q

theorem compose_tmap (f : Morphism B C) (g : Morphism A B) (x) :
    (tmap f f).app ((tmap g g).app x) = (tmap (f.comp g) (f.comp g)).app x := by
  induction x using lin with
  | zero => simp only [map_zero]
  | add _ _ ha hb => simp only [map_add, ha, hb]
  | smul _ _ ha => simp only [map_smul, ha]
  | basis z =>
    obtain ⟨i, j⟩ := z
    rw [← tens_e, tmap_tens, tmap_tens, tmap_tens]
    rfl

variable {X : Type u} [TopologicalSpace X]

/-- A projection preserves its representative cycles. -/
theorem Split.cycle (s : Split X) {x} (h : s.P x = x) : (sing X).d x = 0 :=
  h ▸ s.closed x

namespace Split

variable (s : Split X)

/-- Tensor product of the two projections. -/
abbrev PP : Morphism (tensor (sing X) (sing X)) (tensor (sing X) (sing X)) :=
  tmap s.retraction.R s.retraction.R

/-- The diagonal projected onto chosen representatives. -/
abbrev com : Morphism (sing X) (tensor (sing X) (sing X)) := s.PP.comp (δ X)

theorem first_com {x} (h : s.P x = x) :
    capR (aug (sing X).g) (s.com.app x) = x := by
  have he : Related (sing X) (capR (aug (sing X).g) ((δ X).app x)) x :=
    freeSing.homologous sing_exact ((projOne singular singular).comp diag)
      (Transform.id singular) (TopCat.of X) (s.cycle h)
  exact (fst_map s.retraction.R s.retraction.R _).trans ((he.eq s.retraction).trans h)

theorem second_com {x} (h : s.P x = x) :
    cap (aug (sing X).g) (s.com.app x) = x := by
  have he : Related (sing X) (cap (aug (sing X).g) ((δ X).app x)) x :=
    freeSing.homologous sing_exact ((projTwo singular singular).comp diag)
      (Transform.id singular) (TopCat.of X) (s.cycle h)
  exact (snd_map s.retraction.R s.retraction.R _).trans ((he.eq s.retraction).trans h)

variable [HSpace X]

/-- Product of total singular chains induced by an H-space multiplication. -/
abbrev μ (X : Type u) [TopologicalSpace X] [HSpace X] :
    Morphism (tensor (sing X) (sing X)) (sing X) :=
  (singMap HSpace.hmul).comp (χ X)

/-- Multiplication projected onto representatives. -/
abbrev mul : Morphism (tensor (sing X) (sing X)) (sing X) :=
  s.retraction.R.comp (μ X)

private theorem cartan_mul {z : V (SX X × SX X)} (hz : (tensor (sing X) (sing X)).d z = 0) :
    Related (tensor (sing X) (sing X))
      ((δ X).app ((μ X).app z))
      ((tmap (μ X) (μ X)).app ((braid (sing X) (sing X)).app
        ((tmap (δ X) (δ X)).app z))) := by
  let m : Morphism (sing (X × X)) (sing X) := singMap HSpace.hmul
  have hn (x) : (δ X).app (m.app x) = (tmap m m).app ((δ (X × X)).app x) :=
    diag.nat (TopCat.ofHom HSpace.hmul) x
  have h := (cartan X hz).map (tmap m m)
  rw [← hn, compose_tmap] at h
  exact h

/-- The coproduct respects multiplication on cycles, with the middle factors interchanged. -/
theorem compatible {x y : V (SX X)} (hx : s.P x = x) (hy : s.P y = y) :
    s.com.app (s.mul.app (tens x y)) =
      (tmap s.mul s.mul).app ((braid (sing X) (sing X)).app
        (tens (s.com.app x) (s.com.app y))) := by
  let z := tens x y
  let b := braid (sing X) (sing X)
  let r := s.retraction.tensor s.retraction
  let w := (tmap (δ X) (δ X)).app z
  let a := (tmap (μ X) (μ X)).comp b
  have hz : (tensor (sing X) (sing X)).d z = 0 := by
    dsimp only [z]
    rw [d_tens, s.cycle hx, s.cycle hy]
    simp only [map_zero, LinearMap.zero_apply, add_zero]
  have hw : (tensor (tensor (sing X) (sing X)) (tensor (sing X) (sing X))).d w = 0 := by
    dsimp only [w]
    rw [ (tmap (δ X) (δ X)).d, hz, map_zero]
  have hm : (sing X).d ((μ X).app z) = 0 := by rw [(μ X).d, hz, map_zero]
  calc
    _ = r.R.app ((δ X).app ((μ X).app z)) := (through (δ X) s.retraction r hm).symm
    _ = r.R.app (a.app w) := (cartan_mul hz).eq r
    _ = r.R.app (a.app ((r.tensor r).R.app w)) := through a (r.tensor r) r hw
    _ = _ := by
      change (tmap s.retraction.R s.retraction.R).app
        ((tmap (μ X) (μ X)).app (b.app ((tmap s.PP s.PP).app
          ((tmap (δ X) (δ X)).app (tens x y))))) = _
      rw [compose_tmap, tmap_tens, tmap_tens]
      rfl

end Split

end TopologyByExample.CWComplexes.Hopf

end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.CWHopfPrimitive
section _Consolidated_009

/-!
# Primitivity in the first nonvanishing positive degree

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

open Convexity

namespace Split
variable {X : Type u} [TopologicalSpace X] [HSpace X] (s : Split X)

/-- Representative of the unit in degree zero. -/
def U : V (SX X) := s.P one

theorem U_mem : s.U ∈ G (sing X).g 0 := s.retraction.R.g one_mem

theorem mul_U_left (x : V (SX X)) (h : s.P x = x) : s.mul.app (tens s.U x) = x := by
  have hz : (tensor (sing X) (sing X)).d (tens one x) = 0 := by
    rw [d_tens, d_one, s.cycle h]
    simp only [map_zero, LinearMap.zero_apply, add_zero]
  have ht : s.mul.app (tens one x) =
      s.mul.app ((tmap s.retraction.R s.retraction.R).app (tens one x)) :=
    through (μ X) (s.retraction.tensor s.retraction) s.retraction hz
  rw [tmap_tens] at ht
  change s.mul.app (tens one x) = s.mul.app (tens s.U (s.P x)) at ht
  rw [h] at ht
  exact ht.symm.trans (unit_left s x h)

theorem mul_U_right (x : V (SX X)) (h : s.P x = x) : s.mul.app (tens x s.U) = x := by
  have hz : (tensor (sing X) (sing X)).d (tens x one) = 0 := by
    rw [d_tens, s.cycle h, d_one]
    simp only [map_zero, LinearMap.zero_apply, add_zero]
  have ht : s.mul.app (tens x one) =
      s.mul.app ((tmap s.retraction.R s.retraction.R).app (tens x one)) :=
    through (μ X) (s.retraction.tensor s.retraction) s.retraction hz
  rw [tmap_tens] at ht
  change s.mul.app (tens x one) = s.mul.app (tens (s.P x) s.U) at ht
  rw [h] at ht
  exact ht.symm.trans (unit_right s x h)

variable [PathConnectedSpace X]

theorem vertex_eq (i : SX X) (hi : (sing X).g i = 0) : s.P (e i) = s.U := by
  obtain ⟨n, t⟩ := i
  change n = 0 at hi
  subst n
  obtain ⟨γ⟩ := PathConnectedSpace.joined (HSpace.e : X) (t (.single 0))
  have h0 : (pathToSimplex γ).comp (stdFaceMap (0 : Fin 2)) = t := by
    ext x
    have hx : x = .single 0 := Subsingleton.elim x _
    subst x
    simp only [Nat.reduceAdd, pathToSimplex, Fin.isValue, stdFaceMap, Fin.succAbove_zero,
        ContinuousMap.comp_assoc, ContinuousMap.comp_apply, ContinuousMap.coe_mk,
        StdSimplex.map_single, Fin.succ_zero_eq_one, Homeomorph.coe_toContinuousMap,
        StdSimplex.homeomorphI_single_one, Path.coe_toContinuousMap, Path.target]
  have h1 : (pathToSimplex γ).comp (stdFaceMap (1 : Fin 2)) = constSimplex 0 HSpace.e := by
    ext x
    have hx : x = .single 0 := Subsingleton.elim x _
    subst x
    simp only [Nat.reduceAdd, pathToSimplex, Fin.isValue, stdFaceMap, ContinuousMap.comp_assoc,
        ContinuousMap.comp_apply, ContinuousMap.coe_mk, StdSimplex.map_single, ne_eq, one_ne_zero,
        not_false_eq_true, Fin.succAbove_ne_zero_zero, Homeomorph.coe_toContinuousMap,
        StdSimplex.homeomorphI_single_zero, Path.coe_toContinuousMap, Path.source, constSimplex,
        ContinuousMap.const_apply]
  have hp := s.kills (incl X 1 (Finsupp.single (pathToSimplex γ) 1))
  rw [d_incl, concreteBoundary_single, Fin.sum_univ_two] at hp
  simp only [h0, h1, Fin.val_zero, pow_zero, one_smul, Fin.val_one, pow_one,
    neg_smul, ← sub_eq_add_neg, map_sub, sub_eq_zero] at hp
  change s.P (incl X 0 (e t)) = s.P (incl X 0 (e (constSimplex 0 HSpace.e))) at hp
  rw [incl_e, incl_e] at hp
  exact hp

omit [HSpace X] [PathConnectedSpace X] in
theorem PP_tens (x y) : s.PP.app (tens x y) = tens (s.P x) (s.P y) :=
  tmap_tens _ _ _ _

omit [HSpace X] [PathConnectedSpace X] in
theorem P_mem {n x} (h : x ∈ G (sing X).g n) : s.P x ∈ G (sing X).g n :=
  s.retraction.R.g h

/-- Only the two end bidegrees can contribute to the diagonal in least positive degree. -/
theorem primitive {m : ℕ} (hm : 0 < m)
    (hl : ∀ n, 0 < n → n < m → ∀ x ∈ G (sing X).g n, s.P x = 0)
    {z} (hz : z ∈ G (sing X).g m) (hp : s.P z = z) :
    s.com.app z = tens z s.U + tens s.U z := by
  let a := aug (sing X).g
  have hsplit (w) (hw : w ∈ G (tensor (sing X) (sing X)).g m) :
      s.PP.app w = tens (capR a (s.PP.app w)) s.U + tens s.U (cap a (s.PP.app w)) := by
    refine glin hw (by simp) (fun _ _ ha hb ↦ ?_) (fun r x hx ↦ ?_) (fun p h ↦ ?_)
    · simp only [map_add, LinearMap.add_apply]
      rw [add_add_add_comm]
      exact congrArg₂ (· + ·) ha hb
    · rw [map_smul, map_smul, map_smul, map_smul, map_smul, LinearMap.smul_apply, ← smul_add]
      exact congrArg (r • ·) hx
    obtain ⟨i, j⟩ := p
    change (sing X).g i + (sing X).g j = m at h
    rw [← tens_e, PP_tens, capR_tens, cap_tens]
    dsimp only [a]
    rw [s.aug_P, s.aug_P, aug_e, aug_e]
    by_cases hi : (sing X).g i = 0
    · have hj : (sing X).g j ≠ 0 := by omega
      rw [ite_eq_right hj, ite_eq_left hi, s.vertex_eq i hi]
      simp only [zero_smul, map_zero, LinearMap.zero_apply, one_smul, zero_add]
    by_cases hj : (sing X).g j = 0
    · rw [ite_eq_right hi, ite_eq_left hj, s.vertex_eq j hj]
      simp only [one_smul, zero_smul, map_zero, add_zero]
    rw [ite_eq_right hi, ite_eq_right hj,
      hl ((sing X).g i) (by omega) (by omega) _ (e_mem (sing X).g i)]
    simp only [map_zero, LinearMap.zero_apply, smul_zero, zero_smul, add_zero]
  have hs := hsplit _ ((δ X).g hz)
  change s.com.app z = tens (capR a (s.com.app z)) s.U + tens s.U (cap a (s.com.app z)) at hs
  rw [s.first_com hp, s.second_com hp] at hs
  exact hs

end Split

end TopologyByExample.CWComplexes.Hopf

end
end _Consolidated_009

-- Source: TopologyByExample.Theorems.CWHopfEuler
section _Consolidated_010

/-!
# Passing a graded commutator to the Euler characteristic

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf.Split

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

variable {X : Type*} [TopologicalSpace X] (s : Split X)

/-- Opposite degree operators on representative cycles with graded commutator one. -/
def Commutator : Prop :=
  ∃ m : ℕ, 0 < m ∧ ∃ M D : Module.End 𝕜 (V (SX X)),
    (∀ n, ∀ x ∈ G (sing X).g n, s.P x = x →
      M x ∈ G (sing X).g (m + n) ∧ s.P (M x) = M x) ∧
    (∀ n, ∀ x ∈ G (sing X).g n, s.P x = x →
      D x ∈ G (sing X).g (n - m) ∧ s.P (D x) = D x ∧ (n < m → D x = 0)) ∧
    (∀ x, s.P x = x → D (M x) = x + (-1 : 𝕜) ^ m • M (D x))

/-- A commutator forces the Euler characteristic to vanish in the field. -/
theorem euler (h : s.Commutator) {z : ℤ} (hz : HasEulerOver 𝕜 X z) : (z : 𝕜) = 0 := by
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.1 (hz.value.and hz.bounded)
  have htop (n : ℕ) (hn : N + 1 ≤ n) := (hN n (by omega)).2
  rw [← (hN N le_rfl).1]
  unfold partialEuler
  have hf := hz.finite
  obtain ⟨m, hm, M, D, hM, hD, he⟩ := h
  let j := fun n ↦ (incl X n).comp (s.i n)
  let k := fun n ↦ (s.p n).comp (proj X n)
  have kj (n) (x) : k n (j n x) = x := by simp only [LinearMap.coe_comp, Function.comp_apply,
      proj_incl, s.pi, k, j]
  have mem (n) (x) : j n x ∈ G (sing X).g n := incl_mem X n _
  have fix (n) (x) : s.P (j n x) = j n x := by simp only [LinearMap.coe_comp, Function.comp_apply,
      P_incl, s.pi, j]
  have jk (n) (x) (hx : x ∈ G (sing X).g n) (hp : s.P x = x) : j n (k n x) = x := by
    rw [show j n (k n x) = s.P (incl X n (proj X n x)) from (s.P_incl n _).symm,
      incl_proj X n hx, hp]
  have jM (n) (x) : j (m + n) (k (m + n) (M (j n x))) = M (j n x) :=
    (hM n _ (mem n x) (fix n x)).elim (jk _ _)
  refine trace_zero (fun n ↦ SingularHomology 𝕜 X n) (N + 1) htop m hm
    (fun n ↦ (k (m + n)).comp (M.comp (j n)))
    (fun n ↦ (k n).comp (D.comp (j (m + n)))) ?_ ?_
  · intro n hn x
    simp only [LinearMap.comp_apply, jM, he _ (fix n x),
      (hD n _ (mem n x) (fix n x)).2.2 hn, map_zero, smul_zero, add_zero, kj]
  intro n x
  obtain ⟨hd, hp, _⟩ := hD _ _ (mem (m + n) x) (fix _ _)
  rw [Nat.add_sub_cancel_left] at hd
  simp only [LinearMap.comp_apply, jM, he _ (fix (m + n) x), jk n _ hd hp,
    map_add, map_smul, kj]

end TopologyByExample.CWComplexes.Hopf.Split

end
end _Consolidated_010

-- Source: TopologyByExample.Theorems.CWHopfDetect
section _Consolidated_011

/-!
# Detecting the first positive homology group on representative cycles

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

/-- Choose a least-degree class together with a homogeneous dual functional. -/
theorem Split.detect {X : Type*} [TopologicalSpace X] (s : Split X)
    (h : ∃ n, 0 < n ∧ ¬Subsingleton (SingularHomology 𝕜 X n)) :
    ∃ m : ℕ, 0 < m ∧ (∀ n, 0 < n → n < m → ∀ x ∈ G (sing X).g n, s.P x = 0) ∧
      ∃ z ∈ G (sing X).g m, s.P z = z ∧ ∃ u : V (SX X) →ₗ[𝕜] 𝕜, u z = 1 ∧
        ∀ n, n ≠ m → ∀ x ∈ G (sing X).g n, u x = 0 := by
  classical
  have he := h
  let m := Nat.find he
  obtain ⟨hm, hh⟩ := Nat.find_spec he
  have : Nontrivial (SingularHomology 𝕜 X m) := not_subsingleton_iff_nontrivial.mp hh
  obtain ⟨v, hv⟩ := exists_ne (0 : SingularHomology 𝕜 X m)
  obtain ⟨f, hf, _⟩ := Submodule.exists_le_ker_of_notMem
    (show v ∉ (⊥ : Submodule 𝕜 (SingularHomology 𝕜 X m)) from hv)
  refine ⟨m, hm, ?_, incl X m (s.i m v), incl_mem X m _, ?_,
    (f v)⁻¹ • f.comp ((s.p m).comp (proj X m)), ?_, ?_⟩
  · intro n hn hnm x hx
    have : Subsingleton (SingularHomology 𝕜 X n) :=
      Classical.byContradiction fun ht ↦ (Nat.find_min he hnm) ⟨hn, ht⟩
    rw [← incl_proj X n hx, s.P_incl, Subsingleton.elim (s.p n _) 0, map_zero, map_zero]
  · rw [s.P_incl, s.pi]
  · simp only [LinearMap.smul_apply, LinearMap.coe_comp, Function.comp_apply, proj_incl, s.pi,
      smul_eq_mul, ne_eq, hf, not_false_eq_true, inv_mul_cancel₀]
  intro n hn x hx
  rw [← incl_proj X n hx]
  simp only [LinearMap.smul_apply, LinearMap.coe_comp, Function.comp_apply, proj_ne X hn.symm,
      map_zero, smul_eq_mul, mul_zero]

end TopologyByExample.CWComplexes.Hopf

end
end _Consolidated_011

-- Source: TopologyByExample.Theorems.CWHopfCap
section _Consolidated_012

/-!
# The cap product and multiplication by a primitive class

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

namespace Split

variable {X : Type u} [TopologicalSpace X] (s : Split X) {m : ℕ}
  {u : V (SX X) →ₗ[𝕜] 𝕜}

/-- Cap product on representatives using the projected diagonal. -/
def lower (u : V (SX X) →ₗ[𝕜] 𝕜) : Module.End 𝕜 (V (SX X)) :=
  (cap u).comp s.com.app

theorem lower_fixed (u : V (SX X) →ₗ[𝕜] 𝕜) (x) :
    s.P (s.lower u x) = s.lower u x := by
  suffices he : ∀ w, s.P (cap u (s.PP.app w)) = cap u (s.PP.app w) from he ((δ X).app x)
  intro w
  induction w using lin with
  | zero => simp only [map_zero]
  | add _ _ ha hb => simp only [map_add, ha, hb]
  | smul _ _ ha => simp only [map_smul, ha]
  | basis p =>
    obtain ⟨i, j⟩ := p
    rw [← tens_e, s.PP_tens, cap_tens, map_smul, s.idempotent]

theorem lower_mem (hu : ∀ p, p ≠ m → ∀ x ∈ G (sing X).g p, u x = 0)
    {n : ℕ} {x} (hx : x ∈ G (sing X).g n) :
    s.lower u x ∈ G (sing X).g (n - m) ∧ (n < m → s.lower u x = 0) := by
  suffices he : ∀ w ∈ G (tensor (sing X) (sing X)).g n,
      cap u w ∈ G (sing X).g (n - m) ∧ (n < m → cap u w = 0) from he _ (s.com.g hx)
  intro w hw
  refine glin hw (by simp) (fun _ _ ha hb ↦ ?_) (fun r _ ha ↦ ?_) (fun z h ↦ ?_)
  · rw [map_add]
    exact ⟨Submodule.add_mem _ ha.1 hb.1, fun h ↦ by rw [ha.2 h, hb.2 h, add_zero]⟩
  · rw [map_smul]
    exact ⟨Submodule.smul_mem _ _ ha.1, fun h ↦ by rw [ha.2 h, smul_zero]⟩
  obtain ⟨i, j⟩ := z
  change (sing X).g i + (sing X).g j = n at h
  rw [← tens_e, cap_tens]
  by_cases hi : (sing X).g i = m
  · exact ⟨Submodule.smul_mem _ _ (by rw [show n - m = (sing X).g j by omega]; exact e_mem _ _),
      fun _ ↦ by omega⟩
  · rw [hu _ hi _ (e_mem _ i), zero_smul]
    simp only [zero_mem, implies_true, and_self]

variable [HSpace X] {z : V (SX X)}

/-- Left multiplication by a representative. -/
def raise (z : V (SX X)) : Module.End 𝕜 (V (SX X)) :=
  s.mul.app.comp (tens z)

theorem raise_fixed (z x) : s.P (s.raise z x) = s.raise z x :=
  s.idempotent _

theorem raise_mem (hz : z ∈ G (sing X).g m) {n : ℕ} {x} (hx : x ∈ G (sing X).g n) :
    s.raise z x ∈ G (sing X).g (m + n) := s.mul.g (tens_mem _ _ hz hx)

omit [HSpace X] in
private theorem sign_move {n : ℕ} {x} (hx : x ∈ G (sing X).g n)
    (hu : ∀ p, p ≠ m → ∀ y ∈ G (sing X).g p, u y = 0) (y : V (SX X)) :
    (-1 : 𝕜) ^ (m * n) • (u x • y) = (-1 : 𝕜) ^ m • (u x • y) := by
  by_cases h : n = m
  · subst n
    rw [pow_mul]
    rcases Nat.even_or_odd m with hm | hm
    · rw [hm.neg_one_pow, one_pow]
    · rw [hm.neg_one_pow, hm.neg_one_pow]
  · rw [hu n h _ hx, zero_smul, smul_zero, smul_zero]

variable [PathConnectedSpace X]

private theorem eval_raise (hz : z ∈ G (sing X).g m) (hp : s.P z = z)
    (huz : u z = 1) (hu : ∀ p, p ≠ m → ∀ y ∈ G (sing X).g p, u y = 0) (i : SX X) :
    u (s.mul.app (tens z (s.P (e i)))) = aug (sing X).g (s.P (e i)) := by
  rw [s.aug_P, aug_e]
  by_cases hi : (sing X).g i = 0
  · rw [ite_eq_left hi, s.vertex_eq i hi, s.mul_U_right z hp, huz]
  · rw [ite_eq_right hi]
    exact hu (m + (sing X).g i) (by omega) _ (s.raise_mem hz (s.P_mem (e_mem _ i)))

private theorem cap_mul (hz : z ∈ G (sing X).g m) (hp : s.P z = z)
    (huz : u z = 1) (hu : ∀ p, p ≠ m → ∀ y ∈ G (sing X).g p, u y = 0) (w) :
    cap u ((tmap s.mul s.mul).app ((braid (sing X) (sing X)).app
      (tens (tens z s.U + tens s.U z) (s.PP.app w)))) =
      cap (aug (sing X).g) (s.PP.app w) +
        (-1 : 𝕜) ^ m • s.raise z (cap u (s.PP.app w)) := by
  induction w using lin with
  | zero => simp
  | add _ _ ha hb =>
    generalize tens z s.U + tens s.U z = t at ha hb ⊢
    simp only [map_add, ha, hb, smul_add]
    abel
  | smul r _ ha => simp only [map_smul, ha, smul_add]; rw [smul_comm r]
  | basis p =>
    obtain ⟨i, j⟩ := p
    have hi := s.P_mem (e_mem (sing X).g i)
    rw [← tens_e, s.PP_tens, LinearMap.map_add, LinearMap.add_apply,
      map_add, braid_tens _ _ s.U_mem hi, braid_tens _ _ hz hi, zero_mul, pow_zero, one_smul,
      map_add, map_smul, tmap_tens, tmap_tens, s.mul_U_left _ (s.idempotent _),
      s.mul_U_left _ (s.idempotent _), map_add, map_smul, cap_tens, cap_tens,
      cap_tens, cap_tens, s.eval_raise hz hp huz hu, sign_move hi hu, map_smul]
    rfl

/-- The cap product and left multiplication have graded commutator equal to the
identity on homology. The two terms in the coproduct of the primitive class give
the correction term and the identity respectively. -/
theorem commutator (hm : 0 < m)
    (hl : ∀ n, 0 < n → n < m → ∀ x ∈ G (sing X).g n, s.P x = 0)
    (hz : z ∈ G (sing X).g m) (hp : s.P z = z) (huz : u z = 1)
    (hu : ∀ p, p ≠ m → ∀ y ∈ G (sing X).g p, u y = 0)
    (x) (hx : s.P x = x) :
    s.lower u (s.raise z x) = x + (-1 : 𝕜) ^ m • s.raise z (s.lower u x) := by
  change cap u (s.com.app (s.mul.app (tens z x))) = _
  rw [s.compatible hp hx, s.primitive hm hl hz hp]
  exact (s.cap_mul hz hp huz hu ((δ X).app x)).trans
    (congrArg (· + (-1 : 𝕜) ^ m • s.raise z (s.lower u x)) (s.second_com hx))

end Split

end TopologyByExample.CWComplexes.Hopf

end
end _Consolidated_012

-- Source: TopologyByExample.Theorems.CWCoverEulerTransfer
section _Consolidated_013

/-!
# Transfer for finite coverings by a group action

On a singular simplex downstairs, the transfer sums all lifts, obtained by
translating a single lift. On homology the composite of projection and transfer
is the sum of the actions. When all actions are homotopic to the identity,
this composite acts by the order of the group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Convexity CategoryTheory
open scoped unitInterval

namespace TopologyByExample.CWComplexes.CoverTransfer

universe u

variable {E B G : Type u} [TopologicalSpace E] [TopologicalSpace B] [Group G]
    [MulAction G E] {q : E → B} (hq : IsQuotientCoveringMap q G)

private abbrev S (X : Type u) [TopologicalSpace X] (n : ℕ) :=
  C(StdSimplex ℝ (Fin (n + 1)), X)

private abbrev Cn (X : Type u) [TopologicalSpace X] (n : ℕ) := ConcreteChain ℚ X n


private def π (n : ℕ) (s : S E n) : S B n :=
  (⟨q, hq.isCoveringMap.continuous⟩ : C(E, B)).comp s

private theorem onto (n : ℕ) : Function.Surjective (π hq n) := by
  intro s
  obtain ⟨x, ⟨H⟩⟩ := id_nullhomotopic (StdSimplex ℝ (Fin (n + 1)))
  obtain ⟨y, hy⟩ := hq.surjective (s x)
  let F := s.comp H.symm.toContinuousMap
  let g := ContinuousMap.const (StdSimplex ℝ (Fin (n + 1))) y
  have h0 (a) : F (0, a) = q (g a) := (congrArg s (H.symm.map_zero_left a)).trans hy.symm
  let L := hq.isCoveringMap.liftHomotopy F g h0
  refine ⟨⟨fun a ↦ L (1, a), by fun_prop⟩, ContinuousMap.ext fun a ↦ ?_⟩
  exact (congrFun (hq.isCoveringMap.liftHomotopy_lifts F g h0) (1, a)).trans
    (congrArg s (H.symm.map_one_left a))

variable [ContinuousConstSMul G E]

private theorem orbit (n : ℕ) (a b : S E n) : π hq n a = π hq n b ↔ ∃ g : G, g • b = a := by
  constructor
  · intro h
    let x : StdSimplex ℝ (Fin (n + 1)) := .single 0
    obtain ⟨g, hg⟩ := hq.apply_eq_iff_mem_orbit.mp (DFunLike.congr_fun h x)
    refine ⟨g, DFunLike.coe_injective (hq.isCoveringMap.eq_of_comp_eq
      (g • b).continuous a.continuous (funext fun z ↦ ?_) x hg)⟩
    exact (hq.map_smul g).trans (DFunLike.congr_fun h.symm z)
  · rintro ⟨g, rfl⟩
    exact ContinuousMap.ext fun _ ↦ hq.map_smul g

private def action (g : G) : C(E, E) := ⟨(g • ·), continuous_const_smul g⟩

private def projection : C(E, B) := ⟨q, hq.isCoveringMap.continuous⟩

omit [ContinuousConstSMul G E] in
private theorem project_surj (n : ℕ) :
    Function.Surjective (concreteMapChain ℚ (projection hq) n) := by
  intro z
  refine ⟨z.mapDomain (Function.surjInv (onto hq n)), ?_⟩
  change Finsupp.mapDomain (π hq n) _ = _
  rw [← Finsupp.mapDomain_comp, Function.comp_surjInv, Finsupp.mapDomain_id]

variable [Fintype G]

private def lift (n : ℕ) : Cn B n →ₗ[ℚ] Cn E n :=
  (∑ g : G, concreteMapChain ℚ (action (E := E) g) n).comp
    (Finsupp.lmapDomain ℚ ℚ (Function.surjInv (onto hq n)))

private theorem lift_project (n : ℕ) (z : Cn E n) :
    lift hq n (concreteMapChain ℚ (projection hq) n z) =
      ∑ g : G, concreteMapChain ℚ (action g) n z := by
  refine Finsupp.induction_linear z (by simp) (fun x y hx hy ↦ by
    simp only [map_add, hx, hy, Finset.sum_add_distrib]) fun s r ↦ ?_
  simp only [lift, LinearMap.comp_apply, Finsupp.lmapDomain_apply, concreteMapChain_single,
    Finsupp.mapDomain_single, LinearMap.sum_apply]
  obtain ⟨a, ha⟩ := (orbit hq n _ s).mp (Function.surjInv_eq (onto hq n) (π hq n s))
  change ∑ g : G, Finsupp.single ((action g).comp (Function.surjInv (onto hq n)
    (π hq n s))) r = _
  rw [← ha]
  refine Eq.trans ?_ (Equiv.sum_comp (Equiv.mulRight a)
    (fun g ↦ Finsupp.single ((action g).comp s) r))
  refine Finset.sum_congr rfl fun g _ ↦ ?_
  have he : (action g).comp (a • s) = (action (g * a)).comp s :=
    ContinuousMap.ext fun t ↦ (mul_smul g a (s t)).symm
  rw [he]
  rfl

private def transfer : concreteSingularChainComplex ℚ B ⟶ concreteSingularChainComplex ℚ E where
  f n := ModuleCat.ofHom (lift hq n)
  comm' i j hij := by
    change j + 1 = i at hij
    subst i
    rw [concreteSingularChainComplex_d_succ, concreteSingularChainComplex_d_succ]
    apply ModuleCat.hom_ext
    change (concreteBoundary ℚ E j).comp (lift hq (j+1)) =
      (lift hq j).comp (concreteBoundary ℚ B j)
    apply LinearMap.ext
    intro z
    obtain ⟨x, rfl⟩ := project_surj hq (j+1) z
    have d (f : C(E, B)) := LinearMap.congr_fun (concreteBoundary_comp_mapChain ℚ f j) x
    simp only [LinearMap.comp_apply] at d ⊢
    rw [lift_project, map_sum, d, lift_project]
    exact Finset.sum_congr rfl fun g _ ↦
      LinearMap.congr_fun (concreteBoundary_comp_mapChain ℚ (action g) j) x

private theorem project_transfer :
    concreteSingularChainMap ℚ (projection hq) ≫ transfer hq =
      ∑ g : G, concreteSingularChainMap ℚ (action (E := E) g) := by
  ext n : 2
  have he := (HomologicalComplex.eval (ModuleCat.{u} ℚ) (ComplexShape.down ℕ) n).map_sum
    (fun g : G ↦ concreteSingularChainMap ℚ (action (E := E) g)) Finset.univ
  rw [show (∑ g : G, concreteSingularChainMap ℚ (action (E := E) g)).f n =
    ∑ g : G, (concreteSingularChainMap ℚ (action (E := E) g)).f n from he]
  rw [ModuleCat.hom_sum]
  apply LinearMap.ext
  intro z
  rw [LinearMap.sum_apply]
  exact lift_project hq n z

private theorem action_homology (f : C(E, E)) (hf : f.Homotopic (ContinuousMap.id E)) (n : ℕ) :
    HomologicalComplex.homologyMap (concreteSingularChainMap ℚ f) n = 𝟙 _ := by
  rw [← cancel_epi (singularHomologyIsoConcrete ℚ E n).hom,
    ← singularHomologyIsoConcrete_naturality]
  change singularHomologyMap ℚ f n ≫ _ = _
  rw [singularHomologyMap_congr_homotopic ℚ hf n, singularHomologyMap_id,
    Category.id_comp, Category.comp_id]

omit [Fintype G] in
include hq in
/-- A path-connected finite regular cover of a rationally acyclic space is rationally
acyclic if every deck translation is homotopic to the identity. -/
theorem acyclic [Finite G] [PathConnectedSpace E] [hB : RationallyAcyclicSpace B]
    (hh : ∀ g : G, (⟨(g • ·), continuous_const_smul g⟩ : C(E, E)).Homotopic
      (ContinuousMap.id E)) : RationallyAcyclicSpace E := by
  let := Fintype.ofFinite G
  refine ⟨inferInstance, fun n hn ↦ ?_⟩
  let H := HomologicalComplex.homologyFunctor (ModuleCat.{u} ℚ) (ComplexShape.down ℕ) n
  have h₀ := hB.vanish n hn
  have : Subsingleton (H.obj (concreteSingularChainComplex ℚ B)) :=
    (singularHomologyIsoConcrete ℚ B n).toLinearEquiv.symm.toEquiv.subsingleton
  have hz : H.map (concreteSingularChainMap ℚ (projection hq)) = 0 := by
    ext
    exact Subsingleton.elim _ _
  have he : (0 : H.obj (concreteSingularChainComplex ℚ E) ⟶ _) =
      Fintype.card G • 𝟙 (H.obj (concreteSingularChainComplex ℚ E)) := by
    have h (g : G) : H.map (concreteSingularChainMap ℚ (action (E := E) g)) = 𝟙 _ :=
      action_homology _ (hh g) n
    have e := congrArg H.map (project_transfer hq)
    rw [H.map_comp, hz, Limits.zero_comp, H.map_sum] at e
    simpa only [h, Finset.sum_const, Finset.card_univ] using e
  have : Subsingleton (H.obj (concreteSingularChainComplex ℚ E)) := by
    refine ⟨fun x y ↦ ?_⟩
    have ha (a : H.obj (concreteSingularChainComplex ℚ E)) : 0 = Fintype.card G • a := by
      simpa using congrArg (fun f : H.obj (concreteSingularChainComplex ℚ E) ⟶
        H.obj (concreteSingularChainComplex ℚ E) ↦ f a) he
    have h := (ha x).symm.trans (ha y)
    have hr : (Fintype.card G : ℚ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
    apply smul_right_injective _ hr
    simpa only [Nat.cast_smul_eq_nsmul] using h
  have : Subsingleton ((concreteSingularChainComplex ℚ E).homology n) := this
  exact (singularHomologyIsoConcrete ℚ E n).toLinearEquiv.toEquiv.subsingleton

end TopologyByExample.CWComplexes.CoverTransfer

end
end _Consolidated_013

-- Source: TopologyByExample.Theorems.CWCoverEulerMod
section _Consolidated_014

/-!
# Detecting torsion in homology by reducing modulo primes

If every cycle modulo a prime is a boundary, every integral homology class
in that degree is divisible by the prime. A finite abelian group divisible
by all primes is trivial.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes

open Convexity

variable {X : Type*} [TopologicalSpace X]

private def reduce (p n : ℕ) : ConcreteChain ℤ X n →ₗ[ℤ] ConcreteChain (ZMod p) X n :=
  Finsupp.mapRange.linearMap (Int.castAddHom (ZMod p)).toIntLinearMap

private lemma reduce_single (p n : ℕ) (s : C(StdSimplex ℝ (Fin (n + 1)), X)) (r : ℤ) :
    reduce p n (Finsupp.single s r) = Finsupp.single s (r : ZMod p) := by
  simp only [reduce, Finsupp.mapRange.linearMap_apply, AddMonoidHom.coe_toIntLinearMap,
      Int.coe_castAddHom, Finsupp.mapRange_single]

private lemma reduce_d (p n : ℕ) (c : ConcreteChain ℤ X (n + 1)) :
    concreteBoundary (ZMod p) X n (reduce p (n + 1) c) =
      reduce p n (concreteBoundary ℤ X n c) := by
  refine Finsupp.induction_linear c (by simp) (fun a b ha hb ↦ by simp [ha, hb]) fun s r ↦ ?_
  simp only [reduce_single, concreteBoundary_single, map_sum, map_zsmul]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  simp only [Finsupp.smul_single, smul_eq_mul, zsmul_eq_mul, Int.cast_pow, Int.cast_neg,
    Int.cast_one]

private lemma reduce_onto (p n : ℕ) : Function.Surjective (reduce (X := X) p n) :=
  Finsupp.mapRange_surjective ((↑) : ℤ → ZMod p) (Int.cast_zero) ZMod.intCast_surjective

private lemma reduce_ker (p n : ℕ) (c : ConcreteChain ℤ X n) (hc : reduce p n c = 0) :
    ∃ z, c = p • z := by
  refine ⟨c.mapRange (fun r ↦ r / (p : ℤ)) (Int.zero_ediv _), ?_⟩
  ext s
  have h : (c s : ZMod p) = 0 := DFunLike.congr_fun hc s
  have hd := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp h
  rw [Finsupp.smul_apply, Finsupp.mapRange_apply, nsmul_eq_mul, Int.mul_ediv_cancel' hd]

/-- If homology modulo `p` vanishes, integral homology in the same positive
degree is divisible by `p`. -/
theorem homology_divisible_of_mod_zero (p m : ℕ) (hp : p ≠ 0)
    [Subsingleton (SingularHomology (ZMod p) X (m + 1))] (x : ConcreteHSucc ℤ X m) :
    ∃ y, p • y = x := by
  obtain ⟨⟨z, hz⟩, rfl⟩ := Submodule.Quotient.mk_surjective (concreteBSucc ℤ X m) x
  obtain ⟨w, hw⟩ := concrete_boundary_exists (reduce p (m + 1) z)
    (by rw [reduce_d, LinearMap.mem_ker.mp hz, map_zero])
  obtain ⟨a, rfl⟩ := reduce_onto p _ w
  have hh : reduce p (m + 1) (z - concreteBoundary ℤ X (m + 1) a) = 0 := by
    rw [map_sub, ← reduce_d, hw, sub_self]
  obtain ⟨b, hb⟩ := reduce_ker p _ _ hh
  have hc : concreteBoundary ℤ X m b = 0 := by
    apply nsmul_right_injective hp
    change p • concreteBoundary ℤ X m b = p • (0 : ConcreteChain ℤ X m)
    have hdd : concreteBoundary ℤ X m (concreteBoundary ℤ X (m + 1) a) = 0 :=
      LinearMap.congr_fun (concreteBoundary_comp_concreteBoundary ℤ X m) a
    rw [← map_nsmul, ← hb, map_sub, LinearMap.mem_ker.mp hz, hdd, sub_zero, smul_zero]
  refine ⟨(concreteBSucc ℤ X m).mkQ ⟨b, hc⟩, ?_⟩
  rw [← map_nsmul, Submodule.mkQ_apply, eq_comm, concreteHSucc_mk_eq_iff]
  refine ⟨a, ?_⟩
  change concreteBoundary ℤ X (m + 1) a = z - p • b
  rw [← hb, sub_sub_cancel]

private lemma divisible_zero {A : Type*} [AddCommGroup A] [Finite A]
    (h : ∀ p : ℕ, p.Prime → ∀ x : A, ∃ y, p • y = x) : Subsingleton A := by
  have hd : ∀ n : ℕ, n ≠ 0 → ∀ x : A, ∃ y, n • y = x := by
    refine Nat.recOnMul (fun hn ↦ (hn rfl).elim) (fun _ x ↦ ⟨x, one_smul _ _⟩)
      (fun p hp _ ↦ h p hp) ?_
    intro a b ha hb hn x
    obtain ⟨y, rfl⟩ := ha (left_ne_zero_of_mul hn) x
    obtain ⟨z, rfl⟩ := hb (right_ne_zero_of_mul hn) y
    exact ⟨z, mul_smul a b z⟩
  have h0 (x : A) : x = 0 := by
    obtain ⟨y, rfl⟩ := hd (Nat.card A) Nat.card_pos.ne' x
    exact card_nsmul_eq_zero'
  exact ⟨fun x y ↦ (h0 x).trans (h0 y).symm⟩

/-- For spaces with finitely generated homology, rational acyclicity together
with vanishing positive homology over all prime fields implies integral acyclicity. -/
theorem rationallyAcyclic_acyclic_of_mod_primes [h : RationallyAcyclicSpace X]
    [FinitelyGeneratedHomologySpace X]
    (hz : ∀ (p : ℕ) [Fact p.Prime] (m : ℕ), Subsingleton (SingularHomology (ZMod p) X (m + 1))) :
    AcyclicSpace X := by
  refine ⟨h.pathConnected, fun n hn ↦ ?_⟩
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  have := rationallyAcyclic_finite_homology (X := X) m
  let e := singularHomologySuccEquivConcrete ℤ X m
  have : Finite (ConcreteHSucc ℤ X m) := Finite.of_equiv _ e.toEquiv
  have : Subsingleton (ConcreteHSucc ℤ X m) := by
    apply divisible_zero
    intro p hp
    have : Fact p.Prime := ⟨hp⟩
    have := hz p m
    exact homology_divisible_of_mod_zero p m hp.ne_zero
  exact e.toEquiv.subsingleton

end TopologyByExample.CWComplexes

end
end _Consolidated_014

-- Source: TopologyByExample.Theorems.CWCoverEulerHSpace
section _Consolidated_015

/-!
# A rationally acyclic compact CW H-space is simply connected

Lift a family of left multiplications along a path joining two points over the
unit. The unit homotopies identify the endpoints of the lifted family up to
homotopy with the identity and a deck transformation. The transfer and Euler
characteristic then force a finite universal covering to have one sheet.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped HSpaces unitInterval

namespace TopologyByExample.CWComplexes

universe u

variable {E X : Type u} [TopologicalSpace E] [TopologicalSpace X] {q : E → X}

private lemma lift_unit (hp : IsCoveringMap q) {x : X} {f : C(X, X)}
    (H : f.HomotopyRel (ContinuousMap.id X) {x}) :
    ∃ A : C(E, E), A.Homotopic (ContinuousMap.id E) ∧
      (∀ y, q (A y) = f (q y)) ∧ ∀ y, q y = x → A y = y := by
  let F : C(I × E, X) := ⟨fun p ↦ H.symm (p.1, q p.2),
    H.symm.continuous.comp (continuous_fst.prodMk (hp.continuous.comp continuous_snd))⟩
  have h0 (y : E) : F (0, y) = q (ContinuousMap.id E y) :=
    H.symm.toHomotopy.map_zero_left _
  let L := hp.liftHomotopy F (ContinuousMap.id E) h0
  have hl (t : I) (y : E) : q (L (t, y)) = H.symm (t, q y) :=
    congrFun (hp.liftHomotopy_lifts F _ h0) (t, y)
  refine ⟨⟨fun y ↦ L (1, y), by fun_prop⟩, ContinuousMap.Homotopic.symm ⟨{
    toContinuousMap := L
    map_zero_left := hp.liftHomotopy_zero F _ h0
    map_one_left := fun _ ↦ rfl }⟩,
    fun y ↦ (hl 1 y).trans (H.symm.toHomotopy.map_one_left _), fun y hy ↦ ?_⟩
  have hh : (fun t : I ↦ L (t, y)) = fun _ ↦ y := by
    refine hp.eq_of_comp_eq (by fun_prop) continuous_const (funext fun t ↦ ?_) 0
      (hp.liftHomotopy_zero F _ h0 y)
    exact (hl t y).trans (H.symm.eq_fst t hy)
  exact congrFun hh 1

/-- A deck transformation of a path-connected covering of an H-space is
homotopic to the identity. -/
theorem hSpace_deck_homotopic [HSpace X] [PathConnectedSpace E] (hp : IsCoveringMap q)
    (a : E) (ha : q a = HSpace.e) (d : C(E, E)) (hd : ∀ y, q (d y) = q y) :
    d.Homotopic (ContinuousMap.id E) := by
  obtain ⟨A, hA, hqA, hfixA⟩ := lift_unit hp HSpace.eHmul
  obtain ⟨D, _, hqD, hfixD⟩ := lift_unit hp HSpace.hmulE
  let γ := PathConnectedSpace.somePath a (d a)
  let F : C(I × E, X) := ⟨fun p ↦ q (γ p.1) ⋀ q p.2,
    HSpace.hmul.continuous.comp ((hp.continuous.comp (γ.continuous.comp continuous_fst)).prodMk
      (hp.continuous.comp continuous_snd))⟩
  have h0 (y : E) : F (0, y) = q (A y) := by
    change (q (γ 0) ⋀ q y) = _
    rw [γ.source, ha, hqA]
    rfl
  let L := hp.liftHomotopy F A h0
  have hl (t : I) (y : E) : q (L (t, y)) = q (γ t) ⋀ q y :=
    congrFun (hp.liftHomotopy_lifts F _ h0) (t, y)
  have he : (fun t : I ↦ L (t, a)) = fun t ↦ D (γ t) := by
    refine hp.eq_of_comp_eq (by fun_prop) (by fun_prop) (funext fun t ↦ ?_) 0 ?_
    · simp only [Function.comp_apply, hl, ha, hqD]
      rfl
    · rw [γ.source]
      exact (hp.liftHomotopy_zero F _ h0 a).trans ((hfixA a ha).trans (hfixD a ha).symm)
  have hend : (fun y ↦ L (1, y)) = d.comp A := by
    refine hp.eq_of_comp_eq (by fun_prop) (d.comp A).continuous (funext fun y ↦ ?_) a ?_
    · simp only [Function.comp_apply, hl, γ.target, ContinuousMap.comp_apply, hd, ha, hqA]
      rfl
    · rw [congrFun he 1, γ.target, hfixD (d a) ((hd a).trans ha), ContinuousMap.comp_apply,
        hfixA a ha]
  have hh : A.Homotopic (d.comp A) := ⟨{
    toContinuousMap := L
    map_zero_left := hp.liftHomotopy_zero F _ h0
    map_one_left := congrFun hend }⟩
  exact (ContinuousMap.Homotopic.comp (.refl d) hA.symm).trans (hh.symm.trans hA)

/-- Every path-connected finite regular cover of a compact rationally acyclic
CW H-space has trivial deck group. -/
theorem hSpace_cover_subsingleton [HSpace X] [CWComplexSpace X] [CompactSpace X]
    [RationallyAcyclicSpace X] [PathConnectedSpace E] {G : Type u} [Group G] [Finite G]
    [MulAction G E] (hq : IsQuotientCoveringMap q G) : Subsingleton G := by
  classical
  let := Fintype.ofFinite G
  have := hq.toContinuousConstSMul
  obtain ⟨a, ha⟩ := hq.surjective HSpace.e
  have : RationallyAcyclicSpace E := CoverTransfer.acyclic hq fun g ↦
    hSpace_deck_homotopic hq.isCoveringMap a ha _ (fun _ ↦ hq.map_smul g)
  have he : Fintype.card G = 1 := by
    apply covering_acyclic_card_one hq.isCoveringMap
    intro x
    obtain ⟨y, hy⟩ := hq.surjective x
    exact ⟨(hq.fiberEquivGroup ⟨y, hy⟩).trans (Fintype.equivFin G)⟩
  exact Fintype.card_le_one_iff_subsingleton.mp he.le

/-- A rationally acyclic compact CW complex admitting an H-space structure
is simply connected. -/
theorem cw_rationallyAcyclic_hSpace_simplyConnected [CWComplexSpace X] [CompactSpace X]
    [h : RationallyAcyclicSpace X] [hH : AdmitsHSpaceStructure X] : SimplyConnectedSpace X := by
  have := h.pathConnected
  have := cw_locallyPathConnected (X := X)
  have := cw_compact_finitelyGeneratedHomology (X := X)
  have := pathConnected_admitsHSpaceStructure_abelianFundamentalGroup (X := X)
  have hf := rationallyAcyclic_fgHomology_abelian_finiteFundamentalGroup (X := X)
  obtain ⟨hs⟩ := hH.out
  rw [simply_connected_iff_loops_nullhomotopic]
  refine ⟨inferInstance, fun x γ ↦ ?_⟩
  have := hf.out x
  have : Finite (FundamentalGroup X x)ᵐᵒᵖ := Finite.of_equiv _ MulOpposite.opEquiv
  have := hSpace_cover_subsingleton
    (PathCover.quotientCover (x := x) cw_compact_semilocallySimple)
  have : Subsingleton (FundamentalGroup X x) := MulOpposite.opEquiv.subsingleton
  have he : (.of ⟦γ⟧ : FundamentalGroup X x) = (1 : FundamentalGroup X x) := Subsingleton.elim _ _
  exact Quotient.exact (congrArg CategoryTheory.End.asHom he)

end TopologyByExample.CWComplexes

end
end _Consolidated_015

-- Source: TopologyByExample.Theorems.CWHopf
section _Consolidated_016

/-!
# The Euler characteristic of a compact connected H-space

In the first nonzero positive degree, multiplication by a class and cap product
by a dual class have graded commutator equal to the identity. The alternating
trace of a graded commutator vanishes. This argument needs no associativity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

/-- **Acyclic simply connected spaces are aspherical**, a consequence of the Hurewicz theorem
(`TopologyByExample.hurewiczAcyclic`), stated with instance hypotheses. -/
theorem asphericalSpace_of_acyclic_simplyConnected {X : Type*} [TopologicalSpace X]
    [AcyclicSpace X] [SimplyConnectedSpace X] : AsphericalSpace X :=
  hurewiczAcyclic X ‹_› ‹_›

end TopologyByExample

namespace TopologyByExample.CWComplexes

open Hopf

variable {X : Type*} [TopologicalSpace X] [CWComplexSpace X] [CompactSpace X]
    [PreconnectedSpace X] [AdmitsHSpaceStructure X]

omit [CompactSpace X] in
private theorem euler_cast (K : Type) [Field K] {z : ℤ} (hz : HasEulerOver K X z)
    (h : ∃ n, 0 < n ∧ ¬Subsingleton (SingularHomology K X n)) : (z : K) = 0 := by
  let : Coefficients := ⟨K, inferInstance⟩
  obtain ⟨hX⟩ := AdmitsHSpaceStructure.out (X := X)
  let : HSpace X := hX
  have : Nonempty X := ⟨HSpace.e⟩
  have : PathConnectedSpace X := cw_connected_nonempty_pathConnected
  obtain ⟨s⟩ := exists_split X
  have heuler := hz
  obtain ⟨m, hm, hl, z, hz, hp, u, huz, hu⟩ := s.detect h
  refine s.euler ⟨m, hm, s.raise z, s.lower u, fun _ x hx _ ↦ ?_, fun _ x hx _ ↦ ?_,
    s.commutator hm hl hz hp huz hu⟩ heuler
  · exact ⟨s.raise_mem hz hx, s.raise_fixed _ _⟩
  · obtain ⟨hd, hv⟩ := s.lower_mem hu hx
    exact ⟨hd, s.lower_fixed _ _, hv⟩

/-- The rational Euler characteristic vanishes in the presence of positive
rational homology. -/
theorem cw_compact_connected_hSpace_not_rationallyAcyclic_eulerZero
    (h : ¬RationallyAcyclicSpace X) : EulerCharacteristicZeroSpace X := by
  obtain ⟨hX⟩ := AdmitsHSpaceStructure.out (X := X)
  let : HSpace X := hX
  have : Nonempty X := ⟨HSpace.e⟩
  have : PathConnectedSpace X := cw_connected_nonempty_pathConnected
  obtain ⟨z, he⟩ := cw_compact_hasEuler_all X
  have hz := he ℚ
  have hzero : (z : ℚ) = 0 := by
    apply euler_cast ℚ hz
    by_contra! hn
    exact h ⟨inferInstance, hn⟩
  have h0 : z = 0 := by exact_mod_cast hzero
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.1 (hz.value.and hz.bounded)
  exact ⟨N + 1, fun n hn ↦ (hN n (by omega)).2, hz.finite, (hN N le_rfl).1.trans h0⟩

/-- If rational homology is trivial in positive degrees, then so is homology
over every prime field. This rules out torsion in integral homology. -/
theorem cw_compact_hSpace_rationallyAcyclic_contractible [h : RationallyAcyclicSpace X] :
    ContractibleSpace X := by
  have := cw_compact_finitelyGeneratedHomology (X := X)
  have := cw_rationallyAcyclic_hSpace_simplyConnected (X := X)
  have ha : AcyclicSpace X := by
    apply rationallyAcyclic_acyclic_of_mod_primes
    intro p hp m
    by_contra hn
    obtain ⟨z, he⟩ := cw_compact_hasEuler_all X
    have h1 := (he ℚ).unique HasEulerOver.of_acyclic
    have h0 := euler_cast (ZMod p) (he (ZMod p)) ⟨m + 1, Nat.succ_pos m, hn⟩
    simp only [h1, Int.cast_one, one_ne_zero] at h0
  have : AsphericalSpace X := asphericalSpace_of_acyclic_simplyConnected
  exact cw_simplyConnected_aspherical_contractible

/-- A noncontractible compact connected CW H-space has Euler characteristic zero. -/
theorem cw_compact_connected_hSpace_not_contractible_eulerZero
    (h : ¬ContractibleSpace X) : EulerCharacteristicZeroSpace X :=
  cw_compact_connected_hSpace_not_rationallyAcyclic_eulerZero
    fun _ ↦ h cw_compact_hSpace_rationallyAcyclic_contractible

end TopologyByExample.CWComplexes

end
end _Consolidated_016
