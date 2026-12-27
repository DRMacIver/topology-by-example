/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Consecutive
public import TopologyByExample.Theorems.ConnectedCuts.NormSupport
public import TopologyByExample.Theorems.ConnectedCuts.Fill

/-!
# The norm hull on consecutive basis blocks

For every starting position require the norm to vanish on some finite
block starting there. This gives a smaller Fσδ subgroup, still containing
the subspace indicators and still without nonzero finite supports.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

/-- The full subgroup obtained by using only consecutive basis blocks. -/
def fullBlockHull : Submodule Scalar Full where
  carrier := {f | ∀ j, ∃ n ≥ j, (interval j n).norm f = 0}
  zero_mem' := fun j ↦ ⟨j, le_rfl, map_zero _⟩
  add_mem' := by
    intro f g hf hg j
    obtain ⟨n, hn, he⟩ := hf j
    obtain ⟨m, _, he'⟩ := hg j
    refine ⟨max n m, hn.trans (le_max_left _ _), ?_⟩
    rw [map_add, Window.norm_mono (interval_mono (le_max_left n m)) he,
      Window.norm_mono (interval_mono (le_max_right n m)) he', zero_add]
  smul_mem' := by
    intro c f hf j
    obtain ⟨n, hn, he⟩ := hf j
    exact ⟨n, hn, by rw [map_smul, he, smul_zero]⟩

/-- The block condition restricted to the punctured vector space. -/
def blockHull : Submodule Scalar Bits := fullBlockHull.map restriction

theorem fullSubgroup_le_blockHull : fullSubgroup V ≤ fullBlockHull := by
  apply Submodule.span_le.mpr
  rintro _ ⟨L, rfl⟩ j
  obtain ⟨n, hn, x, hx, hz, hm⟩ := meets_interval L.property j
  exact ⟨n, hn, funext (sum_indicator_coset_eq_zero (interval j n).val L.val
    (interval j n).property hz hm hx)⟩

theorem fullBlockHull_le : fullBlockHull ≤ fullHull := by
  intro f hf D hD h0
  obtain ⟨j, hj⟩ := interval_avoids hD h0
  obtain ⟨n, _, he⟩ := hf j
  exact ⟨interval j n, hj n, he⟩

theorem subgroup_le_blockHull : subgroup ≤ blockHull :=
  Submodule.map_mono fullSubgroup_le_blockHull

theorem blockHull_le : blockHull ≤ hull := Submodule.map_mono fullBlockHull_le

theorem blockHull_finFree : FinFree blockHull :=
  fun _ hf ↦ hull_finFree (blockHull_le hf)

theorem fullBlockHull_FSigmaDelta : IsFSigmaDeltaSet (fullBlockHull : Set Full) := by
  apply IsFSigmaDeltaSet.of_closed (fun j n : ℕ ↦
    {f : Full | j ≤ n ∧ (interval j n).norm f = 0})
  · intro j n
    by_cases h : j ≤ n
    · simpa [h] using (interval j n).closed_kernel
    · simp [h]
  · exact fun _ ↦ Iff.rfl

theorem blockHull_FSigmaDelta : IsFSigmaDeltaSet (blockHull : Set Bits) :=
  restriction_FSigmaDelta fullBlockHull_FSigmaDelta

end TopologyByExample.ConnectedCuts.Boolean
