/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.MomentCoefficients
import Mathlib.Data.Finset.Lattice.Fold

/-!
# The coefficient rows for the moment condition

Measure the gap of a finite subset of the natural numbers by the
number of missing indices in the smallest initial segment containing
it. Eventual vanishing at each bounded degree is equivalent to finite
support of the coefficient array in each gap row.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

namespace Moment

/-- The length of the shortest initial segment containing the set. -/
def width (s : Finset ℕ) : ℕ := s.sup Nat.succ

theorem width_le {s : Finset ℕ} {n : ℕ} : width s ≤ n ↔ s ⊆ Finset.range n := by
  rw [width, Finset.sup_le_iff]
  exact ⟨fun h i hi ↦ Finset.mem_range.mpr (h i hi),
    fun h _ hi ↦ Finset.mem_range.mp (h hi)⟩

theorem subset_width (s : Finset ℕ) : s ⊆ Finset.range (width s) :=
  width_le.mp le_rfl

/-- Missing basis indices up through the last index of the set. -/
def gap (s : Finset ℕ) : ℕ := width s - s.card

/-- Finite support separately in each row of fixed gap. -/
def FiniteRows (a : Array) : Prop :=
  ∀ d, {s : Finset ℕ | gap s = d ∧ a s ≠ 0}.Finite

theorem finiteRows_of_mem {f : Full} (hf : f ∈ full) : FiniteRows (coeff f) := by
  intro d
  obtain ⟨N, hN⟩ := mem_full.mp hf d
  apply (Finset.range N).powerset.finite_toSet.subset
  rintro s ⟨hs, hn⟩
  apply Finset.mem_powerset.mpr
  apply width_le.mp
  by_contra! h
  exact hn (vanish_iff.mp (hN _ h.le) s (subset_width s) hs.le)

theorem FiniteRows.bounded {a : Array} (h : FiniteRows a) (k : ℕ) :
    {s : Finset ℕ | gap s ≤ k ∧ a s ≠ 0}.Finite := by
  refine ((finite_Iic k).biUnion (fun d _ ↦ h d)).subset ?_
  rintro s ⟨hs, hn⟩
  exact mem_iUnion₂.mpr ⟨gap s, hs, rfl, hn⟩

theorem mem_of_finiteRows {f : Full} (hf : FiniteRows (coeff f)) : f ∈ full := by
  intro k
  obtain ⟨m, hm⟩ := ((hf.bounded k).image Finset.card).bddAbove
  refine ⟨m + k + 1, fun n hn ↦ vanish_iff.mpr ?_⟩
  intro s hs hk
  by_contra he
  have hg : gap s ≤ k := (Nat.sub_le_sub_right (width_le.mpr hs) _).trans hk
  have hl : s.card ≤ m := hm (mem_image_of_mem _ (show gap s ≤ k ∧ coeff f s ≠ 0 from
    ⟨hg, he⟩))
  omega

theorem mem_full_iff_finiteRows {f : Full} : f ∈ full ↔ FiniteRows (coeff f) :=
  ⟨finiteRows_of_mem, mem_of_finiteRows⟩

end Moment

end TopologyByExample.ConnectedCuts.Boolean
