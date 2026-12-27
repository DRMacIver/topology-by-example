/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.MonotoneConvergence
public import Mathlib.Dynamics.FixedPoints.Topology

/-!
# Approaching a fixed point from one side

On an invariant interval where the map is strictly increasing,
an orbit whose first step is upwards is strictly increasing. If
the only fixed point above the starting point is the upper endpoint,
it is the limit and is never reached in finitely many steps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample

variable {X : Type*} [Preorder X] {f : X → X} {S : Set X} {a : X}

/-- The first step of an orbit determines its direction. The map need
only be increasing on an invariant subset. -/
theorem strictMono_iterate_of_mapsTo (hf : StrictMonoOn f S) (h : MapsTo f S S)
    (ha : a ∈ S) (hlt : a < f a) : StrictMono fun n : ℕ ↦ f^[n] a := by
  apply strictMono_nat_of_lt_succ
  intro n
  induction n with
  | zero => exact hlt
  | succ n ih =>
    rw [iterate_succ_apply' _ (n + 1), iterate_succ_apply' _ n a]
    rw [iterate_succ_apply' _ n a] at ih
    exact hf (h.iterate n ha) (h (h.iterate n ha)) ih

/-- A continuous increasing map approaches the next fixed point by iteration.
The argument works in any conditionally complete linear order with its order
topology. -/
theorem iterate_tendsto_endpoint {Y : Type*} [ConditionallyCompleteLinearOrder Y]
    [TopologicalSpace Y] [OrderTopology Y] {g : Y → Y} {x y : Y}
    (hg : StrictMonoOn g (Icc x y)) (hc : Continuous g) (hxy : x ≤ y)
    (hx : x < g x) (hy : g y = y)
    (hu : ∀ z ∈ Ioc x y, g z = z → z = y) :
    StrictMono (fun n : ℕ ↦ g^[n] x) ∧ (∀ n : ℕ, g^[n] x ∈ Ico x y) ∧
      Tendsto (fun n : ℕ ↦ g^[n] x) atTop (𝓝 y) := by
  have he : x ∈ Icc x y := left_mem_Icc.mpr hxy
  have hm : MapsTo g (Icc x y) (Icc x y) := by
    intro z hz
    exact ⟨hx.le.trans (hg.monotoneOn he hz hz.1),
      (hg.monotoneOn hz (right_mem_Icc.mpr hxy) hz.2).trans hy.le⟩
  have hs := strictMono_iterate_of_mapsTo hg hm he hx
  have hb : BddAbove (range (fun n : ℕ ↦ g^[n] x)) := by
    refine ⟨y, ?_⟩
    rintro _ ⟨n, rfl⟩
    exact (hm.iterate n he).2
  have ht := tendsto_atTop_ciSup hs.monotone hb
  have hf := isFixedPt_of_tendsto_iterate ht hc.continuousAt
  have hz : (⨆ n : ℕ, g^[n] x) ∈ Ioc x y :=
    ⟨hx.trans_le (le_ciSup hb 1), ciSup_le fun n ↦ (hm.iterate n he).2⟩
  rw [hu _ hz hf] at ht
  exact ⟨hs, fun n ↦ ⟨(hm.iterate n he).1,
    (hs (Nat.lt_succ_self n)).trans_le (hm.iterate (n + 1) he).2⟩, ht⟩

end TopologyByExample
