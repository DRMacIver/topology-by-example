/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Analysis.Normed.Group.FunctionSeries
public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Analysis.Normed.Operator.ContinuousLinearMap
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Data.Fin.Tuple.Basic
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Logic.Equiv.Nat
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Topology.Algebra.InfiniteSum.NatInt
public import Mathlib.Topology.Algebra.Module.Equiv.Basic
public import Mathlib.Topology.Algebra.Module.Equiv.Prod
public import Mathlib.Topology.Algebra.Module.Equiv.Submodule
public import Mathlib.Topology.CompactOpen
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.ContinuousMap.ZeroAtInfty
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.MetricSpace.Perfect
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Metrizable.Urysohn
public import Mathlib.Topology.UnitInterval

/-!
# `TopologyByExample.Theorems.BanachCK.Bundle01`

Consolidated from 10 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.BanachCK.C0Sum
section _Consolidated_001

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

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.BanachCK.Complemented
section _Consolidated_002

/-!
# Complemented embeddings of topological vector spaces

A *complemented embedding* of `X` in `Y` is a pair of continuous linear maps `i : X → Y` and
`p : Y → X` with `p ∘ i = id`. Writing `X ◁ Y` for the existence of one, the relation is reflexive
and transitive, is implied by isomorphism, and holds between `X` and any product `X × X'`.
Conversely, `X ◁ Y` makes `Y` isomorphic to `X × ker p` (the *splitting lemma*).

Such a pair is the abstract form of the statement "`X` is isomorphic to a complemented subspace of
`Y`"; working with the pair avoids all bookkeeping about closed subspaces. It is the notion on which
the Pełczyński decomposition method (`TopologyByExample.Theorems.BanachCK.Decomposition`) is built.

## Main declarations

* `ComplementedEmbedding R X Y`: the data `i`, `p`, `p ∘ i = id`.
* `HasComplementedEmbedding R X Y`: the Prop `X ◁ Y`; `refl`, `trans`, `of_equiv`, `inl`.
* `ComplementedEmbedding.splitEquiv`: `Y ≃L[R] X × ker p`.

## References

This is the standard terminology of Banach space theory; see e.g. F. Albiac and N. J. Kalton,
*Topics in Banach Space Theory*, Chapter 2.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample

namespace BanachCK

section Semiring

variable (R : Type*) (X Y Z : Type*) [Semiring R]
  [AddCommMonoid X] [Module R X] [TopologicalSpace X]
  [AddCommMonoid Y] [Module R Y] [TopologicalSpace Y]
  [AddCommMonoid Z] [Module R Z] [TopologicalSpace Z]

/-- A complemented embedding of `X` in `Y`: continuous linear maps `embed : X → Y` and
`proj : Y → X` with `proj ∘ embed = id`. -/
structure ComplementedEmbedding where
  /-- The embedding `X → Y`. -/
  embed : X →L[R] Y
  /-- The projection `Y → X` retracting the embedding. -/
  proj : Y →L[R] X
  /-- `proj` is a left inverse of `embed`. -/
  proj_comp_embed : proj.comp embed = ContinuousLinearMap.id R X

/-- `X ◁ Y`: `X` embeds in `Y` as a complemented subspace, i.e. there is a
`ComplementedEmbedding R X Y`. -/
def HasComplementedEmbedding : Prop := Nonempty (ComplementedEmbedding R X Y)

variable {R X Y Z}

namespace ComplementedEmbedding

theorem proj_embed (c : ComplementedEmbedding R X Y) (x : X) : c.proj (c.embed x) = x :=
  congr($(c.proj_comp_embed) x)

/-- The identity complemented embedding. -/
@[simps] def refl : ComplementedEmbedding R X X where
  embed := ContinuousLinearMap.id R X
  proj := ContinuousLinearMap.id R X
  proj_comp_embed := rfl

/-- Composition of complemented embeddings. -/
@[simps] def trans (c : ComplementedEmbedding R X Y) (d : ComplementedEmbedding R Y Z) :
    ComplementedEmbedding R X Z where
  embed := d.embed.comp c.embed
  proj := c.proj.comp d.proj
  proj_comp_embed := by
    ext x
    simp [proj_embed]

/-- A continuous linear equivalence is a complemented embedding. -/
@[simps] def ofEquiv (e : X ≃L[R] Y) : ComplementedEmbedding R X Y where
  embed := (e : X →L[R] Y)
  proj := (e.symm : Y →L[R] X)
  proj_comp_embed := by
    ext x
    simp

