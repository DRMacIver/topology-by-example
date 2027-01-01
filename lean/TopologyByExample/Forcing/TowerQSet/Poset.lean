/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerQSet.Poset

/-!
# The Laver-Prikry poset of a filter

A condition is a pair `(s, φ)` of a finite sequence of natural numbers and an assignment of a set of
values to each finite sequence, where the complement of each assigned set belongs to a given filter.
Extensions of `s` avoid the assigned values. The filter is given by a base `U`. The copies of such a
poset on `ω₁` exist under the continuum hypothesis and are σ-centred.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Hechler Avoid

namespace Tower

variable {N : Set ZFSet.{u}} [TransitiveModel N] {U F R O e φ ψ : ZFSet.{u}}

/-- The assignments whose values are disjoint from members of `U`. -/
@[expose] noncomputable def dual (N : Set ZFSet.{u}) [TransitiveModel N] (U : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun φ ↦ ∀ u ∈ natSeqs.{u}, ∃ D ∈ U, ∀ k ∈ D, ZFSet.pair u k ∉ φ)
    (powersetIn N (ZFSet.prod natSeqs ZFSet.omega))

/-- Membership in the set of assignments. -/
theorem mem_dual : φ ∈ dual N U ↔ φ ∈ N ∧ φ ⊆ ZFSet.prod natSeqs ZFSet.omega ∧
    ∀ u ∈ natSeqs.{u}, ∃ D ∈ U, ∀ k ∈ D, ZFSet.pair u k ∉ φ :=
  ZFSet.mem_sep.trans (by rw [mem_powersetIn (prod_mem natSeqs_mem omega_mem), and_assoc])

/-- The set of assignments belongs to the model. -/
theorem dual_mem (hU : U ∈ N) : dual N U ∈ N :=
  sep_mem_of_definable (((PureDelta0.ball 1 (PureDelta0.bex 3 (PureDelta0.ball 0
    (PureDelta0.pair_mem 2 0 3).not))).toDefinable1 (M := N) [natSeqs, U]
      (by simp [natSeqs_mem, hU])).of_iff fun _ _ ↦ Iff.rfl)
        (powersetIn_mem (prod_mem natSeqs_mem omega_mem))

/-- The empty assignment is allowed. -/
theorem empty_dual (h : ∃ D, D ∈ U) : ∅ ∈ dual N U :=
  let ⟨D, hD⟩ := h
  mem_dual.mpr ⟨empty_mem N, ZFSet.empty_subset _,
    fun _ _ ↦ ⟨D, hD, fun _ _ ↦ ZFSet.notMem_empty _⟩⟩

/-- The union of two assignments is allowed. -/
theorem union_dual (h : ∀ D ∈ U, ∀ D' ∈ U, ∃ E ∈ U, E ⊆ D ∧ E ⊆ D') (hφ : φ ∈ dual N U)
    (hψ : ψ ∈ dual N U) : φ ∪ ψ ∈ dual N U := by
  obtain ⟨h1, h2, h3⟩ := mem_dual.mp hφ
  obtain ⟨h1', h2', h3'⟩ := mem_dual.mp hψ
  refine mem_dual.mpr ⟨union_mem h1 h1', fun z hz ↦ (ZFSet.mem_union.mp hz).elim (h2 ·) (h2' ·),
    fun u hu ↦ ?_⟩
  obtain ⟨D, hD, h4⟩ := h3 u hu
  obtain ⟨D', hD', h4'⟩ := h3' u hu
  obtain ⟨E, hE, h5, h5'⟩ := h D hD D' hD'
  exact ⟨E, hE, fun k hk hp ↦ (ZFSet.mem_union.mp hp).elim (h4 k (h5 hk)) (h4' k (h5' hk))⟩

/-- Under the continuum hypothesis each such poset has a copy on `ω₁`. -/
theorem exists_isCopy (hCH : CHIn N) (hFM : F ∈ N)
    (hFs : F ⊆ powersetIn N (ZFSet.prod natSeqs ZFSet.omega)) (hz : ∅ ∈ F) :
    ∃ R ∈ N, R ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧
    ∃ e ∈ N, IsCopy F R (aleph1In N) e :=
  exists_isCopy_of_subset aleph1In_mem omega_subset_aleph1In
    (hasInjectionIn_card_prod_self aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In) hCH hFM
    hFs hz

end Tower

end TopologyByExample.Forcing
