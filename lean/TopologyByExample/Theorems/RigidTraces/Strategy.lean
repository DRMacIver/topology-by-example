/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointGames
public import Mathlib.Topology.Metrizable.CompletelyMetrizable
import Mathlib.Topology.MetricSpace.Cauchy
import Mathlib.Topology.Order.IsLUB
public import Mathlib.Topology.GDelta.Basic

/-!
# A strong Choquet strategy from small projected closures

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.RigidTraces

open Metric

variable {Y A : Type*} [TopologicalSpace Y] [TopologicalSpace A]

private theorem tests {M : Set A} (h : IsMeagre M) :
    ∃ D : ℕ → Set A, (∀ n, IsOpen (D n) ∧ Dense (D n)) ∧ (⋂ n, D n) ⊆ Mᶜ := by
  obtain ⟨T, ho, hd, hc, hs⟩ := mem_residual_iff.mp h
  obtain ⟨D, he⟩ := (hc.insert univ).exists_eq_range (insert_nonempty _ _)
  refine ⟨D, fun n ↦ ?_, fun _ hx ↦ hs (mem_sInter.mpr fun t ht ↦ ?_)⟩
  · have hn : D n ∈ insert univ T := he.symm ▸ mem_range_self n
    rcases hn with he | hm
    · rw [he]
      exact ⟨isOpen_univ, dense_univ⟩
    exact ⟨ho _ hm, hd _ hm⟩
  obtain ⟨n, rfl⟩ := (he ▸ mem_insert_of_mem univ ht : t ∈ range D)
  exact mem_iInter.mp hx n

/-- Shrink the moves in a complete metric and avoid the exceptional
set one dense open test at a time. At a marked point the point itself
may be the only exception to the test. -/
theorem projected_strategy [IsCompletelyMetrizableSpace A] {g : Y → A} (hg : Continuous g)
    (hm : IsMeagre (closure (range g) \ range g))
    (h : ∀ y : Y, ∀ U ∈ 𝓝 y, ∀ D : Set A, IsOpen D → Dense D →
      ∃ V ∈ 𝓝 y, V ⊆ U ∧ g ⁻¹' closure (g '' V) ⊆ U ∧ closure (g '' V) ⊆ insert (g y) D) :
    StronglyChoquetSpace Y := by
  let := upgradeIsCompletelyMetrizable A
  obtain ⟨D, ho, hs⟩ := tests hm
  obtain ⟨r, _, hp, hr⟩ := exists_seq_strictAnti_tendsto (0 : ℝ)
  refine StronglyChoquetSpace.tactic (fun n y U V ↦
    g ⁻¹' closure (g '' V) ⊆ U ∧ closure (g '' V) ⊆ insert (g y) (D n) ∧
      V ⊆ g ⁻¹' ball (g y) (r n)) ?_ ?_
  · intro n y U hu
    have hw := inter_mem hu ((isOpen_ball.preimage hg).mem_nhds (mem_ball_self (hp n)))
    obtain ⟨V, hv, hsub, hc, ha⟩ := h y _ hw _ (ho n).1 (ho n).2
    exact ⟨V, hv, hsub.trans inter_subset_left, hc.trans inter_subset_left, ha,
      hsub.trans inter_subset_right⟩
  intro y U hu hanti hw
  choose V hv hsub ha hnext using hw
  have hm {n m : ℕ} (hle : n ≤ m) : y m ∈ V n := by
    rcases hle.eq_or_lt with rfl | hlt
    · exact mem_of_mem_nhds (hv n)
    exact hnext n (hanti hlt (mem_of_mem_nhds (hu m)))
  have hc : CauchySeq (g ∘ y) := by
    refine cauchySeq_of_le_tendsto_0 (fun n ↦ r n + r n) (fun i j n hi hj ↦ ?_)
      (by simpa using hr.add hr)
    exact (dist_triangle_right _ _ (g (y n))).trans (add_le_add
      (mem_ball.mp ((ha n).2.2 (hm hi))).le (mem_ball.mp ((ha n).2.2 (hm hj))).le)
  obtain ⟨z, hz⟩ := cauchySeq_tendsto_of_complete hc
  have hcl (n) : z ∈ closure (g '' V n) := by
    refine isClosed_closure.mem_of_tendsto hz ?_
    filter_upwards [Ici_mem_atTop n] with m hnm
    exact subset_closure (mem_image_of_mem g (hm hnm))
  have hin : z ∈ range g := by
    by_contra hz
    refine hs (mem_iInter.mpr fun n ↦ ?_) ⟨closure_mono (image_subset_range _ _) (hcl 0), hz⟩
    exact ((ha n).2.1 (hcl n)).resolve_left fun he ↦ hz ⟨_, he.symm⟩
  obtain ⟨x, rfl⟩ := hin
  exact ⟨x, fun n ↦ (ha n).1 (hcl n)⟩

end TopologyByExample.RigidTraces
