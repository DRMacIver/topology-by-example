/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HlcDimension.Domain
import Mathlib.Tactic.TypeStar

/-!
# Reaching the other end by finitely many links

Every point can be reached by a finite chain of small closed
connected sets. Appending one more link shows the reachable set
is both open and closed in the region.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HlcDimension

open TopologicalSpace
open scoped Function
open Filter

open Metric

variable {X : Type*} [MetricSpace X]

namespace Domain

variable {d : Domain X}

/-- A finite walk starting at the first end, with the last link numbered n. -/
structure Walk (n : ℕ) (K : ℕ → d.Link) : Prop where
  /-- The first link meets the first end. -/
  start : ((K 0).piece ∩ d.start).Nonempty
  /-- Consecutive links intersect. -/
  adj : ∀ i < n, ((K i).piece ∩ (K (i + 1)).piece).Nonempty

/-- The walk reaches the other end. -/
def Through (d : Domain X) (n : ℕ) : Prop :=
  ∃ K : ℕ → d.Link, Walk n K ∧ ((K n).piece ∩ d.goal).Nonempty

private def Reach (d : Domain X) (z : X) : Prop :=
  ∃ (n : ℕ) (K : ℕ → d.Link), Walk n K ∧ z ∈ (K n).piece

private theorem Reach.extend {z : X} (hz : d.Reach z) {L : d.Link} (hl : z ∈ L.piece)
    {y : X} (hy : y ∈ L.piece) : d.Reach y := by
  obtain ⟨n, K, hw, hm⟩ := hz
  let T (i : ℕ) := if i ≤ n then K i else L
  refine ⟨n + 1, T, ⟨by simpa [T] using hw.start, ?_⟩, by simpa [T] using hy⟩
  intro i hi
  rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hi) with he | rfl
  · simpa [T, he.le, Nat.succ_le_of_lt he] using hw.adj i he
  · exact ⟨z, by simpa [T] using hm, by simpa [T] using hl⟩

variable [LocallyConnectedSpace X]

private theorem Reach.all (d : Domain X) (h : NoLocalCuts X) : d.area ⊆ {z | d.Reach z} := by
  let R := {z | d.Reach z}
  have ho : IsOpen R := by
    refine isOpen_iff_mem_nhds.mpr ?_
    intro z hz
    obtain ⟨n, K, -, hm⟩ := (show d.Reach z from hz)
    obtain ⟨L, hl⟩ := d.link_cover h ((K n).sub hm)
    exact mem_of_superset (mem_interior_iff_mem_nhds.mp hl)
      fun _ hy ↦ Reach.extend hz (interior_subset hl) hy
  obtain ⟨a, ha⟩ := d.start_nonempty
  obtain ⟨K, hk⟩ := d.link_cover h (d.start_sub ha)
  have h₀ : d.Reach a := ⟨0, fun _ ↦ K, ⟨⟨a, interior_subset hk, ha⟩, by simp⟩, interior_subset hk⟩
  refine d.connected.2.subset_of_closure_inter_subset ho ⟨a, d.start_sub ha, h₀⟩ ?_
  intro z hz
  obtain ⟨L, hl⟩ := d.link_cover h hz.2
  obtain ⟨y, hy, hyr⟩ := mem_closure_iff.mp hz.1 _ isOpen_interior hl
  exact Reach.extend hyr (interior_subset hy) (interior_subset hl)

/-- A chain with consecutive intersections joining the two ends. -/
theorem exists_through (d : Domain X) (h : NoLocalCuts X) : ∃ n, d.Through n := by
  obtain ⟨b, hb⟩ := d.goal_nonempty
  obtain ⟨n, K, hw, hbk⟩ := Reach.all d h (d.goal_sub hb)
  exact ⟨n, K, hw, b, hbk, hb⟩

end Domain

end TopologyByExample.HlcDimension