/-- `X` is complemented in `X × X'`. -/
@[simps] def inl (X' : Type*) [AddCommMonoid X'] [Module R X'] [TopologicalSpace X'] :
    ComplementedEmbedding R X (X × X') where
  embed := ContinuousLinearMap.inl R X X'
  proj := ContinuousLinearMap.fst R X X'
  proj_comp_embed := by
    ext x
    simp

end ComplementedEmbedding

namespace HasComplementedEmbedding

theorem refl : HasComplementedEmbedding R X X := ⟨ComplementedEmbedding.refl⟩

theorem trans (h : HasComplementedEmbedding R X Y) (h' : HasComplementedEmbedding R Y Z) :
    HasComplementedEmbedding R X Z :=
  h.elim fun c => h'.elim fun d => ⟨c.trans d⟩

theorem of_equiv (e : X ≃L[R] Y) : HasComplementedEmbedding R X Y := ⟨.ofEquiv e⟩

theorem inl (X' : Type*) [AddCommMonoid X'] [Module R X'] [TopologicalSpace X'] :
    HasComplementedEmbedding R X (X × X') := ⟨.inl X'⟩

end HasComplementedEmbedding

end Semiring

section Ring

variable {R : Type*} {X Y : Type*} [Ring R]
  [AddCommGroup X] [Module R X] [TopologicalSpace X] [IsTopologicalAddGroup X]
  [AddCommGroup Y] [Module R Y] [TopologicalSpace Y] [IsTopologicalAddGroup Y]

namespace ComplementedEmbedding

/-- The splitting lemma: if `X ◁ Y` through `i` and `p`, then `Y ≃L X × ker p` via
`y ↦ (p y, y - i (p y))`, with inverse `(x, k) ↦ i x + k`. -/
def splitEquiv (c : ComplementedEmbedding R X Y) : Y ≃L[R] X × LinearMap.ker (c.proj : Y →ₗ[R] X) :=
  .ofContinuousLinearMap
    (c.proj.prod
      (ContinuousLinearMap.codRestrict (ContinuousLinearMap.id R Y - c.embed.comp c.proj)
        (LinearMap.ker (c.proj : Y →ₗ[R] X)) fun y => by simp [LinearMap.mem_ker, proj_embed]))
    (c.embed.coprod (Submodule.subtypeL _))
    (by
      refine ContinuousLinearMap.ext fun ⟨x, k⟩ => ?_
      have hk : c.proj k = 0 := k.property
      refine Prod.ext ?_ (Subtype.ext ?_)
      · simp [proj_embed, hk]
      · simp [proj_embed, hk])
    (by
      ext y
      simp)

omit [IsTopologicalAddGroup X] in
@[simp] theorem splitEquiv_apply_fst (c : ComplementedEmbedding R X Y) (y : Y) :
    (c.splitEquiv y).1 = c.proj y := rfl

omit [IsTopologicalAddGroup X] in
@[simp] theorem splitEquiv_apply_snd (c : ComplementedEmbedding R X Y) (y : Y) :
    ((c.splitEquiv y).2 : Y) = y - c.embed (c.proj y) := rfl

omit [IsTopologicalAddGroup X] in
@[simp] theorem splitEquiv_symm_apply (c : ComplementedEmbedding R X Y)
    (p : X × LinearMap.ker (c.proj : Y →ₗ[R] X)) : c.splitEquiv.symm p = c.embed p.1 + p.2 := rfl

end ComplementedEmbedding

end Ring

end BanachCK

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.BanachCK.ContinuousFunctions
section _Consolidated_003

/-!
# Functoriality of `C(K, ℝ)` and complemented embeddings

For compact spaces `K`, `L`, a continuous map `φ : L → K` induces the composition operator
`φ* : C(K, ℝ) →L C(L, ℝ)`, `f ↦ f ∘ φ`, of norm at most `1`. We record its functoriality, the fact
that a homeomorphism induces a continuous linear equivalence, and the three standard sources of
complemented embeddings `C(A) ◁ C(B)`:

* `ComplementedEmbedding.ofSectionRetraction`: a section–retraction pair `A → B → A`
  (`r ∘ s = id`) gives `C(A) ◁ C(B)`;
* `ComplementedEmbedding.ofAveraging`: a surjection-like `φ : Z → K` with an *averaging operator*
  `u : C(Z) →L C(K)` satisfying `u (g ∘ φ) = g` gives `C(K) ◁ C(Z)`;
* `ComplementedEmbedding.ofExtension`: a map `s : A → K` with an *extension operator*
  `E : C(A) →L C(K)` satisfying `(E f) ∘ s = f` gives `C(A) ◁ C(K)`.

Finally `sumEquivProd`, the splitting `C(K ⊕ L, ℝ) ≃L C(K, ℝ) × C(L, ℝ)`.

## References

These are standard; see A. Pełczyński, *Linear extensions, linear averagings, and their applications
to linear topological classification of spaces of continuous functions*, Dissertationes Math. 58
(1968).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample

namespace BanachCK

noncomputable section

open ContinuousMap

variable {K L A B Z : Type*} [TopologicalSpace K] [TopologicalSpace L] [TopologicalSpace A]
  [TopologicalSpace B] [TopologicalSpace Z]
  [CompactSpace K] [CompactSpace L] [CompactSpace A] [CompactSpace B] [CompactSpace Z]

/-- The composition operator `f ↦ f ∘ φ` of a continuous map `φ : L → K`, as a continuous linear
map `C(K, ℝ) →L[ℝ] C(L, ℝ)` of norm at most `1`. -/
def compCLM (φ : C(L, K)) : C(K, ℝ) →L[ℝ] C(L, ℝ) :=
  LinearMap.mkContinuous
    { toFun := fun f => f.comp φ
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl } 1
    (fun f => by
      rw [one_mul]
      exact (ContinuousMap.norm_le _ (norm_nonneg _)).2 fun x => norm_coe_le_norm f (φ x))

@[simp] theorem compCLM_apply (φ : C(L, K)) (f : C(K, ℝ)) : compCLM φ f = f.comp φ := rfl

theorem norm_compCLM_le (φ : C(L, K)) : ‖compCLM φ‖ ≤ 1 :=
  LinearMap.mkContinuous_norm_le _ zero_le_one _

@[simp] theorem compCLM_id : compCLM (ContinuousMap.id K) = ContinuousLinearMap.id ℝ C(K, ℝ) :=
  rfl

theorem compCLM_comp (φ : C(L, K)) (ψ : C(A, L)) :
    compCLM (φ.comp ψ) = (compCLM ψ).comp (compCLM φ) := rfl

/-- A homeomorphism `L ≃ₜ K` induces a continuous linear equivalence `C(K, ℝ) ≃L C(L, ℝ)`. -/
def compEquiv (e : L ≃ₜ K) : C(K, ℝ) ≃L[ℝ] C(L, ℝ) :=
  .ofContinuousLinearMap (compCLM e.toContinuousMap) (compCLM e.symm.toContinuousMap)
    (by ext f x; simp)
    (by ext f x; simp)

@[simp] theorem compEquiv_apply (e : L ≃ₜ K) (f : C(K, ℝ)) :
    compEquiv e f = f.comp e.toContinuousMap := rfl

namespace ComplementedEmbedding

/-- (Section–retraction.) If `s : A → B` and `r : B → A` are continuous with `r ∘ s = id`, then
`C(A, ℝ)` is complemented in `C(B, ℝ)`, via `f ↦ f ∘ r` and `g ↦ g ∘ s`. -/
def ofSectionRetraction (s : C(A, B)) (r : C(B, A)) (h : ∀ a, r (s a) = a) :
    ComplementedEmbedding ℝ C(A, ℝ) C(B, ℝ) where
  embed := compCLM r
  proj := compCLM s
  proj_comp_embed := by
    ext f a
    simp [h]

/-- (Averaging.) If `φ : Z → K` is continuous and `u : C(Z) →L C(K)` satisfies
`u (g ∘ φ) = g` for all `g`, then `C(K, ℝ)` is complemented in `C(Z, ℝ)`. -/
def ofAveraging (φ : C(Z, K)) (u : C(Z, ℝ) →L[ℝ] C(K, ℝ))
    (hu : ∀ g : C(K, ℝ), u (g.comp φ) = g) : ComplementedEmbedding ℝ C(K, ℝ) C(Z, ℝ) where
  embed := compCLM φ
  proj := u
  proj_comp_embed := by
    ext g x
    simp [hu]

/-- (Extension.) If `s : A → K` is continuous and `E : C(A) →L C(K)` satisfies `(E f) ∘ s = f`,
then `C(A, ℝ)` is complemented in `C(K, ℝ)`. -/
def ofExtension (s : C(A, K)) (E : C(A, ℝ) →L[ℝ] C(K, ℝ))
    (hE : ∀ f : C(A, ℝ), (E f).comp s = f) : ComplementedEmbedding ℝ C(A, ℝ) C(K, ℝ) where
  embed := E
  proj := compCLM s
  proj_comp_embed := by
    ext f a
    simp [hE]

end ComplementedEmbedding

/-- A homeomorphism gives a complemented embedding (indeed an equivalence) of the function
spaces. -/
theorem hasComplementedEmbedding_of_homeomorph (e : L ≃ₜ K) :
    HasComplementedEmbedding ℝ C(K, ℝ) C(L, ℝ) :=
  HasComplementedEmbedding.of_equiv (compEquiv e)

/-- `C(K ⊕ L, ℝ) ≃L C(K, ℝ) × C(L, ℝ)`. -/
def sumEquivProd : C(K ⊕ L, ℝ) ≃L[ℝ] (C(K, ℝ) × C(L, ℝ)) :=
  (LinearEquiv.toContinuousLinearEquivOfBounds
    { toFun := fun f => (f.comp ⟨Sum.inl, continuous_inl⟩, f.comp ⟨Sum.inr, continuous_inr⟩)
      invFun := fun p => ⟨Sum.elim p.1 p.2, p.1.continuous.sumElim p.2.continuous⟩
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl
      left_inv := fun f => by ext (x | x) <;> rfl
      right_inv := fun p => by ext x <;> rfl } 1 1
    (fun f => by
      rw [one_mul, Prod.norm_def, max_le_iff]
      exact ⟨(ContinuousMap.norm_le _ (norm_nonneg _)).2 fun x => norm_coe_le_norm f _,
        (ContinuousMap.norm_le _ (norm_nonneg _)).2 fun x => norm_coe_le_norm f _⟩)
    (fun p => by
      rw [one_mul]
      refine (ContinuousMap.norm_le _ (norm_nonneg _)).2 ?_
      rintro (x | x)
      · exact (norm_coe_le_norm p.1 x).trans (le_max_left _ _)
      · exact (norm_coe_le_norm p.2 x).trans (le_max_right _ _)))

end

end BanachCK

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.BanachCK.Decomposition
section _Consolidated_004

/-!
# The Pełczyński decomposition method

If `X` and `Y` are normed spaces, each isomorphic to a complemented subspace of the other
(`X ◁ Y` and `Y ◁ X`), and `Y ≃L c₀(Y)` (where `c₀(Y) = C₀(ℕ, Y)` is the space of null sequences in
`Y`), then `X ≃L Y`.

The proof is Pełczyński's, in the `c₀` form: using `Y ≃ X × X'` and `X ≃ Y × Y'`, one shows
`Y × Y ≃ Y`, then `X × Y ≃ Y` by absorbing `X` into `c₀(X)` and unpacking `c₀(X × X')`, and finally
`X ≃ Y × Y' ≃ (Y × Y) × Y' ≃ Y × X ≃ X × Y ≃ Y`. All isomorphisms are explicit continuous linear
equivalences assembled from the `c₀` calculus of `TopologyByExample.Theorems.BanachCK.C0Sum`.

## Main declarations

* `BanachCK.doubleSelf`: `Y ≃L c₀(Y)` implies `Y × Y ≃L Y`.
* `BanachCK.prodSelf`: under the hypotheses of the method, `X × Y ≃L Y`.
* `BanachCK.nonempty_continuousLinearEquiv_of_decomposition`: the decomposition method.

## References

A. Pełczyński, *Projections in certain Banach spaces*, Studia Math. 19 (1960), 209–228; the
version with `c₀` used here is the one in F. Albiac and N. J. Kalton, *Topics in Banach Space
Theory*, Section 2.2.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open scoped ZeroAtInfty

namespace TopologyByExample

namespace BanachCK

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
  {X Y : Type*} [NormedAddCommGroup X] [NormedSpace 𝕜 X]
  [NormedAddCommGroup Y] [NormedSpace 𝕜 Y]

/-- If `Y ≃L c₀(Y)` then `Y × Y ≃L Y`. -/
noncomputable def doubleSelf (cY : Y ≃L[𝕜] C₀(ℕ, Y)) : (Y × Y) ≃L[𝕜] Y :=
  ((cY.prodCongr cY).trans C0.doubleEquiv).trans cY.symm

/-- Under `X ◁ Y`-type hypotheses (here `Y ≃ X × X'` and `Y ≃ c₀(Y)`), `X × Y ≃L Y`. -/
noncomputable def prodSelf {X' : Type*} [NormedAddCommGroup X'] [NormedSpace 𝕜 X']
    (eY : Y ≃L[𝕜] (X × X')) (cY : Y ≃L[𝕜] C₀(ℕ, Y)) : (X × Y) ≃L[𝕜] Y :=
  let r := ContinuousLinearEquiv.refl 𝕜 X
  -- `X × Y ≃ X × c₀(X × X') ≃ X × (c₀(X) × c₀(X')) ≃ (X × c₀(X)) × c₀(X') ≃ c₀(X) × c₀(X')`
  let step1 : (X × Y) ≃L[𝕜] (X × (C₀(ℕ, X) × C₀(ℕ, X'))) :=
    ((r.prodCongr cY).trans (r.prodCongr (C0.mapEquiv eY))).trans (r.prodCongr C0.prodEquiv)
  let step2 : (X × (C₀(ℕ, X) × C₀(ℕ, X'))) ≃L[𝕜] (C₀(ℕ, X) × C₀(ℕ, X')) :=
    (ContinuousLinearEquiv.prodAssoc 𝕜 X C₀(ℕ, X) C₀(ℕ, X')).symm.trans
      (C0.shiftEquiv.prodCongr (ContinuousLinearEquiv.refl 𝕜 C₀(ℕ, X')))
  ((step1.trans step2).trans C0.prodEquiv.symm).trans ((C0.mapEquiv eY.symm).trans cY.symm)

/-- **The Pełczyński decomposition method** (`c₀` form). If `X ◁ Y`, `Y ◁ X` and `Y ≃L c₀(Y)`,
then `X ≃L Y`. -/
theorem nonempty_continuousLinearEquiv_of_decomposition
    (hXY : HasComplementedEmbedding 𝕜 X Y) (hYX : HasComplementedEmbedding 𝕜 Y X)
    (hY : Nonempty (Y ≃L[𝕜] C₀(ℕ, Y))) : Nonempty (X ≃L[𝕜] Y) := by
  obtain ⟨cXY⟩ := hXY
  obtain ⟨cYX⟩ := hYX
  obtain ⟨cY⟩ := hY
  let eY : Y ≃L[𝕜] (X × LinearMap.ker (cXY.proj : Y →ₗ[𝕜] X)) := cXY.splitEquiv
  let eX : X ≃L[𝕜] (Y × LinearMap.ker (cYX.proj : X →ₗ[𝕜] Y)) := cYX.splitEquiv
  -- `X ≃ Y × Y' ≃ (Y × Y) × Y' ≃ Y × (Y × Y') ≃ Y × X ≃ X × Y ≃ Y`
  let e1 : X ≃L[𝕜] ((Y × Y) × LinearMap.ker (cYX.proj : X →ₗ[𝕜] Y)) :=
    eX.trans ((doubleSelf cY).symm.prodCongr (ContinuousLinearEquiv.refl 𝕜 _))
  let e2 : X ≃L[𝕜] (Y × X) :=
    (e1.trans (ContinuousLinearEquiv.prodAssoc 𝕜 _ _ _)).trans
      ((ContinuousLinearEquiv.refl 𝕜 Y).prodCongr eX.symm)
  exact ⟨(e2.trans (ContinuousLinearEquiv.prodComm 𝕜 Y X)).trans (prodSelf eY cY)⟩

end BanachCK

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.BanachCK.ExtensionOperator
section _Consolidated_005

/-!
# A linear extension operator for continuous functions on closed subsets of metric spaces

If `K` is a compact metric space and `A ⊆ K` is a nonempty closed subset, there is a linear operator
`E : C(A, ℝ) →L[ℝ] C(K, ℝ)` of norm at most `1` with `(E f)|_A = f`. This is a Dugundji-type
theorem, with an explicit countable formula instead of a locally finite partition of unity: for a
dense sequence `aₙ` in `A`, `δ(x) = dist(x, A)`,

`λₙ(x) = 2^{-n} · max 0 (2 - dist(x, aₙ) / δ(x))`, `Λ = ∑ₙ λₙ`,
`E f (x) = (∑ₙ λₙ(x) f(aₙ)) / Λ(x)` for `x ∉ A`, and `E f (x) = f(x)` for `x ∈ A`.

## Main declarations

* `BanachCK.exists_extensionOperator`: the extension operator for a closed subset of a compact
  metric space.
* `BanachCK.complementedEmbedding_of_injective`: if `s : A → K` is a continuous injection from a
  nonempty compact space into a compact metrizable space then `C(A, ℝ) ◁ C(K, ℝ)`.

## References

J. Dugundji, *An extension of Tietze's theorem*, Pacific J. Math. 1 (1951), 353–367.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Topology Set Metric

namespace TopologyByExample

namespace BanachCK

namespace Dugundji

variable {K : Type*} [MetricSpace K] (A : Set K) (a : ℕ → K)

/-- The `n`-th weight `λₙ(x) = 2^{-n} · max 0 (2 - dist(x, aₙ) / dist(x, A))`. -/
noncomputable def lam (n : ℕ) (x : K) : ℝ :=
  ((1 : ℝ) / 2) ^ n * max 0 (2 - dist x (a n) / infDist x A)

/-- The total weight `Λ = ∑ₙ λₙ`. -/
noncomputable def total (x : K) : ℝ := ∑' n, lam A a n x

theorem lam_nonneg (n : ℕ) (x : K) : 0 ≤ lam A a n x :=
  mul_nonneg (by positivity) (le_max_left _ _)

theorem lam_le (n : ℕ) (x : K) : lam A a n x ≤ 2 * ((1 : ℝ) / 2) ^ n := by
  have h : max 0 (2 - dist x (a n) / infDist x A) ≤ 2 :=
    max_le (by norm_num) (by
      have : 0 ≤ dist x (a n) / infDist x A := div_nonneg dist_nonneg infDist_nonneg
      linarith)
  calc lam A a n x ≤ ((1 : ℝ) / 2) ^ n * 2 := mul_le_mul_of_nonneg_left h (by positivity)
    _ = _ := mul_comm _ _

theorem summable_lam (x : K) : Summable fun n => lam A a n x :=
  Summable.of_nonneg_of_le (fun n => lam_nonneg A a n x) (fun n => lam_le A a n x)
    (summable_geometric_two.mul_left 2)

/-- If `λₙ(x) > 0` for `x ∉ A` then `dist(x, aₙ) < 2 δ(x)`. -/
theorem dist_lt_of_lam_pos {x : K} (hx : 0 < infDist x A) {n : ℕ} (h : 0 < lam A a n x) :
    dist x (a n) < 2 * infDist x A := by
  have h1 : 0 < max 0 (2 - dist x (a n) / infDist x A) := by
    by_contra hcon
    have : lam A a n x = 0 := by
      have h0 : max 0 (2 - dist x (a n) / infDist x A) = 0 :=
        le_antisymm (not_lt.1 hcon) (le_max_left _ _)
      simp [lam, h0]
    linarith
  have h2 : 0 < 2 - dist x (a n) / infDist x A := by
    rcases lt_max_iff.1 h1 with h | h
    · exact absurd h (lt_irrefl _)
    · exact h
  rw [sub_pos, div_lt_iff₀ hx] at h2
  linarith

variable {A a}

theorem total_pos {x : K} (hA : IsClosed A) (hne : A.Nonempty) (hx : x ∉ A)
    (hd : A ⊆ closure (range a)) : 0 < total A a x := by
  have hδ : 0 < infDist x A := (hA.notMem_iff_infDist_pos hne).1 hx
  obtain ⟨a₀, ha₀, hxa₀⟩ := (infDist_lt_iff hne).1 (show infDist x A < 5 / 4 * infDist x A by
    linarith)
  obtain ⟨b, ⟨n, rfl⟩, hb⟩ := Metric.mem_closure_iff.1 (hd ha₀) (infDist x A / 2) (by positivity)
  have hdist : dist x (a n) < 2 * infDist x A := by
    calc dist x (a n) ≤ dist x a₀ + dist a₀ (a n) := dist_triangle _ _ _
      _ < 5 / 4 * infDist x A + infDist x A / 2 := add_lt_add hxa₀ hb
      _ < 2 * infDist x A := by linarith
  have hpos : 0 < lam A a n x := by
    refine mul_pos (by positivity) (lt_max_of_lt_right ?_)
    rw [sub_pos, div_lt_iff₀ hδ]
    linarith
  exact lt_of_lt_of_le hpos
    ((summable_lam A a x).le_tsum n fun j _ => lam_nonneg A a j x)

/-- The weighted average `(∑ₙ λₙ(x) φₙ) / Λ(x)` of a bounded sequence. -/
noncomputable def avg (A : Set K) (a : ℕ → K) (φ : ℕ → ℝ) (x : K) : ℝ :=
  (∑' n, lam A a n x * φ n) / total A a x

theorem summable_lam_mul (x : K) {φ : ℕ → ℝ} {M : ℝ} (hφ : ∀ n, |φ n| ≤ M) :
    Summable fun n => lam A a n x * φ n := by
  refine Summable.of_norm_bounded ((summable_lam A a x).mul_right M) fun n => ?_
  rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (lam_nonneg A a n x)]
  exact mul_le_mul_of_nonneg_left (hφ n) (lam_nonneg A a n x)

theorem abs_avg_le {x : K} (hx : 0 < total A a x) {φ : ℕ → ℝ} {M : ℝ} (hφ : ∀ n, |φ n| ≤ M) :
    |avg A a φ x| ≤ M := by
  have hM : 0 ≤ M := (abs_nonneg _).trans (hφ 0)
  rw [avg, abs_div, abs_of_pos hx, div_le_iff₀ hx]
  have := tsum_of_norm_bounded ((summable_lam A a x).hasSum.mul_right M) (f := fun n =>
    lam A a n x * φ n) fun n => by
      rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (lam_nonneg A a n x)]
      exact mul_le_mul_of_nonneg_left (hφ n) (lam_nonneg A a n x)
  rw [Real.norm_eq_abs] at this
  rw [total] at hx ⊢
  linarith

theorem avg_add {x : K} {φ ψ : ℕ → ℝ} {M : ℝ} (hφ : ∀ n, |φ n| ≤ M) (hψ : ∀ n, |ψ n| ≤ M) :
    avg A a (φ + ψ) x = avg A a φ x + avg A a ψ x := by
  rw [avg, avg, avg, ← add_div]
  congr 1
  rw [← (summable_lam_mul x hφ).tsum_add (summable_lam_mul x hψ)]
  simp [mul_add]

theorem avg_smul {x : K} (c : ℝ) (φ : ℕ → ℝ) : avg A a (c • φ) x = c * avg A a φ x := by
  rw [avg, avg, ← mul_div_assoc, ← tsum_mul_left]
  congr 1
  refine tsum_congr fun n => ?_
  simp only [Pi.smul_apply, smul_eq_mul]
  ring

theorem avg_const {x : K} (hx : 0 < total A a x) (c : ℝ) : avg A a (fun _ => c) x = c := by
  rw [avg, div_eq_iff hx.ne']
  simp_rw [mul_comm (lam A a _ x) c]
  rw [tsum_mul_left]
  rfl

theorem avg_sub_const {x : K} (hx : 0 < total A a x) {φ : ℕ → ℝ} {M : ℝ} (hφ : ∀ n, |φ n| ≤ M)
    (c : ℝ) : avg A a φ x - c = (∑' n, lam A a n x * (φ n - c)) / total A a x := by
  have h1 : Summable fun n => lam A a n x * φ n := summable_lam_mul x hφ
  have h2 : Summable fun n => lam A a n x * c := (summable_lam A a x).mul_right c
  simp_rw [mul_sub]
  rw [h1.tsum_sub h2, tsum_mul_right, sub_div, avg]
  congr 1
  change c = total A a x * c / total A a x
  field_simp

theorem continuousOn_lam (hA : IsClosed A) (hne : A.Nonempty) (n : ℕ) :
    ContinuousOn (lam A a n) Aᶜ := by
  have hδ : ∀ x ∈ Aᶜ, infDist x A ≠ 0 := fun x hx => ((hA.notMem_iff_infDist_pos hne).1 hx).ne'
  unfold lam
  refine continuousOn_const.mul (ContinuousOn.sup continuousOn_const
    (continuousOn_const.sub ?_))
  exact ContinuousOn.div (continuous_id.dist continuous_const).continuousOn
    (continuous_infDist_pt A).continuousOn hδ

theorem continuousOn_total (hA : IsClosed A) (hne : A.Nonempty) :
    ContinuousOn (total A a) Aᶜ :=
  continuousOn_tsum (fun n => continuousOn_lam hA hne n) (summable_geometric_two.mul_left 2)
    fun n x _ => by
      rw [Real.norm_eq_abs, abs_of_nonneg (lam_nonneg A a n x)]
      exact lam_le A a n x

theorem continuousOn_avg (hA : IsClosed A) (hne : A.Nonempty) (hd : A ⊆ closure (range a))
    {φ : ℕ → ℝ} {M : ℝ} (hφ : ∀ n, |φ n| ≤ M) : ContinuousOn (avg A a φ) Aᶜ := by
  have hM : 0 ≤ M := (abs_nonneg _).trans (hφ 0)
  refine ContinuousOn.div ?_ (continuousOn_total hA hne) fun x hx =>
    (total_pos hA hne hx hd).ne'
  refine continuousOn_tsum (u := fun n => 2 * ((1 : ℝ) / 2) ^ n * M)
    (fun n => (continuousOn_lam hA hne n).mul continuousOn_const)
    ((summable_geometric_two.mul_left 2).mul_right M) fun n x _ => ?_
  rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (lam_nonneg A a n x)]
  exact mul_le_mul (lam_le A a n x) (hφ n) (abs_nonneg _) (by positivity)

/-- The extension of `f : C(A, ℝ)` to `K`, by the Dugundji-type formula. -/
noncomputable def extFun (ha : ∀ n, a n ∈ A) (f : C(A, ℝ)) (x : K) : ℝ := by
  classical
  exact if hx : x ∈ A then f ⟨x, hx⟩ else avg A a (fun n => f ⟨a n, ha n⟩) x

theorem extFun_of_mem (ha : ∀ n, a n ∈ A) (f : C(A, ℝ)) {x : K} (hx : x ∈ A) :
    extFun ha f x = f ⟨x, hx⟩ := by
  simp [extFun, hx]

theorem extFun_of_notMem (ha : ∀ n, a n ∈ A) (f : C(A, ℝ)) {x : K} (hx : x ∉ A) :
    extFun ha f x = avg A a (fun n => f ⟨a n, ha n⟩) x := by
  simp [extFun, hx]

theorem abs_extFun_le (hA : IsClosed A) (hne : A.Nonempty) (hd : A ⊆ closure (range a))
    (ha : ∀ n, a n ∈ A) (f : C(A, ℝ)) {M : ℝ} (hM : ∀ b : A, |f b| ≤ M) (x : K) :
    |extFun ha f x| ≤ M := by
  by_cases hx : x ∈ A
  · rw [extFun_of_mem ha f hx]
    exact hM _
  · rw [extFun_of_notMem ha f hx]
    exact abs_avg_le (total_pos hA hne hx hd) fun n => hM _

theorem continuous_extFun (hA : IsClosed A) (hne : A.Nonempty) (hd : A ⊆ closure (range a))
    (ha : ∀ n, a n ∈ A) (f : C(A, ℝ)) {M : ℝ} (hM : ∀ b : A, |f b| ≤ M) :
    Continuous (extFun ha f) := by
  refine continuous_iff_continuousAt.2 fun x₀ => ?_
  by_cases hx₀ : x₀ ∈ A
  · rw [Metric.continuousAt_iff]
    intro ε hε
    obtain ⟨η, hη, hf⟩ := Metric.continuousAt_iff.1
      (f.continuous.continuousAt (x := (⟨x₀, hx₀⟩ : A))) (ε / 2) (half_pos hε)
    refine ⟨η / 3, by positivity, fun {x} hx => ?_⟩
    rw [extFun_of_mem ha f hx₀]
    by_cases hxA : x ∈ A
    · rw [extFun_of_mem ha f hxA]
      have h := hf (x := ⟨x, hxA⟩) (by rw [Subtype.dist_eq]; linarith)
      linarith
    · rw [extFun_of_notMem ha f hxA]
      have hpos := total_pos hA hne hxA hd
      have hδ : 0 < infDist x A := (hA.notMem_iff_infDist_pos hne).1 hxA
      have hle : infDist x A ≤ dist x x₀ := infDist_le_dist_of_mem hx₀
      have hφ : ∀ n, |f ⟨a n, ha n⟩| ≤ M := fun n => hM _
      have key : ∀ n, |lam A a n x * (f ⟨a n, ha n⟩ - f ⟨x₀, hx₀⟩)| ≤ lam A a n x * (ε / 2) := by
        intro n
        rcases (lam_nonneg A a n x).eq_or_lt with h0 | hp
        · rw [← h0]; simp
        · have h1 := dist_lt_of_lam_pos A a hδ hp
          have h2 : dist (⟨a n, ha n⟩ : A) ⟨x₀, hx₀⟩ < η := by
            rw [Subtype.dist_eq]
            calc dist (a n) x₀ ≤ dist (a n) x + dist x x₀ := dist_triangle _ _ _
              _ < η := by rw [dist_comm (a n) x]; linarith
          have h3 := hf h2
          rw [Real.dist_eq] at h3
          rw [abs_mul, abs_of_nonneg (lam_nonneg A a n x)]
          exact mul_le_mul_of_nonneg_left h3.le (lam_nonneg A a n x)
      have hsum := tsum_of_norm_bounded (f := fun n => lam A a n x * (f ⟨a n, ha n⟩ - f ⟨x₀, hx₀⟩))
        ((summable_lam A a x).hasSum.mul_right (ε / 2)) fun n => by
          rw [Real.norm_eq_abs]; exact key n
      rw [Real.norm_eq_abs] at hsum
      change _ ≤ total A a x * (ε / 2) at hsum
      rw [Real.dist_eq, avg_sub_const hpos hφ, abs_div, abs_of_pos hpos, div_lt_iff₀ hpos]
      have : total A a x * (ε / 2) < ε * total A a x := by nlinarith
      linarith
  · have hcont : ContinuousOn (extFun ha f) Aᶜ :=
      (continuousOn_avg hA hne hd (M := M) fun n => hM _).congr fun x hx =>
        extFun_of_notMem ha f hx
    exact hcont.continuousAt (hA.isOpen_compl.mem_nhds hx₀)

end Dugundji

open Dugundji in
/-- **Dugundji-type extension operator.** If `A` is a nonempty closed subset of a compact metric
space `K`, there is a linear extension operator `E : C(A, ℝ) →L C(K, ℝ)` of norm at most `1`,
with `(E f)|_A = f`. -/
theorem exists_extensionOperator {K : Type*} [MetricSpace K] [CompactSpace K] {A : Set K}
    [CompactSpace A] (hA : IsClosed A) (hne : A.Nonempty) :
    ∃ E : C(A, ℝ) →L[ℝ] C(K, ℝ), ‖E‖ ≤ 1 ∧ ∀ (f : C(A, ℝ)) (x : A), E f x = f x := by
  have : Nonempty A := hne.to_subtype
  obtain ⟨u, hu⟩ := TopologicalSpace.exists_dense_seq A
  set a : ℕ → K := fun n => (u n : K) with ha_def
  have ha : ∀ n, a n ∈ A := fun n => (u n).property
  have hd : A ⊆ closure (range a) := by
    intro y hy
    have h1 : (⟨y, hy⟩ : A) ∈ closure (range u) := by rw [hu.closure_range]; trivial
    rw [Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image] at h1
    have h2 : (Subtype.val : A → K) '' range u = range a := by
      rw [← range_comp]; rfl
    rw [h2] at h1
    exact h1
  have hbound : ∀ (f : C(A, ℝ)) (b : A), |f b| ≤ ‖f‖ := fun f b => by
    simpa using f.norm_coe_le_norm b
  let L : C(A, ℝ) →ₗ[ℝ] C(K, ℝ) :=
    { toFun := fun f => ⟨extFun ha f, continuous_extFun hA hne hd ha f (hbound f)⟩
      map_add' := fun f g => by
        ext x
        change extFun ha (f + g) x = extFun ha f x + extFun ha g x
        by_cases hx : x ∈ A
        · simp only [extFun_of_mem ha _ hx]; rfl
        · simp only [extFun_of_notMem ha _ hx]
          exact avg_add (M := ‖f‖ + ‖g‖)
            (fun n => (hbound f _).trans (le_add_of_nonneg_right (norm_nonneg g)))
            (fun n => (hbound g _).trans (le_add_of_nonneg_left (norm_nonneg f)))
      map_smul' := fun c f => by
        ext x
        change extFun ha (c • f) x = c * extFun ha f x
        by_cases hx : x ∈ A
        · simp only [extFun_of_mem ha _ hx]; rfl
        · simp only [extFun_of_notMem ha _ hx]
          exact avg_smul c _ }
  refine ⟨L.mkContinuous 1 fun f => ?_, LinearMap.mkContinuous_norm_le _ zero_le_one _, ?_⟩
  · rw [one_mul]
    refine (ContinuousMap.norm_le _ (norm_nonneg _)).2 fun x => ?_
    rw [Real.norm_eq_abs]
    exact abs_extFun_le hA hne hd ha f (hbound f) x
  · intro f x
    exact extFun_of_mem ha f x.property

/-- If `s : A → K` is a continuous injection of a nonempty compact space into a compact metrizable
space then `C(A, ℝ)` is a complemented subspace of `C(K, ℝ)`. -/
theorem hasComplementedEmbedding_of_injective {A K : Type*} [TopologicalSpace A] [CompactSpace A]
    [Nonempty A] [TopologicalSpace K] [CompactSpace K] [TopologicalSpace.MetrizableSpace K]
    (s : C(A, K)) (hs : Function.Injective s) :
    HasComplementedEmbedding ℝ C(A, ℝ) C(K, ℝ) := by
  let _ : MetricSpace K := TopologicalSpace.metrizableSpaceMetric K
  have hemb : Topology.IsClosedEmbedding s := s.continuous.isClosedEmbedding hs
  have : CompactSpace (range s) := isCompact_iff_compactSpace.1 (isCompact_range s.continuous)
  obtain ⟨E, -, hE⟩ := exists_extensionOperator (K := K) hemb.isClosed_range
    (Set.range_nonempty s)
  let e : A ≃ₜ range s := hemb.isEmbedding.toHomeomorph
  refine ⟨ComplementedEmbedding.ofExtension s (E.comp (compCLM e.symm.toContinuousMap)) ?_⟩
  intro f
  ext x
  have h := hE (f.comp e.symm.toContinuousMap) ⟨s x, mem_range_self x⟩
  change E (f.comp e.symm.toContinuousMap) (s x) = f x
  rw [show s x = ((⟨s x, mem_range_self x⟩ : range s) : K) from rfl, h]
  change f (e.symm ⟨s x, mem_range_self x⟩) = f x
  congr 1
  exact e.symm_apply_apply x

end BanachCK

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.BanachCK.MilutinDigits
section _Consolidated_006

/-!
# Redundant binary digits with a partition of unity (one coordinate of Miljutin's map)

This file is the one-coordinate part of the construction of Miljutin's surjection
`(ℕ → Fin 3) → (ℕ → [0, 1])` with a regular averaging operator
(`TopologyByExample.Theorems.BanachCK.MilutinAveraging`).

A point `t ∈ [0, 1]` is written as `t = ψ d = ∑ₖ dₖ 2^{-(k+2)}` with digits `dₖ ∈ {0, 1, 2}`: a
*redundant binary expansion* (so a point generally has many digit sequences). Three continuous
weights `p₀, p₁, p₂ : ℝ → [0, 1]` form a partition of unity with
`p_j(s) > 0 → 2 s - j/2 ∈ [0, 1]` for `s ∈ [0, 1]`. Along a digit sequence `d` the *state*
`sₖ(d, t) = 2^k (t - ψₖ d)` evolves by `s_{k+1} = 2 sₖ - dₖ/2`, and the *weight* of the first `m`
digits is `w_m(d, t) = ∏_{k < m} p_{dₖ}(sₖ(d, t))`.

## Main results

* `digitWeight_sum`: the weights sum to `1`.
* `digitState_mem_Icc_of_good`: if all factors of `w_m(d, t)` are positive, every state up to `m`
  lies in `[0, 1]`.
* `abs_digitValue_sub_le`: if `w_m(d, t) > 0`, `t ∈ [0, 1]` and `d'` agrees with `d` below `m`, then
  `|ψ d' - t| ≤ 2^{-m}`.
* `exists_digit_continuation`: if `w_m(d, t) > 0` there is `d'` agreeing with `d` below `m` with
  `ψ d' = t`. In particular `ψ` maps onto `[0, 1]`.
* `continuous_digitValue`: `ψ` is continuous for the product topology.

## References

The construction is an elementary write-up of the digit bookkeeping behind Miljutin's lemma; see
S. Z. Ditor, *On a lemma of Milutin concerning averaging operators in continuous function spaces*,
Trans. Amer. Math. Soc. 149 (1970), 443–452.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Finset Set Topology

namespace TopologyByExample

namespace BanachCK

namespace Milutin

noncomputable section

/-- Clamping to `[0, 1]`. -/
def clamp01 (y : ℝ) : ℝ := max 0 (min 1 y)

theorem continuous_clamp01 : Continuous clamp01 := by
  unfold clamp01; fun_prop

theorem clamp01_nonneg (y : ℝ) : 0 ≤ clamp01 y := le_max_left _ _

theorem clamp01_le_one (y : ℝ) : clamp01 y ≤ 1 :=
  max_le zero_le_one (min_le_left _ _)

theorem clamp01_pos_iff {y : ℝ} : 0 < clamp01 y ↔ 0 < y := by
  simp [clamp01]

/-- The three digit weights: a continuous partition of unity on `ℝ`. -/
def digitWeight : Fin 3 → ℝ → ℝ
  | 0 => fun s => clamp01 (3 - 8 * s)
  | 1 => fun s => clamp01 (min (8 * s - 2) (6 - 8 * s))
  | 2 => fun s => clamp01 (8 * s - 5)

theorem continuous_digitWeight (j : Fin 3) : Continuous (digitWeight j) := by
  fin_cases j <;> simp only [digitWeight] <;> exact continuous_clamp01.comp (by fun_prop)

theorem digitWeight_nonneg (j : Fin 3) (s : ℝ) : 0 ≤ digitWeight j s := by
  fin_cases j <;> exact clamp01_nonneg _

theorem digitWeight_le_one (j : Fin 3) (s : ℝ) : digitWeight j s ≤ 1 := by
  fin_cases j <;> exact clamp01_le_one _

/-- The three weights sum to `1` everywhere. -/
theorem digitWeight_sum (s : ℝ) : ∑ j, digitWeight j s = 1 := by
  simp only [Fin.sum_univ_succ, Finset.univ_eq_empty, Fin.succ_zero_eq_one, Finset.sum_empty,
    add_zero, Fin.succ_one_eq_two]
  simp only [digitWeight, clamp01, max_def, min_def]
  split_ifs <;> linarith

theorem digitWeight_zero_pos_iff {s : ℝ} : 0 < digitWeight 0 s ↔ s < 3 / 8 := by
  simp only [digitWeight, clamp01_pos_iff]
  constructor <;> intro h <;> linarith

theorem digitWeight_one_pos_iff {s : ℝ} : 0 < digitWeight 1 s ↔ 1 / 4 < s ∧ s < 3 / 4 := by
  simp only [digitWeight, clamp01_pos_iff, lt_min_iff]
  constructor <;> rintro ⟨h, h'⟩ <;> constructor <;> linarith

theorem digitWeight_two_pos_iff {s : ℝ} : 0 < digitWeight 2 s ↔ 5 / 8 < s := by
  simp only [digitWeight, clamp01_pos_iff]
  constructor <;> intro h <;> linarith

/-- The affine map `s ↦ 2 s - j / 2` sending the support of the `j`-th weight into `[0, 1]`. -/
def digitShift (j : Fin 3) (s : ℝ) : ℝ := 2 * s - ((j : ℕ) : ℝ) / 2

theorem continuous_digitShift (j : Fin 3) : Continuous (digitShift j) := by
  unfold digitShift; fun_prop

/-- On `[0, 1]`, where the `j`-th weight is positive the shifted state is again in `[0, 1]`. -/
theorem digitShift_mem_Icc {j : Fin 3} {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1)
    (h : 0 < digitWeight j s) : digitShift j s ∈ Icc (0 : ℝ) 1 := by
  obtain ⟨h0, h1⟩ := hs
  fin_cases j
  · have := digitWeight_zero_pos_iff.1 h
    simp only [digitShift, Set.mem_Icc]
    norm_num
    constructor <;> linarith
  · obtain ⟨ha, hb⟩ := digitWeight_one_pos_iff.1 h
    simp only [digitShift, Set.mem_Icc]
    norm_num
    constructor <;> linarith
  · have := digitWeight_two_pos_iff.1 h
    simp only [digitShift, Set.mem_Icc]
    norm_num
    constructor <;> linarith

/-- A digit whose weight is positive at `s`, chosen for every real `s`. -/
def digitChoice (s : ℝ) : Fin 3 := if s < 3 / 8 then 0 else if s ≤ 5 / 8 then 1 else 2

theorem digitWeight_digitChoice_pos (s : ℝ) : 0 < digitWeight (digitChoice s) s := by
  by_cases h1 : s < 3 / 8
  · have : digitChoice s = 0 := by simp [digitChoice, h1]
    rw [this]
    exact digitWeight_zero_pos_iff.2 h1
  · by_cases h2 : s ≤ 5 / 8
    · have : digitChoice s = 1 := by simp [digitChoice, h1, h2]
      rw [this]
      exact digitWeight_one_pos_iff.2 ⟨by linarith [not_lt.1 h1], by linarith⟩
    · have : digitChoice s = 2 := by simp [digitChoice, h1, h2]
      rw [this]
      exact digitWeight_two_pos_iff.2 (not_le.1 h2)

/-! ### States, partial sums and values -/

/-- The state `sₖ(d, t)`: `s₀ = t`, `s_{k+1} = 2 sₖ - dₖ/2`. -/
def digitState (d : ℕ → Fin 3) (t : ℝ) : ℕ → ℝ
  | 0 => t
  | k + 1 => digitShift (d k) (digitState d t k)

@[simp] theorem digitState_zero (d : ℕ → Fin 3) (t : ℝ) : digitState d t 0 = t := rfl

theorem digitState_succ (d : ℕ → Fin 3) (t : ℝ) (k : ℕ) :
    digitState d t (k + 1) = digitShift (d k) (digitState d t k) := rfl

theorem continuous_digitState (d : ℕ → Fin 3) (k : ℕ) : Continuous fun t => digitState d t k := by
  induction k with
  | zero => exact continuous_id
  | succ k ih => exact (continuous_digitShift (d k)).comp ih

/-- The state at `n` only depends on the digits below `n`. -/
theorem digitState_congr {d d' : ℕ → Fin 3} (t : ℝ) {n : ℕ} (h : ∀ k < n, d k = d' k) :
    digitState d t n = digitState d' t n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [digitState_succ, digitState_succ, h n (Nat.lt_succ_self n),
      ih fun k hk => h k (Nat.lt_succ_of_lt hk)]

/-- The weight of the first `m` digits: `w_m(d, t) = ∏_{k < m} p_{dₖ}(sₖ(d, t))`. -/
def digitProd (d : ℕ → Fin 3) (t : ℝ) (m : ℕ) : ℝ :=
  ∏ k ∈ range m, digitWeight (d k) (digitState d t k)

theorem digitProd_nonneg (d : ℕ → Fin 3) (t : ℝ) (m : ℕ) : 0 ≤ digitProd d t m :=
  prod_nonneg fun _ _ => digitWeight_nonneg _ _

/-- Every factor of `w_m(d, t)` is positive. -/
def DigitGood (d : ℕ → Fin 3) (t : ℝ) (m : ℕ) : Prop :=
  ∀ k < m, 0 < digitWeight (d k) (digitState d t k)

theorem digitProd_pos_iff {d : ℕ → Fin 3} {t : ℝ} {m : ℕ} :
    0 < digitProd d t m ↔ DigitGood d t m := by
  refine ⟨fun h k hk => ?_, fun h => prod_pos fun k hk => h k (mem_range.1 hk)⟩
  by_contra hcon
  have h0 : digitWeight (d k) (digitState d t k) = 0 :=
    le_antisymm (not_lt.1 hcon) (digitWeight_nonneg _ _)
  have h1 : digitProd d t m = 0 :=
    prod_eq_zero (f := fun k => digitWeight (d k) (digitState d t k)) (mem_range.2 hk) h0
  exact absurd h (by rw [h1]; exact lt_irrefl 0)

theorem DigitGood.mono {d : ℕ → Fin 3} {t : ℝ} {m n : ℕ} (h : DigitGood d t m) (hnm : n ≤ m) :
    DigitGood d t n := fun k hk => h k (lt_of_lt_of_le hk hnm)

theorem DigitGood.congr {d d' : ℕ → Fin 3} {t : ℝ} {m : ℕ} (h : DigitGood d t m)
    (hd : ∀ k < m, d k = d' k) : DigitGood d' t m := fun k hk => by
  rw [← hd k hk, ← digitState_congr t fun j hj => hd j (lt_trans hj hk)]
  exact h k hk

theorem digitProd_congr {d d' : ℕ → Fin 3} (t : ℝ) {m : ℕ} (hd : ∀ k < m, d k = d' k) :
    digitProd d t m = digitProd d' t m :=
  prod_congr rfl fun k hk => by
    have hk' := mem_range.1 hk
    rw [← hd k hk', digitState_congr t fun j hj => hd j (lt_trans hj hk')]

/-- (V1.) If all factors of `w_m(d, t)` are positive and `t ∈ [0, 1]`, then every state up to `m`
is in `[0, 1]`. -/
theorem digitState_mem_Icc_of_good {d : ℕ → Fin 3} {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) {m : ℕ}
    (h : DigitGood d t m) : ∀ k ≤ m, digitState d t k ∈ Icc (0 : ℝ) 1 := by
  intro k
  induction k with
  | zero => intro _; exact ht
  | succ k ih =>
    intro hk
    exact digitShift_mem_Icc (ih (Nat.le_of_succ_le hk)) (h k (Nat.lt_of_succ_le hk))

/-- The partial value `ψₖ d = ∑_{l<k} dₗ 2^{-(l+2)}`. -/
def digitPartial (d : ℕ → Fin 3) (k : ℕ) : ℝ :=
  ∑ l ∈ range k, ((d l : ℕ) : ℝ) * ((1 : ℝ) / 2) ^ (l + 2)

/-- The value `ψ d = ∑ₗ dₗ 2^{-(l+2)}` of a digit sequence. -/
def digitValue (d : ℕ → Fin 3) : ℝ :=
  ∑' l, ((d l : ℕ) : ℝ) * ((1 : ℝ) / 2) ^ (l + 2)

theorem digitTerm_nonneg (d : ℕ → Fin 3) (l : ℕ) :
    0 ≤ ((d l : ℕ) : ℝ) * ((1 : ℝ) / 2) ^ (l + 2) := by positivity

theorem digitTerm_le (d : ℕ → Fin 3) (l : ℕ) :
    ((d l : ℕ) : ℝ) * ((1 : ℝ) / 2) ^ (l + 2) ≤ ((1 : ℝ) / 2) ^ (l + 1) := by
  have h : ((d l : ℕ) : ℝ) ≤ 2 := by
    have := (d l).isLt
    exact_mod_cast Nat.lt_succ_iff.1 this
  calc ((d l : ℕ) : ℝ) * ((1 : ℝ) / 2) ^ (l + 2) ≤ 2 * ((1 : ℝ) / 2) ^ (l + 2) :=
        mul_le_mul_of_nonneg_right h (by positivity)
    _ = ((1 : ℝ) / 2) ^ (l + 1) := by ring

theorem summable_digitTerm (d : ℕ → Fin 3) :
    Summable fun l => ((d l : ℕ) : ℝ) * ((1 : ℝ) / 2) ^ (l + 2) := by
  refine Summable.of_nonneg_of_le (digitTerm_nonneg d) (digitTerm_le d) ?_
  simpa [pow_succ] using summable_geometric_two.mul_right ((1 : ℝ) / 2)

/-- The tail `∑_{l ≥ m} dₗ 2^{-(l+2)}`. -/
def digitTail (d : ℕ → Fin 3) (m : ℕ) : ℝ :=
  ∑' l, ((d (l + m) : ℕ) : ℝ) * ((1 : ℝ) / 2) ^ (l + m + 2)

theorem digitPartial_add_digitTail (d : ℕ → Fin 3) (m : ℕ) :
    digitPartial d m + digitTail d m = digitValue d :=
  (summable_digitTerm d).sum_add_tsum_nat_add m

theorem digitTail_nonneg (d : ℕ → Fin 3) (m : ℕ) : 0 ≤ digitTail d m :=
  tsum_nonneg fun l => digitTerm_nonneg d (l + m)

theorem digitTail_le (d : ℕ → Fin 3) (m : ℕ) : digitTail d m ≤ ((1 : ℝ) / 2) ^ m := by
  have hs : Summable fun l : ℕ => ((1 : ℝ) / 2) ^ l * ((1 : ℝ) / 2) ^ (m + 1) :=
    summable_geometric_two.mul_right _
  calc digitTail d m ≤ ∑' l : ℕ, ((1 : ℝ) / 2) ^ l * ((1 : ℝ) / 2) ^ (m + 1) := by
        refine Summable.tsum_le_tsum (fun l => ?_) ((summable_nat_add_iff m).2
          (summable_digitTerm d)) hs
        calc ((d (l + m) : ℕ) : ℝ) * ((1 : ℝ) / 2) ^ (l + m + 2)
            ≤ ((1 : ℝ) / 2) ^ (l + m + 1) := digitTerm_le d (l + m)
          _ = ((1 : ℝ) / 2) ^ l * ((1 : ℝ) / 2) ^ (m + 1) := by ring
    _ = ((1 : ℝ) / 2) ^ m := by
        rw [tsum_mul_right, tsum_geometric_two]; ring

theorem digitValue_nonneg (d : ℕ → Fin 3) : 0 ≤ digitValue d :=
  tsum_nonneg (digitTerm_nonneg d)

theorem digitValue_le_one (d : ℕ → Fin 3) : digitValue d ≤ 1 := by
  have := digitTail_le d 0
  have h0 : digitPartial d 0 = 0 := by simp [digitPartial]
  have := digitPartial_add_digitTail d 0
  simp only [pow_zero] at *
  linarith

theorem digitValue_mem_Icc (d : ℕ → Fin 3) : digitValue d ∈ Icc (0 : ℝ) 1 :=
  ⟨digitValue_nonneg d, digitValue_le_one d⟩

theorem digitPartial_congr {d d' : ℕ → Fin 3} {m : ℕ} (h : ∀ k < m, d k = d' k) :
    digitPartial d m = digitPartial d' m :=
  sum_congr rfl fun l hl => by rw [h l (mem_range.1 hl)]

/-- The closed form of the state: `sₖ(d, t) = 2^k (t - ψₖ d)`. -/
theorem digitState_eq (d : ℕ → Fin 3) (t : ℝ) (k : ℕ) :
    digitState d t k = 2 ^ k * (t - digitPartial d k) := by
  induction k with
  | zero => simp [digitPartial]
  | succ k ih =>
    have e : (2 : ℝ) ^ k * ((1 : ℝ) / 2) ^ k = 1 := by rw [← mul_pow]; norm_num
    rw [digitState_succ, ih, digitShift]
    simp only [digitPartial, sum_range_succ]
    linear_combination (((d k : ℕ) : ℝ) / 2) * e

/-- The value is continuous in the digits (for the product topology on `ℕ → Fin 3`). -/
theorem continuous_digitValue : Continuous digitValue := by
  refine continuous_tsum (u := fun l => ((1 : ℝ) / 2) ^ (l + 1)) (fun l => ?_) ?_ ?_
  · have : Continuous fun d : ℕ → Fin 3 => d l := continuous_apply l
    exact (continuous_of_discreteTopology (f := fun j : Fin 3 => ((j : ℕ) : ℝ))).comp this
      |>.mul continuous_const
  · simpa [pow_succ] using summable_geometric_two.mul_right ((1 : ℝ) / 2)
  · intro l d
    rw [Real.norm_eq_abs, abs_of_nonneg (digitTerm_nonneg d l)]
    exact digitTerm_le d l

/-- (V2.) If `w_m(d, t) > 0`, `t ∈ [0, 1]` and `d'` agrees with `d` below `m`, then
`|ψ d' - t| ≤ 2^{-m}`. -/
theorem abs_digitValue_sub_le {d d' : ℕ → Fin 3} {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) {m : ℕ}
    (h : DigitGood d t m) (hd : ∀ k < m, d k = d' k) :
    |digitValue d' - t| ≤ ((1 : ℝ) / 2) ^ m := by
  have hs := digitState_mem_Icc_of_good ht h m le_rfl
  have hs' : digitState d t m = 2 ^ m * (t - digitPartial d m) := digitState_eq d t m
  have hm : (0 : ℝ) < 2 ^ m := by positivity
  have hhalf : ((1 : ℝ) / 2) ^ m * 2 ^ m = 1 := by rw [← mul_pow]; norm_num
  have h1 : 0 ≤ t - digitPartial d m := by
    by_contra hneg
    have : 2 ^ m * (t - digitPartial d m) < 0 := mul_neg_of_pos_of_neg hm (not_le.1 hneg)
    linarith [hs.1]
  have h2 : t - digitPartial d m ≤ ((1 : ℝ) / 2) ^ m := by
    have : 2 ^ m * (t - digitPartial d m) ≤ 1 := hs' ▸ hs.2
    have h3 : (t - digitPartial d m) = ((1 : ℝ) / 2) ^ m * (2 ^ m * (t - digitPartial d m)) := by
      rw [← mul_assoc, hhalf, one_mul]
    rw [h3]
    calc _ ≤ ((1 : ℝ) / 2) ^ m * 1 :=
          mul_le_mul_of_nonneg_left this (by positivity)
      _ = _ := mul_one _
  have h4 := digitPartial_add_digitTail d' m
  rw [digitPartial_congr (fun k hk => (hd k hk).symm)] at h4
  have h5 := digitTail_nonneg d' m
  have h6 := digitTail_le d' m
  rw [abs_le]
  constructor <;> linarith

/-! ### Greedy continuation -/

/-- The states of the greedy continuation, indexed from `m`: `S₀ = s_m(d, t)` and
`S_{j+1} = 2 S_j - c_j/2` where `c_j = digitChoice S_j`. -/
def greedyState (d : ℕ → Fin 3) (t : ℝ) (m : ℕ) : ℕ → ℝ
  | 0 => digitState d t m
  | j + 1 => digitShift (digitChoice (greedyState d t m j)) (greedyState d t m j)

/-- The greedy continuation of the digits of `d` below `m`. -/
def greedyDigits (d : ℕ → Fin 3) (t : ℝ) (m : ℕ) (k : ℕ) : Fin 3 :=
  if k < m then d k else digitChoice (greedyState d t m (k - m))

theorem greedyDigits_of_lt (d : ℕ → Fin 3) (t : ℝ) {m k : ℕ} (hk : k < m) :
    greedyDigits d t m k = d k := by simp [greedyDigits, hk]

/-- The states of the continuation, from index `m` on, are the `greedyState`s. -/
theorem digitState_greedyDigits (d : ℕ → Fin 3) (t : ℝ) (m j : ℕ) :
    digitState (greedyDigits d t m) t (m + j) = greedyState d t m j := by
  induction j with
  | zero =>
    exact digitState_congr t fun k hk => greedyDigits_of_lt d t hk
  | succ j ih =>
    rw [← add_assoc, digitState_succ, ih]
    have : greedyDigits d t m (m + j) = digitChoice (greedyState d t m j) := by
      unfold greedyDigits
      simp
    rw [this]
    rfl

theorem digitGood_greedyDigits {d : ℕ → Fin 3} {t : ℝ} {m : ℕ} (h : DigitGood d t m) (n : ℕ) :
    DigitGood (greedyDigits d t m) t n := by
  intro k hk
  by_cases hkm : k < m
  · rw [greedyDigits_of_lt d t hkm, digitState_congr t (d' := d) fun j hj =>
      greedyDigits_of_lt d t (lt_trans hj hkm)]
    exact h k hkm
  · obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le (not_lt.1 hkm)
    rw [digitState_greedyDigits]
    have : greedyDigits d t m (m + j) = digitChoice (greedyState d t m j) := by
      unfold greedyDigits
      simp
    rw [this]
    exact digitWeight_digitChoice_pos _

/-- (V3.) Greedy continuation: if `w_m(d, t) > 0` and `t ∈ [0, 1]`, some `d'` agreeing with `d`
below `m` has `ψ d' = t`. -/
theorem exists_digit_continuation {d : ℕ → Fin 3} {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) {m : ℕ}
    (h : DigitGood d t m) : ∃ d' : ℕ → Fin 3, (∀ k < m, d' k = d k) ∧ digitValue d' = t := by
  refine ⟨greedyDigits d t m, fun k hk => greedyDigits_of_lt d t hk, ?_⟩
  have key : ∀ n : ℕ, |digitValue (greedyDigits d t m) - t| ≤ ((1 : ℝ) / 2) ^ n := fun n =>
    abs_digitValue_sub_le ht (digitGood_greedyDigits h n) fun _ _ => rfl
  have h0 : |digitValue (greedyDigits d t m) - t| ≤ 0 :=
    le_of_forall_pos_le_add fun ε hε => by
      obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hε (by norm_num : (1 : ℝ) / 2 < 1)
      linarith [key n]
  have := abs_nonpos_iff.1 h0
  linarith

/-- `ψ` maps onto `[0, 1]`. -/
theorem digitValue_surjOn : Set.SurjOn digitValue Set.univ (Icc (0 : ℝ) 1) := by
  intro t ht
  obtain ⟨d', -, hd'⟩ := exists_digit_continuation (d := fun _ => 0) ht (m := 0)
    (fun k hk => absurd hk (Nat.not_lt_zero _))
  exact ⟨d', trivial, hd'⟩

end

end Milutin

end BanachCK

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.BanachCK.MilutinStages
section _Consolidated_007

/-!
# The stage operators of Miljutin's averaging

Let `W = ℕ → Fin 3` and let `Q = ℕ → [0, 1]`. A point `z ∈ W` is cut into countably many digit
sequences: `coord z i = (k ↦ z (Nat.pair i k))`. The map `Φ : W → Q`, `Φ z i = ψ (coord z i)`
(with `ψ` the value of a digit sequence, see `MilutinDigits`), is continuous and onto.

For `t ∈ Q` the *stage weight* of the first `n` positions of `z` is
`V_n(z, t) = ∏_{m < n} p_{z m}(s_{k_m}(coord z i_m, t_{i_m}))`, where `(i_m, k_m) = unpair m`.
It depends on `z` only through `z 0, …, z (n-1)` and, for each `z`, is a continuous function of `t`.
The *stage operator*

`U_n f (t) = ∑_{a : Fin n → Fin 3} V_n(ext a, t) · f(ext a)`

(with `ext a` the extension of `a` by `0`) is linear in `f ∈ C(W)` with values in `C(Q)`, and has
norm at most `1`. The weights add up to `1` and are consistent from stage `n` to stage `n + 1`:
this is what makes the sequence `U_n f` Cauchy
(`TopologyByExample.Theorems.BanachCK.MilutinAveraging`).

## Main declarations

* `Milutin.stage`, `Milutin.stageOp`: the weights `V_n` and the operators `U_n`.
* `Milutin.sum_stage_eq_one`: `∑_a V_n(ext a, t) = 1`.
* `Milutin.sum_stage_succ`: the one-step consistency, for functions depending only on the first
  `n` digits.
* `Milutin.exists_forall_agree_lt`: a continuous function on `W` varies by less than `ε` between two
  points that agree on a long enough initial segment.

## References

S. Z. Ditor, *On a lemma of Milutin concerning averaging operators in continuous function spaces*,
Trans. Amer. Math. Soc. 149 (1970), 443–452.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Finset Set Topology

namespace TopologyByExample

namespace BanachCK

namespace Milutin

noncomputable section

/-- The `i`-th digit sequence of `z : ℕ → Fin 3`: `k ↦ z (Nat.pair i k)`. -/
def coord (z : ℕ → Fin 3) (i : ℕ) : ℕ → Fin 3 := fun k => z (Nat.pair i k)

/-- The factor of the stage weight at the position `m = pair i k`. -/
def posWeight (z : ℕ → Fin 3) (t : ℕ → ℝ) (m : ℕ) : ℝ :=
  digitWeight (z m) (digitState (coord z m.unpair.1) (t m.unpair.1) m.unpair.2)

/-- The stage weight `V_n(z, t)`. -/
def stage (n : ℕ) (z : ℕ → Fin 3) (t : ℕ → ℝ) : ℝ := ∏ m ∈ range n, posWeight z t m

theorem posWeight_nonneg (z : ℕ → Fin 3) (t : ℕ → ℝ) (m : ℕ) : 0 ≤ posWeight z t m :=
  digitWeight_nonneg _ _

theorem stage_nonneg (n : ℕ) (z : ℕ → Fin 3) (t : ℕ → ℝ) : 0 ≤ stage n z t :=
  prod_nonneg fun m _ => posWeight_nonneg z t m

@[simp] theorem stage_zero (z : ℕ → Fin 3) (t : ℕ → ℝ) : stage 0 z t = 1 := by simp [stage]

theorem stage_succ (n : ℕ) (z : ℕ → Fin 3) (t : ℕ → ℝ) :
    stage (n + 1) z t = stage n z t * posWeight z t n := prod_range_succ _ _

theorem stage_pos_iff {n : ℕ} {z : ℕ → Fin 3} {t : ℕ → ℝ} :
    0 < stage n z t ↔ ∀ m < n, 0 < posWeight z t m := by
  refine ⟨fun h m hm => ?_, fun h => prod_pos fun m hm => h m (mem_range.1 hm)⟩
  by_contra hcon
  have h0 : posWeight z t m = 0 := le_antisymm (not_lt.1 hcon) (posWeight_nonneg _ _ _)
  have : stage n z t = 0 := prod_eq_zero (f := fun m => posWeight z t m) (mem_range.2 hm) h0
  exact absurd h (by rw [this]; exact lt_irrefl 0)

theorem posWeight_congr {z z' : ℕ → Fin 3} (t : ℕ → ℝ) {m : ℕ}
    (h : ∀ m' ≤ m, z m' = z' m') : posWeight z t m = posWeight z' t m := by
  unfold posWeight
  have hm : Nat.pair m.unpair.1 m.unpair.2 = m := Nat.pair_unpair m
  have hst : digitState (coord z m.unpair.1) (t m.unpair.1) m.unpair.2 =
      digitState (coord z' m.unpair.1) (t m.unpair.1) m.unpair.2 :=
    digitState_congr _ fun l hl => by
      have : Nat.pair m.unpair.1 l < m :=
        lt_of_lt_of_eq (Nat.pair_lt_pair_right _ hl) hm
      exact h _ this.le
  rw [h m le_rfl, hst]

/-- The stage weight `V_n(z, t)` only depends on `z 0, …, z (n-1)`. -/
theorem stage_congr {n : ℕ} {z z' : ℕ → Fin 3} (t : ℕ → ℝ) (h : ∀ m < n, z m = z' m) :
    stage n z t = stage n z' t :=
  prod_congr rfl fun _ hm => posWeight_congr t fun m' hm' => h m' (lt_of_le_of_lt hm'
    (mem_range.1 hm))

theorem continuous_stage (n : ℕ) (z : ℕ → Fin 3) :
    Continuous fun t : ℕ → unitInterval => stage n z fun i => (t i : ℝ) := by
  unfold stage posWeight
  refine continuous_finsetProd _ fun m _ => ?_
  exact (continuous_digitWeight _).comp
    ((continuous_digitState _ _).comp (continuous_subtypeVal.comp (continuous_apply _)))

/-! ### Extension of finite prefixes -/

/-- Extend a prefix `a : Fin n → Fin 3` by `0`. -/
def extend {n : ℕ} (a : Fin n → Fin 3) : ℕ → Fin 3 := fun m => if h : m < n then a ⟨m, h⟩ else 0

theorem extend_of_lt {n : ℕ} (a : Fin n → Fin 3) {m : ℕ} (h : m < n) : extend a m = a ⟨m, h⟩ :=
  by simp [extend, h]

theorem extend_of_le {n : ℕ} (a : Fin n → Fin 3) {m : ℕ} (h : n ≤ m) : extend a m = 0 :=
  by simp [extend, not_lt.2 h]

theorem extend_snoc {n : ℕ} (a : Fin n → Fin 3) (j : Fin 3) :
    extend (Fin.snoc (α := fun _ => Fin 3) a j) = Function.update (extend a) n j := by
  funext m
  rcases lt_trichotomy m n with h | rfl | h
  · rw [extend_of_lt _ (Nat.lt_succ_of_lt h), Function.update_of_ne h.ne, extend_of_lt _ h]
    exact Fin.snoc_castSucc (α := fun _ => Fin 3) (i := ⟨m, h⟩) (p := a) (x := j)
  · rw [extend_of_lt _ (Nat.lt_succ_self m), Function.update_self]
    exact Fin.snoc_last (α := fun _ => Fin 3) (p := a) (x := j)
  · rw [extend_of_le _ (Nat.succ_le_of_lt h), Function.update_of_ne h.ne', extend_of_le _ h.le]

/-- Summing over prefixes of length `n + 1` is summing over prefixes of length `n` and a last
digit. -/
theorem sum_extend_succ (n : ℕ) (H : (ℕ → Fin 3) → ℝ) :
    ∑ b : Fin (n + 1) → Fin 3, H (extend b) =
      ∑ a : Fin n → Fin 3, ∑ j : Fin 3, H (Function.update (extend a) n j) := by
  rw [← (Fin.snocEquiv fun _ => Fin 3).sum_comp, Fintype.sum_prod_type_right]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun j _ => ?_
  rw [← extend_snoc a j]
  rfl

/-- One more digit does not change the first `n` digits, and the factor at position `n` only
depends on the first `n` digits. -/
theorem stage_update (n : ℕ) (z : ℕ → Fin 3) (j : Fin 3) (t : ℕ → ℝ) :
    stage (n + 1) (Function.update z n j) t =
      stage n z t * digitWeight j (digitState (coord z n.unpair.1) (t n.unpair.1) n.unpair.2) := by
  rw [stage_succ, stage_congr (z' := z) t (fun m hm => Function.update_of_ne hm.ne _ _)]
  congr 1
  unfold posWeight
  rw [Function.update_self]
  congr 1
  refine digitState_congr _ fun l hl => ?_
  have hm : Nat.pair n.unpair.1 n.unpair.2 = n := Nat.pair_unpair n
  have : Nat.pair n.unpair.1 l < n := lt_of_lt_of_eq (Nat.pair_lt_pair_right _ hl) hm
  exact Function.update_of_ne this.ne _ _

/-- (U2.) The stage weights over all prefixes of length `n` add up to `1`. -/
theorem sum_stage_eq_one (n : ℕ) (t : ℕ → ℝ) :
    ∑ a : Fin n → Fin 3, stage n (extend a) t = 1 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_extend_succ (H := fun z => stage (n + 1) z t)]
    simp_rw [stage_update, ← Finset.mul_sum, digitWeight_sum, mul_one]
    exact ih

/-- (U3.) One-step consistency: if `G` only depends on the first `n` digits, then the stage-`n + 1`
average of `G` equals the stage-`n` average. -/
theorem sum_stage_succ {n : ℕ} (t : ℕ → ℝ) {G : (ℕ → Fin 3) → ℝ}
    (hG : ∀ z z' : ℕ → Fin 3, (∀ m < n, z m = z' m) → G z = G z') :
    ∑ b : Fin (n + 1) → Fin 3, stage (n + 1) (extend b) t * G (extend b) =
      ∑ a : Fin n → Fin 3, stage n (extend a) t * G (extend a) := by
  rw [sum_extend_succ (H := fun z => stage (n + 1) z t * G z)]
  refine Finset.sum_congr rfl fun a _ => ?_
  have hG' : ∀ j : Fin 3, G (Function.update (extend a) n j) = G (extend a) := fun j =>
    hG _ _ fun m hm => Function.update_of_ne hm.ne _ _
  simp_rw [stage_update, hG', mul_assoc, ← Finset.mul_sum, ← Finset.sum_mul, digitWeight_sum,
    one_mul]

/-- (U4.) Iterated consistency. -/
theorem sum_stage_eq_of_le {n m : ℕ} (hnm : n ≤ m) (t : ℕ → ℝ) {G : (ℕ → Fin 3) → ℝ}
    (hG : ∀ z z' : ℕ → Fin 3, (∀ k < n, z k = z' k) → G z = G z') :
    ∑ b : Fin m → Fin 3, stage m (extend b) t * G (extend b) =
      ∑ a : Fin n → Fin 3, stage n (extend a) t * G (extend a) := by
  induction hnm with
  | refl => rfl
  | step h ih =>
    rw [sum_stage_succ t (fun z z' hzz => hG z z' fun k hk => hzz k (lt_of_lt_of_le hk h)), ih]

/-! ### The stage operators -/

/-- The stage-`n` average `U_n f (t) = ∑_a V_n(ext a, t) f(ext a)`, as a continuous function of
`t ∈ Q = ℕ → [0, 1]`. -/
def stageFun (n : ℕ) (f : C(ℕ → Fin 3, ℝ)) : C(ℕ → unitInterval, ℝ) where
  toFun t := ∑ a : Fin n → Fin 3, stage n (extend a) (fun i => (t i : ℝ)) * f (extend a)
  continuous_toFun :=
    continuous_finsetSum _ fun a _ => (continuous_stage n (extend a)).mul continuous_const

theorem stageFun_apply (n : ℕ) (f : C(ℕ → Fin 3, ℝ)) (t : ℕ → unitInterval) :
    stageFun n f t = ∑ a : Fin n → Fin 3, stage n (extend a) (fun i => (t i : ℝ)) * f (extend a) :=
  rfl

theorem abs_sum_stage_mul_le (n : ℕ) (t : ℕ → ℝ) {G : (ℕ → Fin 3) → ℝ} {M : ℝ}
    (hG : ∀ a : Fin n → Fin 3, 0 < stage n (extend a) t → |G (extend a)| ≤ M) :
    |∑ a : Fin n → Fin 3, stage n (extend a) t * G (extend a)| ≤ M := by
  calc |∑ a : Fin n → Fin 3, stage n (extend a) t * G (extend a)|
      ≤ ∑ a : Fin n → Fin 3, |stage n (extend a) t * G (extend a)| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ a : Fin n → Fin 3, stage n (extend a) t * M := by
        refine Finset.sum_le_sum fun a _ => ?_
        rw [abs_mul, abs_of_nonneg (stage_nonneg _ _ _)]
        rcases (stage_nonneg n (extend a) t).eq_or_lt with h0 | hpos
        · rw [← h0]; simp
        · exact mul_le_mul_of_nonneg_left (hG a hpos) (stage_nonneg _ _ _)
    _ = M := by rw [← Finset.sum_mul, sum_stage_eq_one, one_mul]

/-- The stage operator `U_n : C(W) →L C(Q)`, of norm at most `1`. -/
def stageOp (n : ℕ) : C(ℕ → Fin 3, ℝ) →L[ℝ] C(ℕ → unitInterval, ℝ) :=
  LinearMap.mkContinuous
    { toFun := stageFun n
      map_add' := fun f g => by
        ext t
        simp only [stageFun_apply, ContinuousMap.add_apply, mul_add, Finset.sum_add_distrib]
      map_smul' := fun c f => by
        ext t
        simp only [stageFun_apply, ContinuousMap.smul_apply, smul_eq_mul, RingHom.id_apply,
          Finset.mul_sum]
        refine Finset.sum_congr rfl fun a _ => by ring } 1
    (fun f => by
      rw [one_mul]
      refine (ContinuousMap.norm_le _ (norm_nonneg _)).2 fun t => ?_
      rw [Real.norm_eq_abs]
      exact abs_sum_stage_mul_le n _ (G := f) fun a _ => by
        simpa using f.norm_coe_le_norm (extend a))

theorem stageOp_apply (n : ℕ) (f : C(ℕ → Fin 3, ℝ)) (t : ℕ → unitInterval) :
    stageOp n f t = ∑ a : Fin n → Fin 3, stage n (extend a) (fun i => (t i : ℝ)) * f (extend a) :=
  rfl

theorem norm_stageOp_le (n : ℕ) : ‖stageOp n‖ ≤ 1 :=
  LinearMap.mkContinuous_norm_le _ zero_le_one _

/-! ### Uniform continuity on cylinders -/

/-- (U5.) A continuous function on `ℕ → Fin 3` varies by less than `ε` between two points agreeing
on a long enough initial segment. -/
theorem exists_forall_agree_lt (f : C(ℕ → Fin 3, ℝ)) {ε : ℝ} (hε : 0 < ε) :
    ∃ N : ℕ, ∀ z z' : ℕ → Fin 3, (∀ m < N, z m = z' m) → |f z - f z'| < ε := by
  have key : ∀ z : ℕ → Fin 3, ∃ n : ℕ, ∀ y ∈ PiNat.cylinder z n, |f y - f z| < ε / 2 := by
    intro z
    have hnhds : f ⁻¹' Metric.ball (f z) (ε / 2) ∈ 𝓝 z :=
      f.continuous.continuousAt (Metric.ball_mem_nhds _ (half_pos hε))
    obtain ⟨u, ⟨x, n, rfl⟩, hzu, huU⟩ :=
      (PiNat.isTopologicalBasis_cylinders (E := fun _ : ℕ => Fin 3)).mem_nhds_iff.1 hnhds
    refine ⟨n, fun y hy => ?_⟩
    have hy' : y ∈ PiNat.cylinder x n := by
      rw [PiNat.mem_cylinder_iff] at hy hzu ⊢
      exact fun i hi => (hy i hi).trans (hzu i hi)
    have := huU hy'
    simpa [Metric.mem_ball, Real.dist_eq] using this
  choose n hn using key
  obtain ⟨t, ht⟩ := CompactSpace.elim_nhds_subcover (fun z : ℕ → Fin 3 => PiNat.cylinder z (n z))
    fun z => (PiNat.isOpen_cylinder (E := fun _ : ℕ => Fin 3) z (n z)).mem_nhds
      (PiNat.self_mem_cylinder z (n z))
  refine ⟨t.sup n, fun z z' hzz' => ?_⟩
  have hz : z ∈ ⋃ x ∈ t, PiNat.cylinder x (n x) := by rw [ht]; trivial
  simp only [mem_iUnion] at hz
  obtain ⟨z₀, hz₀, hz⟩ := hz
  have hle : n z₀ ≤ t.sup n := Finset.le_sup hz₀
  have hz' : z' ∈ PiNat.cylinder z₀ (n z₀) := by
    rw [PiNat.mem_cylinder_iff] at hz ⊢
    exact fun i hi => (hzz' i (lt_of_lt_of_le hi hle)).symm.trans (hz i hi)
  have h1 := hn z₀ z hz
  have h2 := hn z₀ z' hz'
  rw [abs_lt] at h1 h2 ⊢
  constructor <;> linarith [h1.1, h1.2, h2.1, h2.2]

/-- (U6.) Uniform Cauchy estimate for the stage operators. -/
theorem exists_forall_norm_stageOp_sub_le (f : C(ℕ → Fin 3, ℝ)) {ε : ℝ} (hε : 0 < ε) :
    ∃ N : ℕ, ∀ n ≥ N, ∀ m ≥ n, ‖stageOp m f - stageOp n f‖ ≤ ε := by
  obtain ⟨N, hN⟩ := exists_forall_agree_lt f hε
  refine ⟨N, fun n hn m hnm => ?_⟩
  refine (ContinuousMap.norm_le _ hε.le).2 fun t => ?_
  rw [Real.norm_eq_abs]
  -- the function `G` depends on the first `n` digits only
  set G : (ℕ → Fin 3) → ℝ := fun z => f (extend fun k : Fin n => z k) with hG
  have hGdep : ∀ z z' : ℕ → Fin 3, (∀ k < n, z k = z' k) → G z = G z' := fun z z' h => by
    simp only [hG]
    congr 2
    funext k
    exact h k k.isLt
  have hGext : ∀ a : Fin n → Fin 3, G (extend a) = f (extend a) := fun a => by
    simp only [hG]
    congr 2
    funext m
    rw [extend_of_lt _ m.isLt]
  have h1 : stageOp n f t = ∑ b : Fin m → Fin 3, stage m (extend b) (fun i => (t i : ℝ)) *
      G (extend b) := by
    rw [stageOp_apply, sum_stage_eq_of_le hnm _ hGdep]
    exact Finset.sum_congr rfl fun a _ => by rw [hGext]
  rw [ContinuousMap.sub_apply, stageOp_apply m f t, h1, ← Finset.sum_sub_distrib]
  have : ∀ b : Fin m → Fin 3, |f (extend b) - G (extend b)| ≤ ε := fun b => by
    refine (hN _ _ fun k hk => ?_).le
    have hkn : k < n := lt_of_lt_of_le hk hn
    rw [extend_of_lt (fun k : Fin n => extend b k) hkn]
  convert abs_sum_stage_mul_le m (fun i => (t i : ℝ)) (G := fun z => f z - G z) (M := ε)
    (fun b _ => this b) using 3
  ring

end

end Milutin

end BanachCK

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.BanachCK.MilutinAveraging
section _Consolidated_008

/-!
# Miljutin's averaging operator and `C(K) ◁ C(ℕ → Fin 3)`

With the stage operators `U_n : C(W) →L C(Q)` of `MilutinStages` (`W = ℕ → Fin 3`,
`Q = ℕ → [0, 1]`), the sequence `U_n f` is Cauchy in `C(Q)`, uniformly in `n`, because a continuous
function on `W` has small oscillation on long cylinders. Its limit defines a linear operator
`U : C(W) →L C(Q)` of norm at most `1`.

The heart of the matter is the *fibre property* (`avgOp_eq_of_fibre`): if `F ∈ C(W)` is constant,
equal to `c`, on the fibre `Φ⁻¹(t)` of the continuous surjection `Φ : W → Q`, then `U F (t) = c`.
In particular `U (g ∘ Φ) = g` for all `g ∈ C(Q)`, so that `C(Q)` is complemented in `C(W)`.

Every compact metrizable space `K` embeds in `Q` (the Hilbert cube), and `Φ⁻¹(K)` is a closed
subset of `W`, hence a retract of `W`. Combining the retraction with `U` gives the main theorem:
`C(K)` is isomorphic to a complemented subspace of `C(ℕ → Fin 3)` for every nonempty compact
metrizable `K`.

## Main declarations

* `Milutin.phi`: the continuous surjection `W → Q`.
* `Milutin.avgOp`: the averaging operator `U`.
* `Milutin.avgOp_eq_of_fibre`: the fibre property.
* `BanachCK.hasComplementedEmbedding_cantorTernary`: `C(K) ◁ C(ℕ → Fin 3)`.

## References

S. Z. Ditor, *On a lemma of Milutin concerning averaging operators in continuous function spaces*,
Trans. Amer. Math. Soc. 149 (1970), 443–452; A. Pełczyński, *Linear extensions, linear averagings,
and their applications to linear topological classification of spaces of continuous functions*,
Dissertationes Math. 58 (1968).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Finset Set Topology Filter

namespace TopologyByExample

namespace BanachCK

namespace Milutin

noncomputable section

/-- The continuous surjection `Φ : (ℕ → Fin 3) → (ℕ → [0, 1])`, `Φ z i = ψ (coord z i)`. -/
def phi (z : ℕ → Fin 3) : ℕ → unitInterval := fun i => ⟨digitValue (coord z i),
  digitValue_mem_Icc _⟩

theorem continuous_phi : Continuous phi := by
  refine continuous_pi fun i => Continuous.subtype_mk ?_ _
  exact continuous_digitValue.comp (continuous_pi fun k => continuous_apply _)

/-- Assemble a family of digit sequences `d i` into a single point of `ℕ → Fin 3`. -/
def assemble (d : ℕ → ℕ → Fin 3) : ℕ → Fin 3 := fun m => d m.unpair.1 m.unpair.2

theorem coord_assemble (d : ℕ → ℕ → Fin 3) (i : ℕ) : coord (assemble d) i = d i := by
  funext k
  simp [coord, assemble, Nat.unpair_pair]

theorem exists_not_pair_lt (n i : ℕ) : ∃ k, ¬ Nat.pair i k < n :=
  ⟨n, not_lt.2 (Nat.right_le_pair i n)⟩

/-- The smallest `k` with `Nat.pair i k ≥ n`. -/
def len (n i : ℕ) : ℕ := Nat.find (exists_not_pair_lt n i)

theorem lt_len_iff {n i k : ℕ} : k < len n i ↔ Nat.pair i k < n := by
  constructor
  · intro h
    exact not_not.1 (Nat.find_min (exists_not_pair_lt n i) h)
  · intro h
    by_contra hk
    have hspec : ¬ Nat.pair i (len n i) < n := Nat.find_spec (exists_not_pair_lt n i)
    have hle : len n i ≤ k := not_lt.1 hk
    rcases hle.eq_or_lt with heq | hlt
    · exact hspec (by rw [heq]; exact h)
    · exact hspec (lt_trans (Nat.pair_lt_pair_right i hlt) h)

/-- If the stage weight of `z₀` is positive at `t`, there is a point `z` of the fibre `Φ⁻¹(t)`
agreeing with `z₀` on the first `n` positions. -/
theorem exists_fibre_point {n : ℕ} {z₀ : ℕ → Fin 3} {t : ℕ → unitInterval}
    (h : 0 < stage n z₀ fun i => (t i : ℝ)) :
    ∃ z : ℕ → Fin 3, phi z = t ∧ ∀ m < n, z m = z₀ m := by
  have hgood : ∀ i, DigitGood (coord z₀ i) (t i) (len n i) := by
    intro i k hk
    have hm : Nat.pair i k < n := lt_len_iff.1 hk
    have := stage_pos_iff.1 h _ hm
    simpa [posWeight, Nat.unpair_pair, coord] using this
  have hex : ∀ i, ∃ d : ℕ → Fin 3, (∀ k < len n i, d k = coord z₀ i k) ∧ digitValue d = t i :=
    fun i => exists_digit_continuation (t i).property (hgood i)
  choose d hd1 hd2 using hex
  refine ⟨assemble d, ?_, ?_⟩
  · funext i
    apply Subtype.ext
    simp only [phi, coord_assemble, hd2]
  · intro m hm
    have hm' : Nat.pair m.unpair.1 m.unpair.2 = m := Nat.pair_unpair m
    have hk : m.unpair.2 < len n m.unpair.1 := lt_len_iff.2 (by rw [hm']; exact hm)
    have := hd1 m.unpair.1 m.unpair.2 hk
    simp only [assemble]
    rw [this]
    simp only [coord, hm']

/-- `Φ` is surjective. -/
theorem phi_surjective : Function.Surjective phi := by
  intro t
  have hex : ∀ i, ∃ d : ℕ → Fin 3, digitValue d = t i := fun i => by
    obtain ⟨d, -, hd⟩ := exists_digit_continuation (d := fun _ => 0) (t i).property (m := 0)
      (fun k hk => absurd hk (Nat.not_lt_zero _))
    exact ⟨d, hd⟩
  choose d hd using hex
  refine ⟨assemble d, funext fun i => Subtype.ext ?_⟩
  simp only [phi, coord_assemble, hd]

/-! ### The averaging operator -/

theorem cauchySeq_stageOp (f : C(ℕ → Fin 3, ℝ)) : CauchySeq fun n => stageOp n f := by
  rw [Metric.cauchySeq_iff']
  intro ε hε
  obtain ⟨N, hN⟩ := exists_forall_norm_stageOp_sub_le f (half_pos hε)
  refine ⟨N, fun n hn => ?_⟩
  rw [dist_eq_norm]
  exact lt_of_le_of_lt (hN N le_rfl n hn) (half_lt_self hε)

/-- The limit `U f = lim U_n f` in `C(Q)`. -/
def avgFun (f : C(ℕ → Fin 3, ℝ)) : C(ℕ → unitInterval, ℝ) :=
  (cauchySeq_tendsto_of_complete (cauchySeq_stageOp f)).choose

theorem tendsto_stageOp (f : C(ℕ → Fin 3, ℝ)) :
    Tendsto (fun n => stageOp n f) atTop (𝓝 (avgFun f)) :=
  (cauchySeq_tendsto_of_complete (cauchySeq_stageOp f)).choose_spec

theorem norm_avgFun_le (f : C(ℕ → Fin 3, ℝ)) : ‖avgFun f‖ ≤ ‖f‖ := by
  refine le_of_tendsto (tendsto_stageOp f).norm (Eventually.of_forall fun n => ?_)
  exact (stageOp n).le_of_opNorm_le (norm_stageOp_le n) f |>.trans (by simp)

/-- (U7.) The averaging operator `U : C(W) →L C(Q)`, `U f = lim U_n f`, of norm at most `1`. -/
def avgOp : C(ℕ → Fin 3, ℝ) →L[ℝ] C(ℕ → unitInterval, ℝ) :=
  LinearMap.mkContinuous
    { toFun := avgFun
      map_add' := fun f g => tendsto_nhds_unique (tendsto_stageOp (f + g))
        (by simpa using (tendsto_stageOp f).add (tendsto_stageOp g))
      map_smul' := fun c f => tendsto_nhds_unique (tendsto_stageOp (c • f))
        (by simpa using (tendsto_stageOp f).const_smul c) } 1
    (fun f => by rw [one_mul]; exact norm_avgFun_le f)

theorem avgOp_apply (f : C(ℕ → Fin 3, ℝ)) : avgOp f = avgFun f := rfl

theorem norm_avgOp_le : ‖avgOp‖ ≤ 1 := LinearMap.mkContinuous_norm_le _ zero_le_one _

theorem tendsto_stageOp_apply (f : C(ℕ → Fin 3, ℝ)) (t : ℕ → unitInterval) :
    Tendsto (fun n => stageOp n f t) atTop (𝓝 (avgOp f t)) :=
  ((continuous_eval_const t).tendsto _).comp (tendsto_stageOp f)

/-- (D5.) The fibre property: if `F` is constant, equal to `c`, on the fibre `Φ⁻¹(t)`, then
`U F (t) = c`. -/
theorem avgOp_eq_of_fibre (F : C(ℕ → Fin 3, ℝ)) (t : ℕ → unitInterval) (c : ℝ)
    (hF : ∀ z, phi z = t → F z = c) : avgOp F t = c := by
  refine tendsto_nhds_unique (tendsto_stageOp_apply F t) ?_
  rw [Metric.tendsto_atTop]
  intro ε hε
  obtain ⟨N, hN⟩ := exists_forall_agree_lt F (half_pos hε)
  refine ⟨N, fun n hn => ?_⟩
  rw [Real.dist_eq, stageOp_apply]
  have hsum : c = ∑ a : Fin n → Fin 3, stage n (extend a) (fun i => (t i : ℝ)) * c := by
    rw [← Finset.sum_mul, sum_stage_eq_one, one_mul]
  have key : |∑ a : Fin n → Fin 3, stage n (extend a) (fun i => (t i : ℝ)) *
      (F (extend a) - c)| ≤ ε / 2 := by
    refine abs_sum_stage_mul_le n _ (G := fun z => F z - c) fun a hpos => ?_
    obtain ⟨z, hz, hzagree⟩ := exists_fibre_point hpos
    have h1 := hN (extend a) z fun m hm => (hzagree m (lt_of_lt_of_le hm hn)).symm
    have h2 := hF z hz
    change |F (extend a) - c| ≤ ε / 2
    rw [← h2]
    exact h1.le
  have : ∑ a : Fin n → Fin 3, stage n (extend a) (fun i => (t i : ℝ)) * F (extend a) - c =
      ∑ a : Fin n → Fin 3, stage n (extend a) (fun i => (t i : ℝ)) * (F (extend a) - c) := by
    simp_rw [mul_sub, Finset.sum_sub_distrib]
    rw [← hsum]
  rw [this]
  linarith

/-! ### Retractions and the embedding of `C(K)` -/

/-- Every nonempty closed subset of `ℕ → Fin 3` is a retract of it. -/
theorem exists_retraction {s : Set (ℕ → Fin 3)} (hs : IsClosed s) (hne : s.Nonempty) :
    ∃ r : C(ℕ → Fin 3, ℕ → Fin 3), (∀ x ∈ s, r x = x) ∧ ∀ x, r x ∈ s := by
  let _ : MetricSpace (ℕ → Fin 3) := PiNat.metricSpace
  obtain ⟨f, hf1, hf2, hf3⟩ := PiNat.exists_lipschitz_retraction_of_isClosed
    (E := fun _ : ℕ => Fin 3) hs hne
  exact ⟨⟨f, hf3.continuous⟩, hf1, fun x => hf2.le ⟨x, rfl⟩⟩

end

end Milutin

open Milutin in
/-- **Miljutin's lemma** (complemented form). For every nonempty compact metrizable space `K`,
`C(K)` is isomorphic to a complemented subspace of `C(ℕ → Fin 3)`. -/
theorem hasComplementedEmbedding_of_compact_metrizable {K : Type*} [TopologicalSpace K]
    [CompactSpace K] [TopologicalSpace.MetrizableSpace K] [Nonempty K] :
    HasComplementedEmbedding ℝ C(K, ℝ) C(ℕ → Fin 3, ℝ) := by
  let _ : MetricSpace K := TopologicalSpace.metrizableSpaceMetric K
  obtain ⟨e, he⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := K)
  let Z : Set (ℕ → Fin 3) := phi ⁻¹' range e
  have hZc : IsClosed Z := (isCompact_range he.continuous).isClosed.preimage continuous_phi
  obtain ⟨x₀⟩ := ‹Nonempty K›
  obtain ⟨z₀, hz₀⟩ := phi_surjective (e x₀)
  have hZne : Z.Nonempty := ⟨z₀, ⟨x₀, hz₀.symm⟩⟩
  obtain ⟨r, hr1, hr2⟩ := exists_retraction hZc hZne
  let e' : K ≃ₜ range e := he.toHomeomorph
  let ψ : C(ℕ → Fin 3, K) :=
    ⟨fun w => e'.symm ⟨phi (r w), hr2 w⟩, e'.symm.continuous.comp
      (Continuous.subtype_mk (continuous_phi.comp r.continuous) _)⟩
  let eC : C(K, ℕ → unitInterval) := ⟨e, he.continuous⟩
  refine ⟨{ embed := compCLM ψ, proj := (compCLM eC).comp avgOp, proj_comp_embed := ?_ }⟩
  ext g x
  change avgOp (g.comp ψ) (e x) = g x
  refine avgOp_eq_of_fibre (g.comp ψ) (e x) (g x) fun z hz => ?_
  have hzZ : z ∈ Z := ⟨x, hz.symm⟩
  have hrz : r z = z := hr1 z hzZ
  change g (e'.symm ⟨phi (r z), hr2 z⟩) = g x
  congr 1
  rw [Homeomorph.symm_apply_eq]
  apply Subtype.ext
  simp only [hrz, hz]
  rfl

end BanachCK

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.BanachCK.OnePointProduct
section _Consolidated_009

/-!
# Continuous functions on a product with a convergent sequence

For a compact, locally compact space `W` (for example a compact Hausdorff space), the space
`C(OnePoint ℕ × W, ℝ)` of continuous real functions on the product of `W` with the convergent
sequence `OnePoint ℕ = ℕ ∪ {∞}` is isomorphic to `C(W) × c₀(C(W))`, hence (by the shift) to
`c₀(C(W))`:

`f ↦ (f(∞, ·), n ↦ f(n, ·) - f(∞, ·))`.

## Main declarations

* `BanachCK.onePointProdEquiv`: `C(OnePoint ℕ × W, ℝ) ≃L[ℝ] C(W, ℝ) × C₀(ℕ, C(W, ℝ))`.
* `BanachCK.onePointProdEquivC0`: `C(OnePoint ℕ × W, ℝ) ≃L[ℝ] C₀(ℕ, C(W, ℝ))`.

## References

A. Pełczyński, *Linear extensions, linear averagings, and their applications to linear topological
classification of spaces of continuous functions*, Dissertationes Math. 58 (1968).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Topology OnePoint
open scoped ZeroAtInfty

namespace TopologyByExample

namespace BanachCK

noncomputable section

variable (W : Type*) [TopologicalSpace W] [CompactSpace W] [LocallyCompactSpace W]

/-- The forward map `f ↦ (f(∞, ·), n ↦ f(n, ·) - f(∞, ·))`. -/
def onePointDecompose (f : C(OnePoint ℕ × W, ℝ)) : C(W, ℝ) × C₀(ℕ, C(W, ℝ)) :=
  (f.curry ∞, C0.ofCofinite (fun n : ℕ => f.curry (n : OnePoint ℕ) - f.curry ∞) (by
    have h := (OnePoint.continuous_iff_from_discrete (X := ℕ) _).1 f.curry.continuous
    exact tendsto_sub_nhds_zero_iff.2 h))

variable {W}

/-- The inverse map `(g, h) ↦ ((∞, w) ↦ g w, (n, w) ↦ g w + h n w)`. -/
def onePointCompose (p : C(W, ℝ) × C₀(ℕ, C(W, ℝ))) : C(OnePoint ℕ × W, ℝ) :=
  ContinuousMap.uncurry (OnePoint.continuousMapMkDiscrete (fun n : ℕ => p.1 + p.2 n) p.1 (by
    have h := (tendsto_const_nhds (x := p.1)).add (C0.tendsto_cofinite p.2)
    simpa using h))

@[simp] theorem onePointCompose_infty (p : C(W, ℝ) × C₀(ℕ, C(W, ℝ))) (w : W) :
    onePointCompose p (∞, w) = p.1 w := rfl

@[simp] theorem onePointCompose_coe (p : C(W, ℝ) × C₀(ℕ, C(W, ℝ))) (n : ℕ) (w : W) :
    onePointCompose p ((n : OnePoint ℕ), w) = p.1 w + p.2 n w := rfl

omit [LocallyCompactSpace W] in
@[simp] theorem onePointDecompose_fst (f : C(OnePoint ℕ × W, ℝ)) (w : W) :
    (onePointDecompose W f).1 w = f (∞, w) := rfl

omit [LocallyCompactSpace W] in
@[simp] theorem onePointDecompose_snd (f : C(OnePoint ℕ × W, ℝ)) (n : ℕ) (w : W) :
    (onePointDecompose W f).2 n w = f ((n : OnePoint ℕ), w) - f (∞, w) := rfl

variable (W)

/-- The linear equivalence behind `onePointProdEquiv`. -/
def onePointProdLinear : C(OnePoint ℕ × W, ℝ) ≃ₗ[ℝ] (C(W, ℝ) × C₀(ℕ, C(W, ℝ))) where
  toFun := onePointDecompose W
  invFun := onePointCompose
  map_add' f g := by
    refine Prod.ext (ContinuousMap.ext fun w => rfl) (ZeroAtInftyContinuousMap.ext fun n => ?_)
    ext w
    simp only [onePointDecompose_snd, ContinuousMap.add_apply, Prod.snd_add,
      add_apply]
    ring
  map_smul' c f := by
    refine Prod.ext (ContinuousMap.ext fun w => rfl) (ZeroAtInftyContinuousMap.ext fun n => ?_)
    ext w
    simp only [onePointDecompose_snd, ContinuousMap.smul_apply, Prod.smul_snd,
      smul_apply, RingHom.id_apply, smul_eq_mul]
    ring
  left_inv f := by
    ext ⟨x, w⟩
    induction x using OnePoint.rec with
    | infty => rfl
    | coe n => simp [onePointCompose_coe]
  right_inv p := by
    refine Prod.ext (ContinuousMap.ext fun w => rfl) (ZeroAtInftyContinuousMap.ext fun n => ?_)
    ext w
    simp

theorem norm_onePointDecompose_le (f : C(OnePoint ℕ × W, ℝ)) :
    ‖onePointProdLinear W f‖ ≤ 2 * ‖f‖ := by
  change ‖onePointDecompose W f‖ ≤ _
  rw [Prod.norm_def, max_le_iff]
  have key : ∀ x w, |f (x, w)| ≤ ‖f‖ := fun x w => by
    simpa using ContinuousMap.norm_coe_le_norm f (x, w)
  refine ⟨?_, ?_⟩
  · refine (ContinuousMap.norm_le _ (by positivity)).2 fun w => ?_
    simp only [Real.norm_eq_abs]
    exact (key ∞ w).trans (by linarith [norm_nonneg f])
  · refine (C0.norm_le (by positivity)).2 fun n => ?_
    refine (ContinuousMap.norm_le _ (by positivity)).2 fun w => ?_
    change ‖f ((n : OnePoint ℕ), w) - f (∞, w)‖ ≤ _
    rw [Real.norm_eq_abs]
    calc |f ((n : OnePoint ℕ), w) - f (∞, w)| ≤ |f ((n : OnePoint ℕ), w)| + |f (∞, w)| :=
          abs_sub _ _
      _ ≤ 2 * ‖f‖ := by linarith [key (n : OnePoint ℕ) w, key ∞ w]

theorem norm_onePointCompose_le (p : C(W, ℝ) × C₀(ℕ, C(W, ℝ))) :
    ‖(onePointProdLinear W).symm p‖ ≤ 2 * ‖p‖ := by
  refine (ContinuousMap.norm_le _ (by positivity)).2 ?_
  rintro ⟨x, w⟩
  have h1 : ‖p.1 w‖ ≤ ‖p‖ := (ContinuousMap.norm_coe_le_norm p.1 w).trans (le_max_left _ _)
  have h2 : ∀ n, ‖p.2 n w‖ ≤ ‖p‖ := fun n =>
    ((ContinuousMap.norm_coe_le_norm (p.2 n) w).trans (C0.norm_apply_le p.2 n)).trans
      (le_max_right _ _)
  change ‖onePointCompose p (x, w)‖ ≤ _
  induction x using OnePoint.rec with
  | infty =>
    simp only [onePointCompose_infty]
    linarith [norm_nonneg p]
  | coe n =>
    rw [onePointCompose_coe]
    calc ‖p.1 w + p.2 n w‖ ≤ ‖p.1 w‖ + ‖p.2 n w‖ := norm_add_le _ _
      _ ≤ 2 * ‖p‖ := by linarith [h1, h2 n]

/-- `C(OnePoint ℕ × W, ℝ) ≃L C(W, ℝ) × c₀(C(W, ℝ))`. -/
def onePointProdEquiv : C(OnePoint ℕ × W, ℝ) ≃L[ℝ] (C(W, ℝ) × C₀(ℕ, C(W, ℝ))) where
  toLinearEquiv := onePointProdLinear W
  continuous_toFun := AddMonoidHomClass.continuous_of_bound (onePointProdLinear W) 2
    (norm_onePointDecompose_le W)
  continuous_invFun := AddMonoidHomClass.continuous_of_bound (onePointProdLinear W).symm 2
    (norm_onePointCompose_le W)

/-- `C(OnePoint ℕ × W, ℝ) ≃L c₀(C(W, ℝ))`. -/
def onePointProdEquivC0 : C(OnePoint ℕ × W, ℝ) ≃L[ℝ] C₀(ℕ, C(W, ℝ)) :=
  (onePointProdEquiv W).trans C0.shiftEquiv

end

end BanachCK

end TopologyByExample

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.BanachCK.Miljutin
section _Consolidated_010

/-!
# Miljutin's theorem: the spaces `C(K)` for uncountable compact metrizable `K`

**Theorem (Miljutin 1966).** If `K` and `L` are uncountable compact metrizable spaces, then
`C(K, ℝ)` and `C(L, ℝ)` are isomorphic as Banach spaces (continuous linear equivalence). In
particular each is isomorphic to `C(ℕ → Bool, ℝ)` and to `C(unitInterval, ℝ)`.

This is the classical theorem of A. A. Miljutin (Milutin). The proof formalised here is an
elementary write-up of the classical argument via extension and averaging operators and the
Pełczyński decomposition method: with `W = ℕ → Fin 3` and `L₀ = OnePoint ℕ × W`, one shows

* `C(L₀) ≃ c₀(C(W)) ≃ c₀(C(L₀))` (the `c₀` calculus and `C(OnePoint ℕ × W) ≃ c₀(C(W))`);
* `C(K) ◁ C(W) ◁ C(L₀)` for every nonempty compact metrizable `K` (Miljutin's averaging operator,
  `TopologyByExample.Theorems.BanachCK.MilutinAveraging`);
* `C(L₀) ◁ C(K)` for every uncountable compact metrizable `K`, because `L₀` embeds continuously and
  injectively in the Cantor space, which maps continuously and injectively into `K`
  (Dugundji-type extension operator,
  `TopologyByExample.Theorems.BanachCK.ExtensionOperator`);

and the decomposition method (`TopologyByExample.Theorems.BanachCK.Decomposition`) gives
`C(K) ≃L C(L₀)`.

## Main declarations

* `BanachCK.nonempty_continuousLinearEquiv_cc_of_uncountable`: Miljutin's theorem.
* `BanachCK.nonempty_continuousLinearEquiv_cantorSpace`: `C(K) ≃L C(ℕ → Bool)`.

## References

* A. A. Miljutin, *Isomorphism of the spaces of continuous functions over compact sets of the
  cardinality of the continuum*, Teor. Funkcii Funkcional. Anal. i Priložen. 2 (1966), 150–156.
* A. Pełczyński, *Linear extensions, linear averagings, and their applications to linear
  topological classification of spaces of continuous functions*, Dissertationes Math. 58 (1968).
* F. Albiac and N. J. Kalton, *Topics in Banach Space Theory*, Chapter 4.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology
open scoped ZeroAtInfty

namespace TopologyByExample

namespace BanachCK

noncomputable section

namespace Miljutin

/-- The model compact space `L₀ = OnePoint ℕ × (ℕ → Fin 3)`. -/
abbrev L₀ : Type := OnePoint ℕ × (ℕ → Fin 3)

/-- `C(L₀) ≃L c₀(C(L₀))`. -/
def selfC0 : C(L₀, ℝ) ≃L[ℝ] C₀(ℕ, C(L₀, ℝ)) :=
  let e : C(L₀, ℝ) ≃L[ℝ] C₀(ℕ, C(ℕ → Fin 3, ℝ)) := onePointProdEquivC0 (ℕ → Fin 3)
  e.trans (C0.squareEquiv.symm.trans (C0.mapEquiv e.symm))

/-- `C(K) ◁ C(L₀)` for nonempty compact metrizable `K`. -/
theorem hasComplementedEmbedding_left {K : Type*} [TopologicalSpace K] [CompactSpace K]
    [TopologicalSpace.MetrizableSpace K] [Nonempty K] :
    HasComplementedEmbedding ℝ C(K, ℝ) C(L₀, ℝ) :=
  (hasComplementedEmbedding_of_compact_metrizable (K := K)).trans
    ⟨ComplementedEmbedding.ofSectionRetraction
      (⟨fun w => ((OnePoint.infty : OnePoint ℕ), w), by fun_prop⟩ : C(ℕ → Fin 3, L₀))
      (ContinuousMap.snd : C(L₀, ℕ → Fin 3)) fun _ => rfl⟩

open scoped Classical in
/-- The indicator of the clopen point `↑k` of `OnePoint ℕ`. -/
def pointIndicator (k : ℕ) (x : OnePoint ℕ) : Bool := decide (x = (k : OnePoint ℕ))

theorem continuous_pointIndicator (k : ℕ) : Continuous (pointIndicator k) := by
  rw [continuous_discrete_rng]
  have hopen : IsOpen ({(k : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
    have := OnePoint.isOpenMap_coe _ (isOpen_discrete ({k} : Set ℕ))
    simpa using this
  have hclosed : IsClosed ({(k : OnePoint ℕ)} : Set (OnePoint ℕ)) := isClosed_singleton
  intro b
  cases b
  · have : pointIndicator k ⁻¹' {false} = ({(k : OnePoint ℕ)} : Set (OnePoint ℕ))ᶜ := by
      ext x; simp [pointIndicator]
    rw [this]; exact hclosed.isOpen_compl
  · have : pointIndicator k ⁻¹' {true} = ({(k : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
      ext x; simp [pointIndicator]
    rw [this]; exact hopen

/-- A continuous injection `L₀ → (ℕ → Bool)`, using the coordinates `3k` for the position of the
`OnePoint ℕ` factor and `3m + 1`, `3m + 2` for whether the `m`-th digit is `1` or `2`. -/
def toCantor (p : L₀) : ℕ → Bool := fun j =>
  if j % 3 = 0 then pointIndicator (j / 3) p.1
  else if j % 3 = 1 then decide (p.2 (j / 3) = 1)
  else decide (p.2 (j / 3) = 2)

theorem continuous_toCantor : Continuous toCantor := by
  refine continuous_pi fun j => ?_
  unfold toCantor
  split_ifs
  · exact (continuous_pointIndicator _).comp continuous_fst
  · exact (continuous_of_discreteTopology (f := fun d : Fin 3 => decide (d = 1))).comp
      ((continuous_apply _).comp continuous_snd)
  · exact (continuous_of_discreteTopology (f := fun d : Fin 3 => decide (d = 2))).comp
      ((continuous_apply _).comp continuous_snd)

theorem fin_three_eq_of_iff : ∀ a b : Fin 3, ((a = 1) ↔ (b = 1)) → ((a = 2) ↔ (b = 2)) → a = b := by
  decide

theorem injective_toCantor : Function.Injective toCantor := by
  rintro ⟨x, w⟩ ⟨x', w'⟩ h
  have hc : ∀ j, toCantor (x, w) j = toCantor (x', w') j := fun j => by rw [h]
  have hw : ∀ m, w m = w' m := by
    intro m
    have e1 : (3 * m + 1) % 3 = 1 := by omega
    have e2 : (3 * m + 2) % 3 = 2 := by omega
    have d1 : (3 * m + 1) / 3 = m := by omega
    have d2 : (3 * m + 2) / 3 = m := by omega
    have h1 : (w m = 1) ↔ (w' m = 1) := by simpa [toCantor, e1, d1] using hc (3 * m + 1)
    have h2 : (w m = 2) ↔ (w' m = 2) := by simpa [toCantor, e2, d2] using hc (3 * m + 2)
    exact fin_three_eq_of_iff _ _ h1 h2
  have hx : x = x' := by
    have key : ∀ k : ℕ, (x = (k : OnePoint ℕ)) ↔ (x' = (k : OnePoint ℕ)) := fun k => by
      have h0 := hc (3 * k)
      have e0 : (3 * k) % 3 = 0 := by omega
      have d0 : (3 * k) / 3 = k := by omega
      have h0' : pointIndicator k x = pointIndicator k x' := by
        have := h0
        simp only [toCantor, e0, d0, ↓reduceIte] at this
        exact this
      simpa [pointIndicator] using h0'
    induction x using OnePoint.rec with
    | infty =>
      induction x' using OnePoint.rec with
      | infty => rfl
      | coe k => exact absurd ((key k).2 rfl) (by simp)
    | coe k =>
      induction x' using OnePoint.rec with
      | infty => exact absurd ((key k).1 rfl).symm (by simp)
      | coe k' =>
        have := (key k).1 rfl
        exact this.symm
  exact Prod.ext hx (funext hw)

/-- `C(L₀) ◁ C(K)` for uncountable compact metrizable `K`. -/
theorem hasComplementedEmbedding_right {K : Type*} [TopologicalSpace K] [CompactSpace K]
    [TopologicalSpace.MetrizableSpace K] (hK : ¬ Countable K) :
    HasComplementedEmbedding ℝ C(L₀, ℝ) C(K, ℝ) := by
  let _ : MetricSpace K := TopologicalSpace.metrizableSpaceMetric K
  obtain ⟨f, -, hf, hfi⟩ := (isClosed_univ (X := K)).exists_nat_bool_injection_of_not_countable
    (by rwa [Set.countable_univ_iff])
  exact hasComplementedEmbedding_of_injective
    (⟨f ∘ toCantor, hf.comp continuous_toCantor⟩ : C(L₀, K))
    (hfi.comp injective_toCantor)

theorem not_countable_nat_bool : ¬ Countable (ℕ → Bool) := by
  intro h
  obtain ⟨g, hg⟩ := exists_surjective_nat (ℕ → Bool)
  obtain ⟨n, hn⟩ := hg fun k => !g k k
  have := congrFun hn n
  simp at this

end Miljutin

open Miljutin in
/-- **Miljutin's theorem.** If `K` is an uncountable compact metrizable space, then `C(K, ℝ)` is
isomorphic to `C(L₀, ℝ)` where `L₀ = OnePoint ℕ × (ℕ → Fin 3)`. -/
theorem nonempty_continuousLinearEquiv_cc_L₀ {K : Type*} [TopologicalSpace K] [CompactSpace K]
    [TopologicalSpace.MetrizableSpace K] (hK : ¬ Countable K) :
    Nonempty (C(K, ℝ) ≃L[ℝ] C(L₀, ℝ)) := by
  have : Nonempty K := not_isEmpty_iff.1 fun h => hK inferInstance
  exact nonempty_continuousLinearEquiv_of_decomposition hasComplementedEmbedding_left
    (hasComplementedEmbedding_right hK) ⟨selfC0⟩

/-- **Miljutin's theorem.** Any two uncountable compact metrizable spaces `K`, `L` have
isomorphic Banach spaces of continuous real functions. -/
theorem nonempty_continuousLinearEquiv_cc_of_uncountable {K L : Type*} [TopologicalSpace K]
    [CompactSpace K] [TopologicalSpace.MetrizableSpace K] [TopologicalSpace L] [CompactSpace L]
    [TopologicalSpace.MetrizableSpace L] (hK : ¬ Countable K) (hL : ¬ Countable L) :
    Nonempty (C(K, ℝ) ≃L[ℝ] C(L, ℝ)) := by
  obtain ⟨e⟩ := nonempty_continuousLinearEquiv_cc_L₀ hK
  obtain ⟨e'⟩ := nonempty_continuousLinearEquiv_cc_L₀ hL
  exact ⟨e.trans e'.symm⟩

/-- For an uncountable compact metrizable `K`, `C(K, ℝ) ≃L C(ℕ → Bool, ℝ)`. -/
theorem nonempty_continuousLinearEquiv_cantorSpace {K : Type*} [TopologicalSpace K]
    [CompactSpace K] [TopologicalSpace.MetrizableSpace K] (hK : ¬ Countable K) :
    Nonempty (C(K, ℝ) ≃L[ℝ] C(ℕ → Bool, ℝ)) :=
  nonempty_continuousLinearEquiv_cc_of_uncountable hK
    Miljutin.not_countable_nat_bool

end

end BanachCK

end TopologyByExample

end

end _Consolidated_010
