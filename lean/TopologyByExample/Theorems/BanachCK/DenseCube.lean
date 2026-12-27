/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.UnitInterval
import Mathlib.Topology.TietzeExtension
import Mathlib.Topology.MetricSpace.PiNat

/-!
# Dense maps to the Hilbert cube from large metric images

A map into a metric space with non-totally bounded image supplies a
separated sequence. The Tietze extension theorem lets us map that
sequence onto a dense subset of the Hilbert cube.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Set Metric Topology TopologicalSpace

namespace TopologyByExample.BanachCK

variable {X M : Type*} [TopologicalSpace X] [MetricSpace M]

/-- A set failing total boundedness contains an infinite uniformly separated
sequence. -/
theorem exists_isClosedEmbedding_of_not_totallyBounded {s : Set M} (hs : ¬ TotallyBounded s) :
    ∃ g : ℕ → M, IsClosedEmbedding g ∧ ∀ n, g n ∈ s := by
  rw [Metric.totallyBounded_iff] at hs
  push Not at hs
  obtain ⟨ε, hε, h⟩ := hs
  have hex (t : Finset M) (_ : ∀ x ∈ t, x ∈ s) :
      ∃ y ∈ s, ∀ x ∈ t, ε ≤ dist x y := by
    obtain ⟨y, hy, hn⟩ := not_subset.mp (h t t.finite_toSet)
    refine ⟨y, hy, fun x hx ↦ le_of_not_gt fun he ↦ hn ?_⟩
    exact mem_iUnion₂.mpr ⟨x, hx, mem_ball.mpr ((dist_comm y x).trans_lt he)⟩
  obtain ⟨g, hg, hd⟩ := exists_seq_of_forall_finset_exists (· ∈ s)
    (fun x y ↦ ε ≤ dist x y) hex
  refine ⟨g, Metric.isClosedEmbedding_of_pairwise_le_dist hε ?_, hg⟩
  intro m n hmn
  rcases lt_or_gt_of_ne hmn with hlt | hgt
  · exact hd m n hlt
  rw [dist_comm]
  exact hd n m hgt

/-- A continuous map into a metric space with image failing total boundedness
yields a continuous map with dense image in the Hilbert cube. -/
theorem exists_dense_cube_of_not_totallyBounded {f : X → M} (hf : Continuous f)
    (h : ¬ TotallyBounded (range f)) :
    ∃ p : X → ℕ → unitInterval, Continuous p ∧ DenseRange p := by
  obtain ⟨g, hg, hs⟩ := exists_isClosedEmbedding_of_not_totallyBounded h
  let d := denseSeq (ℕ → unitInterval)
  let v : C(ℕ, ℕ → ℝ) := ⟨fun n i ↦ d n i, continuous_of_discreteTopology⟩
  obtain ⟨w, hw⟩ := ContinuousMap.exists_extension' hg v
  let p : X → ℕ → unitInterval := fun x i ↦ projIcc 0 1 zero_le_one (w (f x) i)
  refine ⟨p, continuous_pi fun i ↦ continuous_projIcc.comp
    ((continuous_apply i).comp (w.continuous.comp hf)), (denseRange_denseSeq _).mono ?_⟩
  rintro _ ⟨n, rfl⟩
  obtain ⟨x, hx⟩ := hs n
  refine ⟨x, funext fun i ↦ ?_⟩
  change projIcc 0 1 zero_le_one (w (f x) i) = d n i
  rw [hx, show w (g n) = v n from congrFun hw n]
  exact projIcc_val zero_le_one (d n i)

end TopologyByExample.BanachCK
