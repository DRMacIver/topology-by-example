/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.C0
public import TopologyByExample.Theorems.Banach.Sequence.C0Congr
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Iterated ℓᵖ sums, products and finite powers

Pass from ℓᵖ sums to c₀ sums. The latter commute with pointed
homeomorphisms of the fibres, disjoint unions of index sets give products,
and product indices give iterated sums. In particular every infinite-index
sum absorbs all its nonempty finite powers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open scoped lp ZeroAtInfty ENNReal Cardinal

namespace TopologyByExample.Banach

open BanachCK Cardinal

universe u v

variable {ι : Type u} {κ : Type v} {V W : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  [NormedAddCommGroup W] [NormedSpace ℝ W] {p q r : ℝ≥0∞}
  [Fact (1 ≤ p)] [Fact (1 ≤ q)] [Fact (1 ≤ r)]
  (hp : p ≠ ∞) (hq : q ≠ ∞) (hr : r ≠ ∞)

section Discrete

variable [TopologicalSpace ι] [DiscreteTopology ι]

@[simp]
theorem lpC0_zero : lpC0 (ι := ι) (V := V) hp 0 = 0 := by
  rw [← norm_eq_zero, norm_lpC0, norm_zero]

@[simp]
theorem norm_lpC0_symm (y : C₀(ι, V)) : ‖(lpC0 hp).symm y‖ = ‖y‖ :=
  (norm_lpC0 hp _).symm.trans (congrArg norm ((lpC0 hp).apply_symm_apply y))

/-- Flatten two successive ℓᵖ sums, with independently chosen exponents,
into one c₀ sum. -/
def iteratedLpC0 [TopologicalSpace κ] [DiscreteTopology κ] :
    ℓ^p(ι, ℓ^q(κ, V)) ≃ₜ C₀(ι × κ, V) :=
  ((lpC0 hp).trans (c0MapHomeomorph (lpC0 hq) (lpC0_zero hq))).trans
    (C0.curryEquiv (𝕜 := ℝ) (ι := ι) (ι' := κ) (E := V)).toHomeomorph.symm

/-- Flattening preserves the nested norm. -/
@[simp]
theorem norm_iteratedLpC0 [TopologicalSpace κ] [DiscreteTopology κ] (x : ℓ^p(ι, ℓ^q(κ, V))) :
    ‖iteratedLpC0 hp hq x‖ = ‖x‖ := by
  let y := c0MapHomeomorph (lpC0 hq) (lpC0_zero hq) (lpC0 hp x)
  have hn : ‖y‖ = ‖x‖ :=
    (norm_c0MapHomeomorph _ _ (norm_lpC0 hq) _).trans (norm_lpC0 hp x)
  rw [← hn]
  refine le_antisymm ((C0.norm_le (norm_nonneg _)).mpr fun ij ↦ ?_)
    ((C0.norm_le (norm_nonneg _)).mpr fun i ↦ ?_)
  · exact (C0.norm_apply_le (y ij.1) ij.2).trans (C0.norm_apply_le y ij.1)
  exact (C0.norm_le (norm_nonneg _)).mpr
    fun j ↦ C0.norm_apply_le (iteratedLpC0 hp hq x) (i, j)

/-- Finite products of c₀ sums flatten over the product of the indices. -/
def c0Power [TopologicalSpace κ] [DiscreteTopology κ] [Finite κ] :
    (κ → C₀(ι, V)) ≃ₜ C₀(κ × ι, V) :=
  c0Finite.symm.trans
    (C0.curryEquiv (𝕜 := ℝ) (ι := κ) (ι' := ι) (E := V)).toHomeomorph.symm

end Discrete

/-- A pointed homeomorphism of fibres gives a support-preserving change of
both the fibre and the exponent. -/
def lpMapHomeomorph (e : V ≃ₜ W) (h : e 0 = 0) : ℓ^p(ι, V) ≃ₜ ℓ^q(ι, W) := by
  letI : TopologicalSpace ι := ⊥
  haveI := discreteTopology_bot ι
  exact ((lpC0 hp).trans (c0MapHomeomorph e h)).trans (lpC0 hq).symm

/-- Zero coordinates correspond under the induced homeomorphism. -/
@[simp]
theorem lpMapHomeomorph_apply_eq_zero_iff (e : V ≃ₜ W) (h : e 0 = 0) (x : ℓ^p(ι, V)) (i : ι) :
    lpMapHomeomorph hp hq e h x i = 0 ↔ x i = 0 := by
  let : TopologicalSpace ι := ⊥
  have := discreteTopology_bot ι
  rw [← lpC0_apply_eq_zero_iff hq]
  unfold lpMapHomeomorph
  rw [Homeomorph.trans_apply, Homeomorph.apply_symm_apply, Homeomorph.trans_apply,
    c0MapHomeomorph_apply, ← h, e.injective.eq_iff, lpC0_apply_eq_zero_iff]

/-- The induced homeomorphism preserves norms when the fibre map does. -/
theorem norm_lpMapHomeomorph (e : V ≃ₜ W) (h : e 0 = 0) (hn : ∀ v, ‖e v‖ = ‖v‖)
    (x : ℓ^p(ι, V)) : ‖lpMapHomeomorph hp hq e h x‖ = ‖x‖ := by
  let : TopologicalSpace ι := ⊥
  have := discreteTopology_bot ι
  unfold lpMapHomeomorph
  rw [Homeomorph.trans_apply, norm_lpC0_symm, Homeomorph.trans_apply,
    norm_c0MapHomeomorph e h hn, norm_lpC0]

/-- All finite-exponent sums of homeomorphic real normed spaces over
the same index set are homeomorphic. -/
def lpOfHomeomorph (e : V ≃ₜ W) : ℓ^p(ι, V) ≃ₜ ℓ^q(ι, W) :=
  lpMapHomeomorph hp hq (fixZero e) (fixZero_zero e)

/-- Flatten iterated sums into a single ℓᵖ sum with any finite exponent. -/
def iteratedLp : ℓ^p(ι, ℓ^q(κ, V)) ≃ₜ ℓ^r(ι × κ, V) := by
  letI : TopologicalSpace ι := ⊥
  letI : TopologicalSpace κ := ⊥
  haveI := discreteTopology_bot ι
  haveI := discreteTopology_bot κ
  exact (iteratedLpC0 hp hq).trans (lpC0 hr).symm

/-- Flattening two norms into one preserves their value. -/
@[simp]
theorem norm_iteratedLp (x : ℓ^p(ι, ℓ^q(κ, V))) : ‖iteratedLp hp hq hr x‖ = ‖x‖ := by
  let : TopologicalSpace ι := ⊥
  let : TopologicalSpace κ := ⊥
  have := discreteTopology_bot ι
  have := discreteTopology_bot κ
  unfold iteratedLp
  rw [Homeomorph.trans_apply, norm_lpC0_symm, norm_iteratedLpC0]

/-- The product of two sums is homeomorphic to the sum over the disjoint
union, independently of all three finite exponents. -/
def lpProd : (ℓ^p(ι, V) × ℓ^q(κ, V)) ≃ₜ ℓ^r(ι ⊕ κ, V) := by
  letI : TopologicalSpace ι := ⊥
  letI : TopologicalSpace κ := ⊥
  haveI := discreteTopology_bot ι
  haveI := discreteTopology_bot κ
  exact (((lpC0 hp).prodCongr (lpC0 hq)).trans
    (C0.sumEquiv (𝕜 := ℝ) (ι := ι) (ι' := κ) (E := V)).toHomeomorph.symm).trans (lpC0 hr).symm

/-- A finite power can be folded into the index set. -/
def lpPower [Finite κ] : (κ → ℓ^p(ι, V)) ≃ₜ ℓ^q(κ × ι, V) := by
  letI : TopologicalSpace ι := ⊥
  letI : TopologicalSpace κ := ⊥
  haveI := discreteTopology_bot ι
  haveI := discreteTopology_bot κ
  exact ((Homeomorph.piCongrRight fun _ ↦ lpC0 hp).trans c0Power).trans (lpC0 hq).symm

end TopologyByExample.Banach
