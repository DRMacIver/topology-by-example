/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeletionChoquetPlan

/-!
# Replies enforcing finitely many closed envelopes

Retain a small metric neighbourhood, an ordinary closed neighbourhood,
and one guard for each pair of earlier move and envelope numbers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.DeletionChoquet.Plan

open Set Filter Topology TopologicalSpace IdealRefinement


variable {X : Type*} [MetricSpace X] {J : Order.Ideal (Set X)} (L : Plan J)

/-- The requirements imposed when choosing a reply on turn n. -/
structure Reply (n : ℕ) (t : Fin n → Move J) (p : Move J)
    (R : Set (IdealRefinement J)) : Prop where
  legal : p.2 ∈ 𝓝 p.1 → R ∈ 𝓝 p.1
  sub : R ⊆ p.2
  small : ∀ z ∈ R, dist (toBase z) (toBase p.1) < 1 / (n + 1 : ℝ)
  kept : closure (toBase '' R) ⊆ L.region p
  mark : ∀ i j : Fin n, ∀ y ∈ closure (toBase '' R),
    y ∈ L.part (t i) j → toBase p.1 ∈ L.part (t i) j
  unique : ∀ i j : Fin n, ∀ z ∈ R, toBase z ∈ L.part (t i) j → z = p.1

theorem reply_exists (n : ℕ) (t : Fin n → Move J) (p : Move J) :
    ∃ R, L.Reply n t p R := by
  classical
  obtain ⟨K, hk, hc, hs⟩ := exists_mem_nhds_isClosed_subset (L.near p)
  choose U hu hm he using fun i j : Fin n ↦
    guard_exists p.1 (L.closed (t i) j) (L.allowed (t i) j)
  let B := Metric.ball (toBase p.1) (1 / (n + 1 : ℝ))
  let R := p.2 ∩ toBase ⁻¹' B ∩ toBase ⁻¹' K ∩ ⋂ i, ⋂ j, U i j
  have hsub (i j : Fin n) : R ⊆ U i j := fun _ hz ↦
    mem_iInter.mp (mem_iInter.mp hz.2 i) j
  refine ⟨R, ⟨?_, fun _ hz ↦ hz.1.1.1, fun _ hz ↦ hz.1.1.2, ?_, ?_, ?_⟩⟩
  · intro h
    have hb : B ∈ 𝓝 (toBase p.1) := Metric.ball_mem_nhds _ (by positivity)
    exact inter_mem (inter_mem (inter_mem h
      (continuous_toBase.continuousAt.preimage_mem_nhds hb))
      (continuous_toBase.continuousAt.preimage_mem_nhds hk))
      (iInter_mem.mpr fun i ↦ iInter_mem.mpr (hu i))
  · have ha : toBase '' R ⊆ K := image_subset_iff.mpr fun _ hz ↦ hz.1.2
    exact (closure_minimal ha hc).trans hs
  · exact fun i j y hy ↦ hm i j y (closure_mono (image_mono (hsub i j)) hy)
  · exact fun i j z hz ↦ he i j z (hsub i j hz)

end TopologyByExample.DeletionChoquet.Plan
