/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ContinuousMap.ZeroAtInfty
public import Mathlib.Analysis.Normed.Operator.ContinuousLinearMap
public import Mathlib.Topology.Algebra.Module.Equiv.Prod
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Logic.Equiv.Nat

/-!
# The calculus of `c₀`-spaces with constant fibre

For a discrete index type `ι` and a normed space `E`, the space `C₀(ι, E)` of functions `ι → E`
tending to `0` along the cofinite filter (Mathlib's `ZeroAtInftyContinuousMap`, which for discrete
`ι` has `cocompact = cofinite`) is the `c₀`-sum of `ι` copies of `E`, with the supremum norm.
Writing `c₀(E) = C₀(ℕ, E)`, this file proves the elementary isomorphisms on which the Pełczyński
decomposition method rests, all of them continuous linear equivalences with bounds `1`
(except `mapEquiv`, whose bounds are the norms of the given equivalence and its inverse):

* `C0.reindex`: `C₀(ι, E) ≃L C₀(ι', E)` for an equivalence `ι ≃ ι'`;
* `C0.sumEquiv`: `C₀(ι ⊕ ι', E) ≃L C₀(ι, E) × C₀(ι', E)`;
* `C0.prodEquiv`: `C₀(ι, E × F) ≃L C₀(ι, E) × C₀(ι, F)`;
* `C0.curryEquiv`: `C₀(ι × ι', E) ≃L C₀(ι, C₀(ι', E))`;
* `C0.uniqueEquiv`: `C₀(ι, E) ≃L E` for a one-point index type;
* `C0.mapEquiv`: `E ≃L F` gives `C₀(ι, E) ≃L C₀(ι, F)`.

Specialising to `ι = ℕ` yields the three consequences used for decompositions:
`C0.shiftEquiv : E × c₀(E) ≃L c₀(E)`, `C0.doubleEquiv : c₀(E) × c₀(E) ≃L c₀(E)` and
`C0.squareEquiv : c₀(c₀(E)) ≃L c₀(E)`.

## References

These isomorphisms are standard; see F. Albiac and N. J. Kalton, *Topics in Banach Space Theory*,
Chapter 2.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Topology Set
open scoped ZeroAtInfty

namespace TopologyByExample

namespace BanachCK

namespace C0

