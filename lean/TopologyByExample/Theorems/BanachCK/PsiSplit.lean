/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Psi
public import TopologyByExample.Theorems.BanachCK.Pullback

/-!
# Splittings for the one-point compactification of a Ψ-space

Subtracting the value at infinity gives the usual decomposition of
`C(OnePoint X, ℝ)`. For a Ψ-space, the kernel of the branch coordinates
on `C₀` is isometric to `c₀`. A single infinite branch gives a complemented
copy of `c₀` by subtracting the branch value.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology OnePoint
open scoped ZeroAtInfty

namespace TopologyByExample

namespace BanachCK

variable {X : Type*} [TopologicalSpace X] [T2Space X]

/-- Subtract the value at infinity of a continuous function. -/
def removeConstant (f : C(OnePoint X, ℝ)) : C₀(X, ℝ) where
  toFun x := f x - f ∞
  continuous_toFun := (f.continuous.comp OnePoint.continuous_coe).sub continuous_const
  zero_at_infty' := by
    have h := ((OnePoint.continuous_iff f).mp f.continuous).1.sub_const (f ∞)
    rwa [coclosedCompact_eq_cocompact, sub_self] at h

/-- Extend a function vanishing at infinity and add a constant. -/
def addConstant (c : ℝ) (g : C₀(X, ℝ)) : C(OnePoint X, ℝ) :=
  OnePoint.continuousMapMk ⟨fun x ↦ c + g x, continuous_const.add (map_continuous g)⟩ c
    (by
      have h := (zero_at_infty g).const_add c
      rw [add_zero] at h
      rw [coclosedCompact_eq_cocompact]
      exact h)

/-- The linear decomposition into the constant term and a function vanishing at infinity. -/
def onePointLinearEquiv : C(OnePoint X, ℝ) ≃ₗ[ℝ] ℝ × C₀(X, ℝ) where
  toFun f := (f ∞, removeConstant f)
  invFun p := addConstant p.1 p.2
  map_add' f g := by
    refine Prod.ext rfl (ZeroAtInftyContinuousMap.ext fun x ↦ ?_)
    change f x + g x - (f ∞ + g ∞) = (f x - f ∞) + (g x - g ∞)
    abel
  map_smul' c f := by
    refine Prod.ext rfl (ZeroAtInftyContinuousMap.ext fun x ↦ ?_)
    exact (mul_sub c (f x) (f ∞)).symm
  left_inv f := by
    apply ContinuousMap.ext
    intro x
    induction x using OnePoint.rec with
    | infty => rfl
    | coe x =>
      change f ∞ + (f x - f ∞) = f x
      rw [← add_sub_assoc, add_sub_cancel_left]
  right_inv p := Prod.ext rfl (ZeroAtInftyContinuousMap.ext fun x ↦
    add_sub_cancel_left p.1 (p.2 x))

/-- Continuous functions on the one-point compactification split off their
value at infinity. -/
def onePointEquiv : C(OnePoint X, ℝ) ≃L[ℝ] ℝ × C₀(X, ℝ) :=
  onePointLinearEquiv.toContinuousLinearEquivOfBounds 2 2
    (fun f ↦ by
      change ‖(f ∞, removeConstant f)‖ ≤ _
      rw [Prod.norm_def, two_mul]
      refine max_le ((f.norm_coe_le_norm ∞).trans (le_add_of_nonneg_right (norm_nonneg _)))
        ((C0.norm_le (by positivity)).mpr fun x ↦ ?_)
      exact (norm_sub_le (f x) (f ∞)).trans (add_le_add
        (f.norm_coe_le_norm x) (f.norm_coe_le_norm ∞)))
    (fun p ↦ by
      change ‖addConstant p.1 p.2‖ ≤ _
      rw [two_mul]
      refine (ContinuousMap.norm_le _ (by positivity)).mpr fun x ↦ ?_
      induction x using OnePoint.rec with
      | infty => exact (norm_fst_le p).trans (le_add_of_nonneg_right (norm_nonneg _))
      | coe x =>
        exact (norm_add_le p.1 (p.2 x)).trans (add_le_add (norm_fst_le p)
          ((C0.norm_apply_le _ _).trans (norm_snd_le p))))

/-- The first component is the value at infinity. -/
@[simp]
theorem onePointEquiv_fst (f : C(OnePoint X, ℝ)) : (onePointEquiv f).1 = f ∞ := rfl

