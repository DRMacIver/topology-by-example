/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.PresentedGroup
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.LinearAlgebra.Finsupp.LinearCombination

/-!
# The integral and linear Fox derivatives of a presentation

The differential of a relator is a finitely supported vector over the group ring. We
obtain it from the affine action of the free group and prove exactness at the edges
without restrictions on the presentation or the commutative coefficient ring.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function MonoidAlgebra

namespace TopologyByExample.PresentationHomology

universe u v w

variable {I : Type u} {J : Type v} {G : Type w} [Group G]

/-- The evaluation map presents the group, with the indicated indexed family of
relations. Indexing is relevant to second homology even for a redundant presentation. -/
structure Presents (a : I → G) (r : J → FreeGroup I) : Prop where
  /-- The specified elements generate. -/
  onto : Surjective (FreeGroup.lift a)
  /-- The specified relations suffice. -/
  exact : ∀ x, FreeGroup.lift a x = 1 ↔ x ∈ Subgroup.normalClosure (range r)

variable (k : Type*) [CommRing k]
variable {a : I → G} {r : J → FreeGroup I}

/-- Each defining word evaluates to the identity. -/
theorem Presents.rel (h : Presents a r) (j : J) : FreeGroup.lift a (r j) = 1 :=
  (h.exact _).2 (Subgroup.subset_normalClosure (mem_range_self _))

/-- An identification with a presented group supplies generating elements and relations. -/
theorem presents_of_mulEquiv (r : J → FreeGroup I) (e : PresentedGroup (range r) ≃* G) :
    Presents (fun i ↦ e (PresentedGroup.of i)) r := by
  have he : FreeGroup.lift (fun i ↦ e (PresentedGroup.of i)) =
      e.toMonoidHom.comp (PresentedGroup.mk (range r)) := by
    ext i
    rw [FreeGroup.lift_apply_of]
    rfl
  constructor
  · rw [he]
    exact e.surjective.comp (PresentedGroup.mk_surjective _)
  · intro x
    rw [he, MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom, map_eq_one_iff e e.injective]
    exact PresentedGroup.mk_eq_one_iff

/-- The tautological presentation. -/
theorem presents_of (r : J → FreeGroup I) :
    Presents (PresentedGroup.of (rels := range r)) r :=
  presents_of_mulEquiv r (.refl _)

variable (a r)

/-- Affine permutation attached to a generator. -/
def affine (i : I) : Equiv.Perm (I →₀ k[G]) where
  toFun v := Finsupp.single i 1 + of k G (a i) • v
  invFun v := of k G (a i)⁻¹ • (v - Finsupp.single i 1)
  left_inv v := by
    dsimp only
    rw [add_sub_cancel_left, smul_smul, ← map_mul, inv_mul_cancel, map_one, one_smul]
  right_inv v := by
    dsimp only
    rw [smul_smul, ← map_mul, mul_inv_cancel, map_one, one_smul, ← add_sub_assoc,
      add_sub_cancel_left]

/-- The Fox derivative of a word, with coefficients evaluated in the group ring. -/
def deriv (x : FreeGroup I) : I →₀ k[G] := FreeGroup.lift (affine k a) x 0

@[simp] theorem deriv_one : deriv k a 1 = 0 := by
  rw [deriv, map_one]
  rfl

@[simp] theorem deriv_of (i : I) : deriv k a (FreeGroup.of i) = Finsupp.single i 1 := by
  rw [deriv, FreeGroup.lift_apply_of]
  change _ + _ • (0 : I →₀ k[G]) = _
  rw [smul_zero, add_zero]

private theorem affine_apply (x : FreeGroup I) (v : I →₀ k[G]) :
    FreeGroup.lift (affine k a) x v = deriv k a x + of k G (FreeGroup.lift a x) • v := by
  induction x generalizing v with
  | one => rw [map_one, map_one, deriv_one, map_one, one_smul, zero_add]; rfl
  | of i => rw [FreeGroup.lift_apply_of, deriv_of, FreeGroup.lift_apply_of]; rfl
  | inv_of i _ =>
    unfold deriv
    rw [map_inv, map_inv, FreeGroup.lift_apply_of, FreeGroup.lift_apply_of]
    change of k G (a i)⁻¹ • (v - Finsupp.single i 1) =
      of k G (a i)⁻¹ • (0 - Finsupp.single i 1) + _
    rw [← smul_add, sub_add_eq_add_sub, zero_add]
  | mul x y hx hy =>
    unfold deriv at *
    rw [map_mul, map_mul, map_mul, Equiv.Perm.mul_apply, Equiv.Perm.mul_apply,
      hx, hy, hx (FreeGroup.lift (affine k a) y 0), smul_add, add_assoc, smul_smul]