noncomputable section

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
  {ι ι' : Type*} [TopologicalSpace ι] [DiscreteTopology ι]
  [TopologicalSpace ι'] [DiscreteTopology ι']
  {E F : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E] [NormedAddCommGroup F] [NormedSpace 𝕜 F]

/-- A function on a normed space index tends to `0` along the cofinite filter iff every level set
`{i | ε ≤ ‖f i‖}` with `ε > 0` is finite. -/
theorem tendsto_cofinite_zero_iff_finite {α : Type*} {f : α → E} :
    Tendsto f cofinite (𝓝 0) ↔ ∀ ε > 0, {i | ε ≤ ‖f i‖}.Finite := by
  simp only [Metric.tendsto_nhds, eventually_cofinite, dist_zero_right, not_lt]

/-- Build an element of `C₀(ι, E)` (for discrete `ι`) from a function tending to `0` along the
cofinite filter. -/
def ofCofinite (f : ι → E) (hf : Tendsto f cofinite (𝓝 0)) : C₀(ι, E) where
  toFun := f
  continuous_toFun := continuous_of_discreteTopology
  zero_at_infty' := by rwa [cocompact_eq_cofinite]

@[simp] theorem ofCofinite_apply (f : ι → E) (hf : Tendsto f cofinite (𝓝 0)) (i : ι) :
    ofCofinite f hf i = f i := rfl

/-- The elements of `C₀(ι, E)` for discrete `ι` tend to `0` along the cofinite filter. -/
theorem tendsto_cofinite (f : C₀(ι, E)) : Tendsto f cofinite (𝓝 0) := by
  simpa [cocompact_eq_cofinite] using f.zero_at_infty'

theorem finite_norm_ge (f : C₀(ι, E)) {ε : ℝ} (hε : 0 < ε) : {i | ε ≤ ‖f i‖}.Finite :=
  tendsto_cofinite_zero_iff_finite.1 (tendsto_cofinite f) ε hε

omit [DiscreteTopology ι] in
theorem norm_apply_le (f : C₀(ι, E)) (i : ι) : ‖f i‖ ≤ ‖f‖ := by
  rw [← ZeroAtInftyContinuousMap.norm_toBCF_eq_norm]
  exact BoundedContinuousFunction.norm_coe_le_norm f.toBCF i

omit [DiscreteTopology ι] in
theorem norm_le {f : C₀(ι, E)} {C : ℝ} (hC : 0 ≤ C) : ‖f‖ ≤ C ↔ ∀ i, ‖f i‖ ≤ C := by
  rw [← ZeroAtInftyContinuousMap.norm_toBCF_eq_norm, BoundedContinuousFunction.norm_le hC]
  rfl

/-- `ofCofinite f` has norm at most `C` as soon as all values do. -/
theorem norm_ofCofinite_le {f : ι → E} (hf : Tendsto f cofinite (𝓝 0)) {C : ℝ} (hC : 0 ≤ C)
    (h : ∀ i, ‖f i‖ ≤ C) : ‖ofCofinite f hf‖ ≤ C :=
  (norm_le hC).2 h

/-! ### Reindexing -/

/-- Reindexing along an equivalence of index types, as a linear equivalence. -/
def reindexLinear (e : ι ≃ ι') : C₀(ι, E) ≃ₗ[𝕜] C₀(ι', E) where
  toFun f := ofCofinite (f ∘ e.symm) ((tendsto_cofinite f).comp e.symm.injective.tendsto_cofinite)
  invFun g := ofCofinite (g ∘ e) ((tendsto_cofinite g).comp e.injective.tendsto_cofinite)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  left_inv f := by ext i; simp
  right_inv g := by ext i; simp

/-- Reindexing along an equivalence of index types: `C₀(ι, E) ≃L C₀(ι', E)`. -/
def reindex (e : ι ≃ ι') : C₀(ι, E) ≃L[𝕜] C₀(ι', E) :=
  (reindexLinear (𝕜 := 𝕜) (E := E) e).toContinuousLinearEquivOfBounds 1 1
    (fun f => by
      rw [one_mul]
      exact (norm_le (norm_nonneg _)).2 fun i => norm_apply_le f _)
    (fun g => by
      rw [one_mul]
      exact (norm_le (norm_nonneg _)).2 fun i => norm_apply_le g _)

@[simp] theorem reindex_apply (e : ι ≃ ι') (f : C₀(ι, E)) (i : ι') :
    reindex (𝕜 := 𝕜) e f i = f (e.symm i) := rfl

/-! ### Sums of index types -/

/-- `C₀(ι ⊕ ι', E)` is the product of `C₀(ι, E)` and `C₀(ι', E)`. -/
def sumLinear : C₀(ι ⊕ ι', E) ≃ₗ[𝕜] (C₀(ι, E) × C₀(ι', E)) where
  toFun f :=
    (ofCofinite (f ∘ Sum.inl) ((tendsto_cofinite f).comp Sum.inl_injective.tendsto_cofinite),
     ofCofinite (f ∘ Sum.inr) ((tendsto_cofinite f).comp Sum.inr_injective.tendsto_cofinite))
  invFun p := ofCofinite (Sum.elim p.1 p.2) (by
    rw [tendsto_cofinite_zero_iff_finite]
    intro ε hε
    have h1 := finite_norm_ge p.1 hε
    have h2 := finite_norm_ge p.2 hε
    refine ((h1.image Sum.inl).union (h2.image Sum.inr)).subset ?_
    rintro (a | a) ha
    · exact Or.inl ⟨a, ha, rfl⟩
    · exact Or.inr ⟨a, ha, rfl⟩)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  left_inv f := by ext (i | i) <;> rfl
  right_inv p := by ext i <;> rfl

