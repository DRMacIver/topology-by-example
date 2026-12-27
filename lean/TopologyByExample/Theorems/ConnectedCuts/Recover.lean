/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.MomentSupport
public import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic
import Mathlib.Topology.Algebra.Monoid

/-!
# Recovering the punctured value by eventual parity

The degree-zero moment vanishes eventually. Thus the value at zero equals
the eventual sum over the nonzero vectors in the initial subspaces. In
particular, restoring this value is Borel in the product coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

namespace Moment

/-- Parity on the punctured initial subspace. -/
def parity (n : ℕ) (g : Bits) : Scalar := ∑ i ∈ (initial n).points, g i

theorem parity_continuous (n : ℕ) : Continuous (parity n) :=
  continuous_finsetSum _ fun i _ ↦ continuous_apply i

theorem parity_add_origin (f : Full) (n : ℕ) :
    parity n (restriction f) + f 0 = atStage n ∅ f := by
  classical
  simp only [atStage, sumOn_apply, mono, Finset.prod_empty, mul_one]
  rw [← Finset.sum_erase_add _ _ ((initial n).property.mem_toFinset.mpr
    (initial n).val.zero_mem), ← Window.points_image,
    Finset.sum_image Subtype.val_injective.injOn]
  rfl

theorem eventual_parity {f : Full} (hf : f ∈ full) :
    ∃ N, ∀ n ≥ N, parity n (restriction f) = f 0 := by
  obtain ⟨N, hN⟩ := mem_full.mp hf 0
  refine ⟨N, fun n hn ↦ ?_⟩
  apply add_right_cancel (b := f 0)
  rw [parity_add_origin, hN n hn ∅ le_rfl, ZModModule.add_self]

/-- The missing coordinate of a function in the punctured moment space. -/
def origin (x : space) : Scalar := (full_finFree.equiv.symm x).val 0

theorem origin_iff (x : space) (b : Scalar) :
    origin x = b ↔ ∃ N, ∀ n ≥ N, parity n x.val = b := by
  obtain ⟨N, hN⟩ := eventual_parity (full_finFree.equiv.symm x).property
  have he : restriction (full_finFree.equiv.symm x).val = x.val :=
    congrArg Subtype.val (full_finFree.equiv.apply_symm_apply x)
  rw [he] at hN
  constructor
  · exact fun h ↦ ⟨N, fun n hn ↦ (hN n hn).trans h⟩
  · rintro ⟨M, hM⟩
    exact (hN (max N M) (le_max_left _ _)).symm.trans (hM _ (le_max_right _ _))

theorem origin_borel (b : Scalar) :
    @MeasurableSet space (borel space) {x | origin x = b} := by
  let := borel space
  have : BorelSpace space := ⟨rfl⟩
  have he : {x | origin x = b} =
      ⋃ N, ⋂ n ≥ N, {x : space | parity n x.val = b} := by
    ext x
    simp only [Set.mem_iUnion, Set.mem_iInter, Set.mem_ofPred_eq, origin_iff]
  rw [he]
  apply MeasurableSet.iUnion
  intro N
  exact (isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦
    isClosed_eq ((parity_continuous n).comp continuous_subtypeVal) continuous_const).measurableSet

end Moment

end TopologyByExample.ConnectedCuts.Boolean
