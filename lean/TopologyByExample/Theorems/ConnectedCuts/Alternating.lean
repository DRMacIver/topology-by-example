/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.CosetRing
import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
import Mathlib.Algebra.Field.ZMod
import Mathlib.Order.Filter.Cofinite

/-!
# A sequence of distinct labels cannot converge on all the generators

Extract infinitely many independent vectors from an infinite range.
The span of every other one contains the even members and omits the
odd ones, so the corresponding indicator cannot be eventually constant.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open Filter

theorem independent_points {x : ℕ → Coordinate} (h : (range x).Infinite) :
    ∃ e : ℕ → ℕ, Injective e ∧ LinearIndependent Scalar (fun n ↦ (x (e n)).val) := by
  let v := fun n ↦ (x n).val
  have hi : (range v).Infinite := by
    have := h.image (f := (Subtype.val : Coordinate → V)) Subtype.val_injective.injOn
    rw [← Set.range_comp] at this
    exact this
  obtain ⟨B, hb, he, hl⟩ := exists_linearIndependent Scalar (range v)
  have hB : B.Infinite := by
    intro hf
    apply hi
    apply (finite_span hf).subset
    rw [he]
    exact Submodule.subset_span
  let b := hB.natEmbedding B
  choose e hv using fun i ↦ hb (b i).property
  refine ⟨e, fun i j he ↦ b.injective (Subtype.ext ?_), ?_⟩
  · exact (hv i).symm.trans ((congrArg v he).trans (hv j))
  · have h' : (fun n ↦ (x (e n)).val) = Subtype.val ∘ b := funext hv
    rw [h']
    exact hl.comp b b.injective

theorem alternating_span {v : ℕ → V} (hv : LinearIndependent Scalar v) :
    ∃ L : Flat, (L : Set V).Infinite ∧ (∀ n, v (2 * n) ∈ L) ∧ ∀ n, v (2 * n + 1) ∉ L := by
  let A := range (fun n ↦ v (2 * n))
  have hi : A.Infinite := Set.infinite_range_of_injective fun i j he ↦ by
    have h := hv.injective he
    omega
  refine ⟨Submodule.span Scalar A, hi.mono Submodule.subset_span,
    fun n ↦ Submodule.subset_span (mem_range_self n), fun n hn ↦ ?_⟩
  apply linearIndependent_iff_notMem_span.mp hv (2 * n + 1)
  apply Submodule.span_mono (s := A) _ hn
  rintro _ ⟨i, rfl⟩
  exact ⟨2 * i, ⟨mem_univ _, show 2 * i ≠ 2 * n + 1 by omega⟩, rfl⟩

theorem finite_range_of_stable {x : ℕ → Coordinate}
    (h : ∀ L : Flat, (L : Set V).Infinite → ∃ c, ∀ᶠ n in atTop, code L (x n) = c) :
    (range x).Finite := by
  classical
  by_contra hi
  obtain ⟨e, he, hli⟩ := independent_points hi
  obtain ⟨L, hl, hm, hn⟩ := alternating_span hli
  obtain ⟨c, hc⟩ := h L hl
  have ht := he.nat_tendsto_atTop.eventually hc
  obtain ⟨N, hN⟩ := eventually_atTop.1 ht
  have h₁ : code L (x (e (2 * N))) = c := hN _ (by omega)
  have h₂ : code L (x (e (2 * N + 1))) = c := hN _ (by omega)
  rw [code_apply, ite_eq_left (hm N)] at h₁
  rw [code_apply, ite_eq_right (hn N)] at h₂
  exact one_ne_zero (h₁.trans h₂.symm)

end TopologyByExample.ConnectedCuts.Boolean