/-- Product rule for words. -/
theorem deriv_mul (x y : FreeGroup I) : deriv k a (x * y) =
    deriv k a x + of k G (FreeGroup.lift a x) • deriv k a y := by
  rw [deriv, map_mul, Equiv.Perm.mul_apply, affine_apply]
  rfl

/-- Reversing a path reverses its sign and changes its initial point. -/
theorem deriv_inv (x : FreeGroup I) : deriv k a x⁻¹ =
    -(of k G (FreeGroup.lift a x)⁻¹ • deriv k a x) := by
  have h := deriv_mul k a x⁻¹ x
  rw [inv_mul_cancel, deriv_one, map_inv] at h
  exact eq_neg_of_add_eq_zero_left h.symm

/-- Edges go from the identity to the specified generators. -/
def edge : (I →₀ k[G]) →ₗ[k[G]] k[G] :=
  Finsupp.linearCombination _ fun i ↦ of k G (a i) - 1

@[simp] theorem edge_single (i : I) (x : k[G]) :
    edge k a (Finsupp.single i x) = x * (of k G (a i) - 1) :=
  Finsupp.linearCombination_single ..

/-- Each relator is attached by its derivative. -/
def boundary : (J →₀ k[G]) →ₗ[k[G]] (I →₀ k[G]) :=
  Finsupp.linearCombination _ fun j ↦ deriv k a (r j)

@[simp] theorem boundary_single (j : J) (x : k[G]) :
    boundary k a r (Finsupp.single j x) = x • deriv k a (r j) :=
  Finsupp.linearCombination_single ..