/-- The second component records differences from the value at infinity. -/
@[simp]
theorem onePointEquiv_snd (f : C(OnePoint X, ℝ)) (x : X) :
    (onePointEquiv f).2 x = f x - f ∞ := rfl

end BanachCK

namespace PsiSpace

open BanachCK

variable {A : Set (Set ℕ)}

/-- The coordinates at branch points. -/
def coordinates (A : Set (Set ℕ)) : C₀(PsiSpace A, ℝ) →ₗ[ℝ] (A → ℝ) where
  toFun f a := f (point a)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

/-- Extend a null sequence by zero on every branch. -/
def isolated (g : C₀(ℕ, ℝ)) : C₀(PsiSpace A, ℝ) :=
  let f : PsiSpace A → ℝ := fun x ↦ match x with
    | nat n => g n
    | point _ => 0
  have h : Continuous f ∧ Tendsto f (cocompact _) (𝓝 0) :=
    continuous_zero_of_approx fun ε he ↦ by
      refine ⟨0, fun _ ↦ by simpa [f] using he, ?_⟩
      have ht := Metric.tendsto_nhds.mp (C0.tendsto_cofinite g) ε he
      change ∀ᶠ n in atTop, |g n - 0| < ε
      simpa only [Nat.cofinite_eq_atTop, Real.dist_eq] using ht
  ⟨⟨f, h.1⟩, h.2⟩

/-- On isolated points the extension recovers the sequence. -/
@[simp]
theorem isolated_nat (g : C₀(ℕ, ℝ)) (n : ℕ) :
    isolated g (nat (𝒜 := A) n) = g n := rfl

/-- The extension vanishes on the branches. -/
@[simp]
theorem isolated_point (g : C₀(ℕ, ℝ)) (a : A) : isolated g (point a) = 0 := rfl

