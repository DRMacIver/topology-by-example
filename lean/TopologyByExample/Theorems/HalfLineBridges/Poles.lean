/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.FirstCircle
import Mathlib.Topology.Order.AtTopBotIxx
import Mathlib.Order.Interval.Set.IsoIoo
import Mathlib.Tactic.Linarith

/-!
# Neighbourhoods at the omitted points of the two strips

A neighbourhood of the omitted point contains all sufficiently late
blocks, since each block uses a bounded interval of strip coordinates
translated by a multiple of eight.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Bands

open Circles

theorem end_of_strip : Tendsto strip atTop (𝓝 pole) := by
  have hf : Tendsto coord atTop (𝓝[<] (1 : ℝ)) :=
    (tendsto_Ioo_atTop (f := orderIsoIooNegOneOne ℝ) (Order.IsSuccPrelimit.of_dense _)).mp
      (orderIsoIooNegOneOne ℝ).tendsto_atTop
  have hh : ((1 : ℝ) : Loop) = pole := by
    change _ = ((-1 : ℝ) : Loop)
    simpa only [show -(1 : ℝ) + 2 = 1 by norm_num] using
      AddCircle.coe_add_period (2 : ℝ) (-1)
  have hq : Continuous ((↑) : ℝ → Loop) := AddCircle.continuous_mk' _
  rw [← hh]
  exact (hq.tendsto 1).comp (hf.mono_right nhdsWithin_le_nhds)

theorem late {Y : Type} [TopologicalSpace Y] {f : Loop → Y} (hf : Continuous f)
    {U : Set Y} (hu : U ∈ 𝓝 (f pole)) :
    ∃ N : ℕ, ∀ k : ℕ, N ≤ k → ∀ t : ℝ, -2 ≤ t → f (strip (8 * (k : ℝ) + t)) ∈ U := by
  obtain ⟨a, ha⟩ := eventually_atTop.mp (((hf.tendsto _).comp end_of_strip) hu)
  obtain ⟨N, hN⟩ := exists_nat_gt (a + 2)
  refine ⟨N, fun k hk t ht ↦ ha _ ?_⟩
  have h : (N : ℝ) ≤ k := by exact_mod_cast hk
  linarith [Nat.cast_nonneg (α := ℝ) k]

variable {X : Type} (T : Layout X) [Countable T.leaf]

/-- The point of the first circle outside the initial chart. -/
def p := blocks T pole

/-- The point of the second circle outside its strip. -/
def q := bridges T pole

theorem separate : p T ≠ q T := by
  intro he
  have h : pole ∈ range (entry (D := T.leaf)) := by
    by_contra hn
    change north pole = (south pole : Carrier X T.leaf) at he
    rw [south_free hn] at he
    cases he
  obtain ⟨g, hg⟩ := h
  have hp : pole ∈ range strip := ⟨_, hg⟩
  rw [range_strip] at hp
  exact hp rfl

theorem p_ne (x : X) : p T ≠ embed T x := fun h ↦ by cases h

theorem q_ne (x : X) : q T ≠ embed T x :=
  fun h ↦ (complement T).ge (Or.inr (mem_range_self pole)) ⟨x, h.symm⟩

theorem few {D : Type} [Countable D] (N : ℕ) : {i : D | number i < N}.Finite :=
  (finite_Iio N).preimage number_injective.injOn

end Bands

end TopologyByExample.HalfLineBridges