/-- `C₀(ι ⊕ ι', E) ≃L C₀(ι, E) × C₀(ι', E)`. -/
def sumEquiv : C₀(ι ⊕ ι', E) ≃L[𝕜] (C₀(ι, E) × C₀(ι', E)) :=
  (sumLinear (𝕜 := 𝕜) (ι := ι) (ι' := ι') (E := E)).toContinuousLinearEquivOfBounds 1 1
    (fun f => by
      rw [one_mul, Prod.norm_def, max_le_iff]
      exact ⟨(norm_le (norm_nonneg _)).2 fun i => norm_apply_le f _,
        (norm_le (norm_nonneg _)).2 fun i => norm_apply_le f _⟩)
    (fun p => by
      rw [one_mul]
      refine (norm_le (norm_nonneg _)).2 ?_
      rintro (i | i)
      · exact (norm_apply_le p.1 i).trans (le_max_left _ _)
      · exact (norm_apply_le p.2 i).trans (le_max_right _ _))

@[simp] theorem sumEquiv_apply_fst (f : C₀(ι ⊕ ι', E)) (i : ι) :
    (sumEquiv (𝕜 := 𝕜) f).1 i = f (Sum.inl i) := rfl

@[simp] theorem sumEquiv_apply_snd (f : C₀(ι ⊕ ι', E)) (i : ι') :
    (sumEquiv (𝕜 := 𝕜) f).2 i = f (Sum.inr i) := rfl

/-! ### Products of fibres -/

/-- `C₀(ι, E × F)` is the product of `C₀(ι, E)` and `C₀(ι, F)`. -/
def prodLinear : C₀(ι, E × F) ≃ₗ[𝕜] (C₀(ι, E) × C₀(ι, F)) where
  toFun f :=
    (ofCofinite (fun i => (f i).1)
      ((continuous_fst.tendsto' (0 : E × F) 0 (by simp)).comp (tendsto_cofinite f)),
     ofCofinite (fun i => (f i).2)
      ((continuous_snd.tendsto' (0 : E × F) 0 (by simp)).comp (tendsto_cofinite f)))
  invFun p := ofCofinite (fun i => (p.1 i, p.2 i)) (by
    have h := (tendsto_cofinite p.1).prodMk_nhds (tendsto_cofinite p.2)
    rw [← Prod.mk_zero_zero]
    exact h)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  left_inv f := by ext i <;> rfl
  right_inv p := by ext i <;> rfl

/-- `C₀(ι, E × F) ≃L C₀(ι, E) × C₀(ι, F)`. -/
def prodEquiv : C₀(ι, E × F) ≃L[𝕜] (C₀(ι, E) × C₀(ι, F)) :=
  (prodLinear (𝕜 := 𝕜) (ι := ι) (E := E) (F := F)).toContinuousLinearEquivOfBounds 1 1
    (fun f => by
      rw [one_mul, Prod.norm_def, max_le_iff]
      refine ⟨(norm_le (norm_nonneg _)).2 fun i => ?_, (norm_le (norm_nonneg _)).2 fun i => ?_⟩
      · exact (norm_fst_le (f i)).trans (norm_apply_le f i)
      · exact (norm_snd_le (f i)).trans (norm_apply_le f i))
    (fun p => by
      rw [one_mul]
      refine (norm_le (norm_nonneg _)).2 fun i => ?_
      change max ‖p.1 i‖ ‖p.2 i‖ ≤ _
      exact max_le_max (norm_apply_le p.1 i) (norm_apply_le p.2 i))

@[simp] theorem prodEquiv_apply_fst (f : C₀(ι, E × F)) (i : ι) :
    (prodEquiv (𝕜 := 𝕜) f).1 i = (f i).1 := rfl

@[simp] theorem prodEquiv_apply_snd (f : C₀(ι, E × F)) (i : ι) :
    (prodEquiv (𝕜 := 𝕜) f).2 i = (f i).2 := rfl

/-! ### Iterated sums -/

/-- The row `n ↦ f (m, n)` of an element of `C₀(ι × ι', E)`. -/
def row (f : C₀(ι × ι', E)) (m : ι) : C₀(ι', E) :=
  ofCofinite (fun n => f (m, n))
    ((tendsto_cofinite f).comp (Prod.mk_right_injective m |>.tendsto_cofinite))

theorem norm_row_le (f : C₀(ι × ι', E)) (m : ι) : ‖row f m‖ ≤ ‖f‖ :=
  (norm_le (norm_nonneg _)).2 fun n => norm_apply_le f (m, n)

/-- `C₀(ι × ι', E)` is `C₀(ι, C₀(ι', E))`. -/
def curryLinear : C₀(ι × ι', E) ≃ₗ[𝕜] C₀(ι, C₀(ι', E)) where
  toFun f := ofCofinite (row f) (by
    rw [tendsto_cofinite_zero_iff_finite]
    intro ε hε
    refine ((finite_norm_ge f (half_pos hε)).image Prod.fst).subset ?_
    intro m hm
    by_contra hcon
    have hm' : ε ≤ ‖row f m‖ := hm
    refine absurd hm' (not_le.2 ?_)
    refine lt_of_le_of_lt ((norm_le (half_pos hε).le).2 fun n => ?_) (half_lt_self hε)
    by_contra hn
    exact hcon ⟨(m, n), le_of_lt (not_le.1 hn), rfl⟩)
  invFun G := ofCofinite (fun p => G p.1 p.2) (by
    rw [tendsto_cofinite_zero_iff_finite]
    intro ε hε
    refine ((finite_norm_ge G hε).biUnion fun m _ =>
      ((finite_norm_ge (G m) hε).image (fun n => (m, n)))).subset ?_
    rintro ⟨m, n⟩ h
    exact mem_biUnion (le_trans h (norm_apply_le (G m) n) : ε ≤ ‖G m‖)
      ⟨n, h, rfl⟩)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  left_inv f := by ext ⟨m, n⟩; rfl
  right_inv G := by ext m n; rfl

/-- `C₀(ι × ι', E) ≃L C₀(ι, C₀(ι', E))`. -/
def curryEquiv : C₀(ι × ι', E) ≃L[𝕜] C₀(ι, C₀(ι', E)) :=
  (curryLinear (𝕜 := 𝕜) (ι := ι) (ι' := ι') (E := E)).toContinuousLinearEquivOfBounds 1 1
    (fun f => by
      rw [one_mul]
      exact (norm_le (norm_nonneg _)).2 fun m => norm_row_le f m)
    (fun G => by
      rw [one_mul]
      refine (norm_le (norm_nonneg _)).2 fun p => ?_
      exact (norm_apply_le (G p.1) p.2).trans (norm_apply_le G p.1))

@[simp] theorem curryEquiv_apply (f : C₀(ι × ι', E)) (m : ι) (n : ι') :
    curryEquiv (𝕜 := 𝕜) f m n = f (m, n) := rfl

/-! ### One-point index and change of fibre -/

/-- For a one-point index type, `C₀(ι, E)` is `E`. -/
def uniqueLinear [Unique ι] : C₀(ι, E) ≃ₗ[𝕜] E where
  toFun f := f default
  invFun e := ofCofinite (fun _ => e) (by
    rw [Filter.cofinite_eq_bot]
    exact tendsto_bot)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  left_inv f := by ext i; rw [Unique.eq_default i]; rfl
  right_inv _ := rfl

/-- `C₀(ι, E) ≃L E` when the index type has one point. -/
def uniqueEquiv [Unique ι] : C₀(ι, E) ≃L[𝕜] E :=
  (uniqueLinear (𝕜 := 𝕜) (ι := ι) (E := E)).toContinuousLinearEquivOfBounds 1 1
    (fun f => by
      rw [one_mul]
      exact norm_apply_le f default)
    (fun e => by
      rw [one_mul]
      exact (norm_le (norm_nonneg _)).2 fun i => le_rfl)

@[simp] theorem uniqueEquiv_apply [Unique ι] (f : C₀(ι, E)) :
    uniqueEquiv (𝕜 := 𝕜) f = f default := rfl

/-- A continuous linear equivalence of fibres induces one of the `c₀`-sums. -/
def mapLinear (e : E ≃L[𝕜] F) : C₀(ι, E) ≃ₗ[𝕜] C₀(ι, F) where
  toFun f := ofCofinite (fun i => e (f i)) (by
    exact (e.continuous.tendsto' 0 0 (map_zero e)).comp (tendsto_cofinite f))
  invFun g := ofCofinite (fun i => e.symm (g i)) (by
    exact (e.symm.continuous.tendsto' 0 0 (map_zero e.symm)).comp (tendsto_cofinite g))
  map_add' _ _ := by ext i; simp
  map_smul' _ _ := by ext i; simp
  left_inv f := by ext i; simp
  right_inv g := by ext i; simp

/-- `E ≃L F` gives `C₀(ι, E) ≃L C₀(ι, F)`. -/
def mapEquiv (e : E ≃L[𝕜] F) : C₀(ι, E) ≃L[𝕜] C₀(ι, F) :=
  (mapLinear (ι := ι) e).toContinuousLinearEquivOfBounds ‖(e : E →L[𝕜] F)‖
    ‖(e.symm : F →L[𝕜] E)‖
    (fun f => by
      refine (norm_le (mul_nonneg (norm_nonneg _) (norm_nonneg _))).2 fun i => ?_
      calc ‖e (f i)‖ ≤ ‖(e : E →L[𝕜] F)‖ * ‖f i‖ := (e : E →L[𝕜] F).le_opNorm _
        _ ≤ _ := mul_le_mul_of_nonneg_left (norm_apply_le f i) (norm_nonneg _))
    (fun g => by
      refine (norm_le (mul_nonneg (norm_nonneg _) (norm_nonneg _))).2 fun i => ?_
      calc ‖e.symm (g i)‖ ≤ ‖(e.symm : F →L[𝕜] E)‖ * ‖g i‖ := (e.symm : F →L[𝕜] E).le_opNorm _
        _ ≤ _ := mul_le_mul_of_nonneg_left (norm_apply_le g i) (norm_nonneg _))

@[simp] theorem mapEquiv_apply (e : E ≃L[𝕜] F) (f : C₀(ι, E)) (i : ι) :
    mapEquiv e f i = e (f i) := rfl

/-! ### Consequences for `ℕ` -/

/-- The equivalence `Unit ⊕ ℕ ≃ ℕ` shifting the natural numbers by one. -/
def unitSumNatEquivNat : Unit ⊕ ℕ ≃ ℕ where
  toFun := Sum.elim (fun _ => 0) Nat.succ
  invFun n := Nat.casesOn n (Sum.inl ()) Sum.inr
  left_inv := by rintro (⟨⟩ | n) <;> rfl
  right_inv := by rintro (_ | n) <;> rfl

/-- (Shift.) `E × c₀(E) ≃L c₀(E)`. -/
def shiftEquiv : (E × C₀(ℕ, E)) ≃L[𝕜] C₀(ℕ, E) :=
  (((uniqueEquiv (𝕜 := 𝕜) (ι := Unit) (E := E)).symm.prodCongr
      (ContinuousLinearEquiv.refl 𝕜 C₀(ℕ, E))).trans
    (sumEquiv (𝕜 := 𝕜) (ι := Unit) (ι' := ℕ) (E := E)).symm).trans
    (reindex unitSumNatEquivNat)

/-- (Double.) `c₀(E) × c₀(E) ≃L c₀(E)`. -/
def doubleEquiv : (C₀(ℕ, E) × C₀(ℕ, E)) ≃L[𝕜] C₀(ℕ, E) :=
  (sumEquiv (𝕜 := 𝕜) (ι := ℕ) (ι' := ℕ) (E := E)).symm.trans (reindex Equiv.natSumNatEquivNat)

/-- (Square.) `c₀(c₀(E)) ≃L c₀(E)`. -/
def squareEquiv : C₀(ℕ, C₀(ℕ, E)) ≃L[𝕜] C₀(ℕ, E) :=
  (curryEquiv (𝕜 := 𝕜) (ι := ℕ) (ι' := ℕ) (E := E)).symm.trans (reindex Nat.pairEquiv)

end

end C0

end BanachCK

end TopologyByExample