/-- A function vanishing on all branches is a null sequence on the naturals. -/
theorem tendsto_zero_of_mem_ker (hd : A.Pairwise fun a b ↦ (a ∩ b).Finite)
    (f : LinearMap.ker (coordinates A)) : Tendsto (fun n ↦ f.val (nat n)) cofinite (𝓝 0) := by
  have hz (a : A) : f.val (point a) = 0 := congrFun (show coordinates A f = 0 from f.property) a
  rw [Nat.cofinite_eq_atTop]
  refine Metric.tendsto_nhds.mpr fun ε he ↦ ?_
  obtain ⟨F, -, h⟩ := exists_tail_approximation hd f.val he
  have hz' (a : A) (n : ℕ) : a.val.indicator (fun _ ↦ f.val (point a)) n = 0 := by
    simp [indicator, hz]
  simpa only [hz', Finset.sum_const_zero, Real.dist_eq] using h

/-- The kernel of the branch coordinates is isometric to the real null sequences. -/
def isolatedEquiv (hd : A.Pairwise fun a b ↦ (a ∩ b).Finite) :
    C₀(ℕ, ℝ) ≃ₗᵢ[ℝ] LinearMap.ker (coordinates A) where
  toFun g := ⟨isolated g, rfl⟩
  invFun f := C0.ofCofinite (fun n ↦ f.val (nat n)) (tendsto_zero_of_mem_ker hd f)
  map_add' f g := by
    refine Subtype.ext (ZeroAtInftyContinuousMap.ext fun x ↦ ?_)
    cases x with
    | nat n => rfl
    | point a => exact (zero_add (0 : ℝ)).symm
  map_smul' r f := by
    refine Subtype.ext (ZeroAtInftyContinuousMap.ext fun x ↦ ?_)
    cases x with
    | nat n => rfl
    | point a => exact (mul_zero r).symm
  left_inv _ := rfl
  right_inv f := by
    refine Subtype.ext (ZeroAtInftyContinuousMap.ext fun x ↦ ?_)
    cases x with
    | nat n => rfl
    | point a => exact (congrFun (show coordinates A f = 0 from f.property) a).symm
  norm_map' g := by
    change ‖isolated (A := A) g‖ = ‖g‖
    refine le_antisymm ((C0.norm_le (norm_nonneg _)).mpr fun x ↦ ?_)
      ((C0.norm_le (norm_nonneg _)).mpr fun n ↦ C0.norm_apply_le (isolated (A := A) g) (nat n))
    cases x with
    | nat n => exact C0.norm_apply_le g n
    | point a => rw [isolated_point, norm_zero]; exact norm_nonneg _

/-- Differences along a branch, tending to zero by continuity. -/
def branchDifference (a : A) : C₀(PsiSpace A, ℝ) →L[ℝ] C₀(a.val, ℝ) :=
  let h (f : C₀(PsiSpace A, ℝ)) :
      Tendsto (fun n : a.val ↦ f (nat n.val) - f (point a)) cofinite (𝓝 0) := by
    refine Metric.tendsto_nhds.mpr fun ε he ↦ ?_
    have hn := eventually_close f a he
    rw [← Nat.cofinite_eq_atTop] at hn
    filter_upwards [Subtype.val_injective.tendsto_cofinite.eventually hn] with n h
    simpa only [Real.dist_eq, sub_zero] using h n.property
  LinearMap.mkContinuous
    { toFun f := C0.ofCofinite _ (h f)
      map_add' f g := ZeroAtInftyContinuousMap.ext fun n ↦ by
        change f (nat n.val) + g (nat n.val) - (f (point a) + g (point a)) = _
        rw [add_sub_add_comm]
        rfl
      map_smul' r f := ZeroAtInftyContinuousMap.ext fun n ↦
        (mul_sub r (f (nat n.val)) (f (point a))).symm } 2
    fun f ↦ by
      rw [two_mul]
      refine (C0.norm_le (by positivity)).mpr fun n ↦ ?_
      exact (norm_sub_le (f (nat n.val)) (f (point a))).trans (add_le_add
        (C0.norm_apply_le _ _) (C0.norm_apply_le _ _))

/-- The null sequences on a branch form a complemented subspace. -/
def branchEmbedding (hd : A.Pairwise fun a b ↦ (a ∩ b).Finite) (a : A) :
    ComplementedEmbedding ℝ C₀(a.val, ℝ) C₀(PsiSpace A, ℝ) := by
  classical
  let e : (C₀(a.val, ℝ) × C₀(↥(a.valᶜ), ℝ)) ≃L[ℝ] C₀(ℕ, ℝ) :=
    C0.sumEquiv.symm.trans (C0.reindex (Equiv.Set.sumCompl a.val))
  let i := (isolatedEquiv hd).toContinuousLinearEquiv
  refine ⟨((LinearMap.ker (coordinates A)).subtypeL.comp i.toContinuousLinearMap).comp
    (e.toContinuousLinearMap.comp (ContinuousLinearMap.inl ℝ _ _)), branchDifference a, ?_⟩
  refine ContinuousLinearMap.ext fun f ↦ ZeroAtInftyContinuousMap.ext fun n ↦ ?_
  change e (f, 0) n.val - 0 = f n
  rw [sub_zero]
  change C0.reindex (𝕜 := ℝ) (Equiv.Set.sumCompl a.val) (C0.sumEquiv.symm (f, 0)) n.val = f n
  rw [C0.reindex_apply, Equiv.Set.sumCompl_symm_apply_of_mem n.property]
  rfl

/-- An infinite branch is enough to absorb an extra `c₀` summand. -/
theorem nonempty_absorb_c0 (hd : A.Pairwise fun a b ↦ (a ∩ b).Finite) (a : A)
    (hi : a.val.Infinite) :
    Nonempty ((C₀(PsiSpace A, ℝ) × C₀(ℕ, ℝ)) ≃L[ℝ] C₀(PsiSpace A, ℝ)) := by
  have : Infinite a.val := hi.to_subtype
  obtain ⟨r⟩ : Nonempty (ℕ ≃ a.val) := nonempty_equiv_of_countable
  let c := (ComplementedEmbedding.ofEquiv (C0.reindex (𝕜 := ℝ) (E := ℝ) r)).trans
    (branchEmbedding hd a)
  exact ⟨absorbOfComplemented c C0.doubleEquiv⟩

/-- Adding the point at infinity leaves the isomorphism class unchanged. -/
theorem nonempty_onePoint_equiv (hd : A.Pairwise fun a b ↦ (a ∩ b).Finite)
    (a : A) (hi : a.val.Infinite) :
    Nonempty (C(OnePoint (PsiSpace A), ℝ) ≃L[ℝ] C₀(PsiSpace A, ℝ)) := by
  have : T2Space (PsiSpace A) := t2Space hd
  obtain ⟨e⟩ := nonempty_absorb_c0 hd a hi
  exact ⟨onePointEquiv.trans (absorbScalar e)⟩

end PsiSpace

end TopologyByExample
