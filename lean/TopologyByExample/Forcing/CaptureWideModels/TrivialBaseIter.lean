/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.TowerPlan

/-!
# Indiscrete wide iteration book `trivialBaseIter`

To invoke `PairIter.limit_ccc_of_coverage` (which only uses the pattern
preparation of the empty prefix `I₀.stage ∅ h0`), we construct the
canonical indiscrete book `f₀` on any ordinal cut `δ ⊆ C.κ`, where every
pair of entries is declared comparable at every condition.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CapturePatterns CaptureIteration CaptureIteration.Plan

variable {M : CTM.{u}} {C : Plan M.carrier true} {δ : ZFSet.{u}}

/-- On any ordinal cut `δ ⊆ C.κ`, the indiscrete book assigning
`ZFSet.prod (C.pool j) (ZFSet.prod entries entries)` to every `j ∈ δ` forms a
valid `C.Iter f₀ δ` with `restrict f₀ ∅ = ∅`. -/
theorem exists_trivialBaseIter (hδ : δ ∈ M.carrier) (hord : δ.IsOrdinal) (hsub : δ ⊆ C.κ) :
    ∃ f₀, C.Iter f₀ δ ∧ restrict f₀ ∅ = ∅ := by
  have hE : entries M.carrier true ∈ M.carrier := entries_mem (V := M.carrier) true
  have hEE : ZFSet.prod (entries M.carrier true) (entries M.carrier true) ∈ M.carrier :=
    prod_mem hE hE
  have hR : C.reservoir ∈ M.carrier := C.reservoir_mem
  have hcod : powersetIn M.carrier
      (ZFSet.prod C.reservoir
        (ZFSet.prod (entries M.carrier true) (entries M.carrier true))) ∈ M.carrier :=
    powersetIn_mem (prod_mem hR hEE)
  let rowOf (j : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.prod (C.pool j) (ZFSet.prod (entries M.carrier true) (entries M.carrier true))
  have hdef : Definable2 M.carrier fun j y ↦
      ∀ z ∈ M.carrier, z ∈ y ↔
        ∃ u ∈ C.pool j, ∃ e₁ ∈ entries M.carrier true, ∃ e₂ ∈ entries M.carrier true,
          z = ZFSet.pair u (ZFSet.pair e₁ e₂) := by
    zfdef [C.pool_def, C.pool_internal]
  have hdef' : Definable2 M.carrier fun j y ↦ y = rowOf j :=
    hdef.of_iff fun ρ hρ ↦ by
      have hrm : rowOf (ρ 0) ∈ M.carrier := prod_mem (C.pool_mem (hρ 0)) hEE
      have hiff : ∀ z, z ∈ rowOf (ρ 0) ↔
          ∃ u ∈ C.pool (ρ 0), ∃ e₁ ∈ entries M.carrier true, ∃ e₂ ∈ entries M.carrier true,
            z = ZFSet.pair u (ZFSet.pair e₁ e₂) := fun z ↦ by
        simp only [rowOf, ZFSet.mem_prod]
        constructor
        · rintro ⟨u, hu, w, ⟨e₁, he₁, e₂, he₂, rfl⟩, rfl⟩
          exact ⟨u, hu, e₁, he₁, e₂, he₂, rfl⟩
        · rintro ⟨u, hu, e₁, he₁, e₂, he₂, rfl⟩
          exact ⟨u, hu, ZFSet.pair e₁ e₂, ⟨e₁, he₁, e₂, he₂, rfl⟩, rfl⟩
      constructor
      · intro hall; refine ZFSet.ext fun z ↦ ?_
        by_cases hz : z ∈ M.carrier
        · exact (hall z hz).trans (hiff z).symm
        · exact ⟨fun h ↦ (hz (TransitiveModel.trans (hρ 1) h)).elim,
            fun h ↦ (hz (TransitiveModel.trans hrm h)).elim⟩
      · intro he z _; rw [he]; exact hiff z
  obtain ⟨f₀, hf₀m, hf₀f, hf₀s⟩ := exists_selector_of_definable hδ hcod hdef' fun j hj ↦
    ⟨rowOf j, (mem_powersetIn (prod_mem hR hEE)).mpr
      ⟨prod_mem (C.pool_mem (TransitiveModel.trans hδ hj)) hEE, fun z hz ↦ by
        obtain ⟨u, hu, w, hw, rfl⟩ := ZFSet.mem_prod.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_sep.mp hu).1, hw⟩⟩, rfl⟩
  have hmem_t : ∀ {j u e₁ e₂}, j ∈ δ → C.Valid j u →
      e₁ ∈ entries M.carrier true → e₂ ∈ entries M.carrier true →
      Test f₀ j u e₁ e₂ := by
    intro j u e₁ e₂ hj hu he₁ he₂
    change ZFSet.pair u (ZFSet.pair e₁ e₂) ∈ apply f₀ j
    rw [hf₀s j hj]
    exact ZFSet.pair_mem_prod.mpr ⟨mem_pool.mpr hu, ZFSet.pair_mem_prod.mpr ⟨he₁, he₂⟩⟩
  refine ⟨f₀, ⟨hδ, hord, hsub, hf₀m, isFunction_of_isFunc hf₀f,
      fun j hj ↦ (dom_eq_of_isFunc hf₀f).symm ▸ hj,
      fun j hj ↦ ⟨?_, ?_, ?_, ?_⟩⟩, ?_⟩
  · intro u e hu he; exact hmem_t hj hu he he
  · intro u e e' e'' hu he _ he'' _ _; exact hmem_t hj hu he he''
  · intro u v e e' hu _ _ he he' _; exact hmem_t hj hu he he'
  · intro n ξ η hn hξ hη
    have hidx : n ∈ letters M.carrier true := hn
    exact ⟨ξ, hξ, fun u hu ↦
      ⟨hmem_t hj (mem_pool.mp hu) (ZFSet.pair_mem_prod.mpr ⟨hidx, hξ⟩)
          (ZFSet.pair_mem_prod.mpr ⟨hidx, hξ⟩),
       hmem_t hj (mem_pool.mp hu) (ZFSet.pair_mem_prod.mpr ⟨hidx, hξ⟩)
          (ZFSet.pair_mem_prod.mpr ⟨hidx, hη⟩)⟩⟩
  · ext z; rw [mem_restrict]
    exact ⟨fun ⟨_, _, hk, _, _⟩ ↦ (ZFSet.notMem_empty _ hk).elim,
      fun h ↦ (ZFSet.notMem_empty _ h).elim⟩

end TopologyByExample.Forcing.CaptureWideModels