/-- The boundary of an edge path is the difference of its endpoints. -/
theorem edge_deriv (x : FreeGroup I) : edge k a (deriv k a x) =
    of k G (FreeGroup.lift a x) - 1 := by
  induction x with
  | one => rw [deriv_one, map_zero, map_one, map_one, sub_self]
  | of i => simp
  | inv_of i hi =>
    rw [deriv_inv, map_neg, map_smul, hi, smul_eq_mul, mul_sub, ← map_mul, inv_mul_cancel,
      map_one, mul_one, neg_sub, map_inv (FreeGroup.lift a)]
  | mul x y hx hy =>
    rw [deriv_mul, map_add, map_smul, hx, hy, smul_eq_mul, mul_sub, mul_one, ← map_mul,
      map_mul (FreeGroup.lift a), sub_add_sub_cancel']

variable {a r}

/-- The second and first differentials compose to zero. -/
theorem Presents.edge_boundary (h : Presents a r) (v : J →₀ k[G]) :
    edge k a (boundary k a r v) = 0 := by
  induction v using Finsupp.induction_linear with
  | zero => simp
  | add _ _ hv hw => rw [map_add, map_add, hv, hw, zero_add]
  | single j y => rw [boundary_single, map_smul, edge_deriv, h.rel, map_one, sub_self, smul_zero]

/-- The derivative of any conjugate of a defining relation is a translate of its column. -/
theorem deriv_conj {x : FreeGroup I} (hx : FreeGroup.lift a x = 1) (y : FreeGroup I) :
    deriv k a (y * x * y⁻¹) = of k G (FreeGroup.lift a y) • deriv k a x := by
  rw [deriv_mul, deriv_mul, map_mul, hx, mul_one, deriv_inv, smul_neg, smul_smul,
    ← map_mul, mul_inv_cancel, map_one, one_smul, ← sub_eq_add_neg, add_sub_cancel_left]

/-- A closed word bounds a finite collection of translated relators. -/
theorem Presents.deriv_mem (h : Presents a r) {x : FreeGroup I} (hx : FreeGroup.lift a x = 1) :
    deriv k a x ∈ (boundary k a r).range := by
  refine Subgroup.closure_induction (fun y hy ↦ ?_) ?_ (fun x y _ _ hx hy ↦ ?_)
    (fun x _ hx ↦ ?_) ((h.exact _).1 hx)
  · obtain ⟨_, ⟨j, rfl⟩, hj⟩ := Group.mem_conjugatesOfSet_iff.mp hy
    obtain ⟨w, rfl⟩ := isConj_iff.mp hj
    rw [deriv_conj k (h.rel j)]
    exact ⟨Finsupp.single j _, boundary_single ..⟩
  · rw [deriv_one]
    exact zero_mem _
  · rw [deriv_mul]
    exact Submodule.add_mem _ hx (Submodule.smul_mem _ _ hy)
  · rw [deriv_inv]
    exact Submodule.neg_mem _ (Submodule.smul_mem _ _ hx)

/-- Paths to the same vertex differ by a sum of lifted relations. -/
theorem Presents.deriv_sub (h : Presents a r) {x y : FreeGroup I}
    (he : FreeGroup.lift a x = FreeGroup.lift a y) :
    deriv k a x - deriv k a y ∈ (boundary k a r).range := by
  have hxy : FreeGroup.lift a (x * y⁻¹) = 1 := by rw [map_mul, he, map_inv, mul_inv_cancel]
  have hm := h.deriv_mem k hxy
  rwa [deriv_mul, deriv_inv, he, smul_neg, smul_smul, ← map_mul, mul_inv_cancel, map_one,
    one_smul, ← sub_eq_add_neg] at hm

/-- Linear extension from group elements. -/
def extend {M : Type*} [AddCommGroup M] [Module k M] (f : G → M) : k[G] →ₗ[k] M :=
  Finsupp.linearCombination k f ∘ₗ (coeffLinearEquiv k).toLinearMap

omit [Group G] in
@[simp] theorem extend_single {M : Type*} [AddCommGroup M] [Module k M] (f : G → M)
    (g : G) (c : k) : extend k f (single g c) = c • f g :=
  Finsupp.linearCombination_single ..

theorem extend_of {M : Type*} [AddCommGroup M] [Module k M] (f : G → M)
    (g : G) : extend k f (of k G g) = f g := by
  rw [of_apply, extend_single, one_smul]

/-- Augmentation of a group ring. -/
def aug : k[G] →ₐ[k] k := MonoidAlgebra.lift k k G 1

@[simp] theorem aug_single (g : G) (c : k) : aug k (single g c) = c := by
  rw [aug, lift_single, MonoidHom.one_apply, smul_eq_mul, mul_one]

theorem aug_of (g : G) : aug k (of k G g) = 1 := aug_single ..

/-- Zero-dimensional exactness of the presentation complex. -/
theorem Presents.edge_exact (h : Presents a r) (v : k[G]) :
    aug k v = 0 ↔ v ∈ (edge k a).range := by
  constructor
  · intro hv
    suffices v - aug k v • (1 : k[G]) ∈ (edge k a).range by
      rwa [hv, zero_smul, sub_zero] at this
    clear hv
    induction v using MonoidAlgebra.induction_linear with
    | zero => simp
    | add v w hv hw =>
      rw [map_add, add_smul, add_sub_add_comm]
      exact Submodule.add_mem _ hv hw
    | single g c =>
      obtain ⟨x, rfl⟩ := h.onto g
      refine ⟨single (1 : G) c • deriv k a x, ?_⟩
      rw [map_smul, edge_deriv, smul_eq_mul, mul_sub, mul_one, of_apply,
        single_mul_single, one_mul, mul_one, aug_single, one_def, smul_single, smul_eq_mul, mul_one]
  · rintro ⟨w, rfl⟩
    induction w using Finsupp.induction_linear with
    | zero => simp
    | add _ _ hv hw => rw [map_add, map_add, hv, hw, zero_add]
    | single _ _ => rw [edge_single, map_mul, map_sub, aug_of, map_one, sub_self, mul_zero]

/-- A cycle in the Cayley graph bounds a finite sum of lifted relations. -/
theorem Presents.exact_one (h : Presents a r) (v : I →₀ k[G]) :
    edge k a v = 0 ↔ v ∈ (boundary k a r).range := by
  refine ⟨fun hv ↦ ?_, by rintro ⟨w, rfl⟩; exact h.edge_boundary k w⟩
  choose s hs using h.onto
  let Q := extend k fun g ↦ deriv k a (s g)
  suffices Q (edge k a v) - v ∈ (boundary k a r).range by
    rwa [hv, map_zero, zero_sub, neg_mem_iff] at this
  clear hv
  induction v using Finsupp.induction_linear with
  | zero => simp
  | add v w hv hw =>
    rw [map_add, map_add, add_sub_add_comm]
    exact Submodule.add_mem _ hv hw
  | single i y =>
    induction y using MonoidAlgebra.induction_linear with
    | zero => simp
    | add v w hv hw =>
      rw [Finsupp.single_add, map_add, map_add, add_sub_add_comm]
      exact Submodule.add_mem _ hv hw
    | single g c =>
      have hq := h.deriv_sub k (x := s (g * a i)) (y := s g * FreeGroup.of i)
        (by rw [hs, map_mul, hs, FreeGroup.lift_apply_of])
      rw [deriv_mul, hs, deriv_of, Finsupp.smul_single, smul_eq_mul, mul_one, ← sub_sub] at hq
      rw [edge_single, mul_sub, mul_one, of_apply, single_mul_single, mul_one,
        map_sub]
      unfold Q
      rw [extend_single, extend_single]
      have hm := Submodule.smul_mem (boundary k a r).range (single 1 c) hq
      rw [smul_sub, smul_sub, Finsupp.smul_single, smul_eq_mul, of_apply, single_mul_single,
        one_mul, mul_one] at hm
      rwa [show single (1 : G) c = c • (1 : k[G]) by rw [one_def, smul_single', mul_one],
        smul_assoc, one_smul, smul_assoc, one_smul] at hm

end TopologyByExample.PresentationHomology
