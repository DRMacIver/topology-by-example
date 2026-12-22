/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Path
public import Mathlib.Topology.Metrizable.Basic
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Topology.Sequences
import TopologyByExample.Theorems.SparseTwin022

/-!
# Countable blocks meeting sequences of paths

For each sequence of paths between distinct endpoints, choose one point on
each path. A Bernstein recursion makes all the choices distinct, even between
different sequences. Thin each sequence of selected points to a convergent
subsequence if one exists. Otherwise the full range is already closed.
The retained ranges form disjoint countable blocks, each with at most one
additional point in its closure. Give every remaining point its own block.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Set TopologicalSpace Filter Topology
open scoped unitInterval

namespace TopologyByExample.BlockTip

open BernsteinRecursion

/-- A test is a sequence of paths, each with distinct endpoints. -/
abbrev Tests (X : Type) [TopologicalSpace X] := ℕ → {p : C(I, X) // p 0 ≠ p 1}

private theorem range_card {X : Type} [TopologicalSpace X] [MetrizableSpace X]
    (p : C(I, X)) (hne : p 0 ≠ p 1) : #(range p) = 𝔠 := by
  let := metrizableSpaceMetric X
  refine le_antisymm (mk_range_le.trans_eq mk_unitInterval) ?_
  let d (x : X) := dist (p 0) x
  have hi : Icc 0 (dist (p 0) (p 1)) ⊆ d '' range p := by
    rw [← range_comp]
    have h : Continuous (d ∘ p) := continuous_const.dist p.continuous
    simpa only [Function.comp_apply, d, dist_self] using intermediate_value_univ 0 1 h
  rw [← mk_Icc_real (dist_pos.mpr hne)]
  exact (mk_le_mk_of_subset hi).trans mk_image_le

private theorem representatives (X : Type) [TopologicalSpace X] [MetrizableSpace X]
    [SecondCountableTopology X] :
    ∃ f : Tests X × ℕ → X, Function.Injective f ∧
      ∀ q n, f (q, n) ∈ range (q n).val := by
  classical
  rcases isEmpty_or_nonempty (Tests X × ℕ) with ht | ht
  · exact ⟨isEmptyElim, fun a ↦ isEmptyElim a, fun q n ↦ isEmptyElim (q, n)⟩
  have hT : #(Tests X × ℕ) ≤ #Index := by
    rw [cardinal_index, mk_prod, mk_nat, lift_id, lift_id]
    have hb : #(Tests X) ≤ 𝔠 := by
      rw [Tests, mk_arrow, mk_nat, lift_id, lift_id]
      have hm : #C(I, X) ≤ 𝔠 := cardinal_mk_le_continuum_of_secondCountable_t0
      exact (power_le_power_right ((mk_subtype_le _).trans hm)).trans_eq continuum_power_aleph0
    exact (mul_le_mul' hb aleph0_le_continuum).trans_eq continuum_mul_self
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hT
  let task := Function.invFun e
  let A : Index → Set X := fun i ↦ range ((task i).1 (task i).2).val
  have hA (i : Index) : #(A i) = 𝔠 := range_card _ ((task i).1 (task i).2).property
  refine ⟨fun a ↦ (pairs A hA (e a)).1, (first_injective A hA).comp e.injective,
    fun q n ↦ ?_⟩
  have h := (pairs_spec A hA (e (q, n))).1
  simpa only [A, task, Function.leftInverse_invFun e.injective (q, n)] using h

private theorem thin {X : Type} [TopologicalSpace X] [MetrizableSpace X] (u : ℕ → X) :
    ∃ (φ : ℕ → ℕ) (x : X), StrictMono φ ∧
      closure (range (u ∘ φ)) ⊆ insert x (range (u ∘ φ)) := by
  by_cases h : ∃ (x : X) (φ : ℕ → ℕ), StrictMono φ ∧ Tendsto (u ∘ φ) atTop (𝓝 x)
  · obtain ⟨x, φ, hm, ht⟩ := h
    exact ⟨φ, x, hm, closure_minimal (subset_insert _ _) ht.isCompact_insert_range.isClosed⟩
  · have hc : IsClosed (range u) :=
      isClosed_range_of_not_tendsto fun x φ hm ht ↦ h ⟨x, φ, hm, ht⟩
    exact ⟨id, u 0, strictMono_id, hc.closure_eq.subset.trans (subset_insert _ _)⟩

/-- A partition into countable blocks whose closures meet only finitely many
blocks. Each test has a subsequence of paths all meeting the block it labels. -/
theorem exists_blocks (X : Type) [TopologicalSpace X] [MetrizableSpace X]
    [SecondCountableTopology X] :
    ∃ c : X → Tests X ⊕ X, (∀ b, (c ⁻¹' {b}).Countable) ∧
      (∀ b, (c '' closure (c ⁻¹' {b})).Finite) ∧
      ∀ q : Tests X, ∃ φ : ℕ → ℕ, StrictMono φ ∧
        ∀ n, ∃ t, c ((q (φ n)).val t) = Sum.inl q := by
  classical
  obtain ⟨f, hf, hr⟩ := representatives X
  choose φ l hφ hl using fun q : Tests X ↦ thin (fun n ↦ f (q, n))
  let u : Tests X × ℕ → X := fun a ↦ f (a.1, φ a.1 a.2)
  have hu : Function.Injective u := by
    rintro ⟨q, n⟩ ⟨r, m⟩ h
    obtain ⟨rfl, he⟩ := Prod.mk.inj (hf h)
    exact Prod.ext rfl ((hφ q).injective he)
  let c := Function.extend u (fun a ↦ Sum.inl a.1) Sum.inr
  have hit (q : Tests X) (n : ℕ) : c (u (q, n)) = Sum.inl q :=
    hu.extend_apply _ _ _
  have other {x : X} (hx : x ∉ range u) : c x = Sum.inr x :=
    Function.extend_apply' _ _ _ hx
  have fibres (b : Tests X ⊕ X) :
      (c ⁻¹' {b}).Countable ∧ (c '' closure (c ⁻¹' {b})).Finite := by
    cases b with
    | inl q =>
      have sub : c ⁻¹' {Sum.inl q} ⊆ range (fun n ↦ u (q, n)) := by
        intro x hx
        change c x = Sum.inl q at hx
        by_cases h : x ∈ range u
        · obtain ⟨⟨r, n⟩, rfl⟩ := h
          rw [hit] at hx
          exact ⟨n, by rw [Sum.inl.inj hx]⟩
        · rw [other h] at hx
          cases hx
      refine ⟨(countable_range _).mono sub,
        ((finite_singleton (Sum.inl q)).insert (c (l q))).subset ?_⟩
      rintro _ ⟨x, hx, rfl⟩
      rcases hl q (closure_mono sub hx) with rfl | ⟨n, rfl⟩
      · exact .inl rfl
      · exact .inr (hit q n)
    | inr y =>
      have sub : c ⁻¹' {Sum.inr y} ⊆ {y} := by
        intro x hx
        change c x = Sum.inr y at hx
        by_cases h : x ∈ range u
        · obtain ⟨⟨q, n⟩, rfl⟩ := h
          rw [hit] at hx
          cases hx
        · rw [other h] at hx
          exact Sum.inr.inj hx
      exact ⟨(countable_singleton _).mono sub,
        ((finite_singleton _).subset (closure_minimal sub isClosed_singleton)).image c⟩
  refine ⟨c, fun b ↦ (fibres b).1, fun b ↦ (fibres b).2, fun q ↦ ⟨φ q, hφ q, fun n ↦ ?_⟩⟩
  obtain ⟨t, ht⟩ := hr q (φ q n)
  exact ⟨t, (congrArg c ht).trans (hit q n)⟩

end TopologyByExample.BlockTip
