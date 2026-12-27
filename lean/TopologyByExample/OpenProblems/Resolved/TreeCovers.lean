/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.Theorems.Consolidated.TreeLike
public import TopologyByExample.OpenProblems.Resolved.TreeFamilies

/-!
# Tree covers from coherent systems of small continua

A unicoherent metric continuum has tree covers of arbitrarily small mesh as soon as every
sufficiently fine net carries a system of small continua, one for each point of the net, such that
the continua of neighbouring points meet.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.TreeFamilies

open Labels

/-- For each `δ` some net with small mesh carries a system of continua of size `δ` such that the
continua of neighbouring points meet. -/
@[expose] public def Coherent (X : Type) [MetricSpace X] : Prop :=
  ∀ δ : ℝ, 0 < δ → ∃ (V : Type) (_ : Finite V) (p : V → X) (η : ℝ) (K : V → Set X),
    0 < η ∧ η ≤ δ ∧ (∀ x, ∃ v, dist x (p v) ≤ η) ∧
    (∀ v, IsCompact (K v) ∧ IsConnected (K v) ∧ K v ⊆ Metric.closedBall (p v) δ) ∧
    ∀ u v, dist (p u) (p v) ≤ 2 * η → (K u ∩ K v).Nonempty

/-- Coherent systems of continua give tree covers. -/
public theorem hasTreeCovers {X : Type} [MetricSpace X] [CompactSpace X] [ConnectedSpace X]
    (hX : Unicoherent X) (h : Coherent X) : TreeLike.HasTreeCovers X := by
  refine TreeLike.hasTreeCovers_of_forall_ball fun ε hε ↦ ?_
  obtain ⟨V, _, p, η, K, hη, hηδ, hnet, hK, hKK⟩ := h (ε / 4) (by positivity)
  obtain ⟨ι, _, G, O, hO, hsmall⟩ := exists_treeCover hX (fun v ↦ (hK v).1) (fun v ↦ (hK v).2.1)
    (F := fun v ↦ Metric.closedBall (p v) η) (fun v ↦ Metric.isClosed_closedBall)
    (fun v ↦ ⟨p v, Metric.mem_closedBall_self hη.le⟩) (fun x ↦ hnet x) fun u v ⟨x, hu, hv⟩ ↦ by
      rw [Metric.mem_closedBall] at hu hv
      refine hKK u v ?_
      rw [dist_comm] at hu
      linarith [dist_triangle (p u) x (p v)]
  refine ⟨_, _, _, hO.comap_equiv (Fintype.equivFin ι).symm, fun j ↦ ?_⟩
  obtain ⟨v, hv⟩ := hsmall ((Fintype.equivFin ι).symm j)
  refine ⟨p v, fun x hx ↦ ?_⟩
  obtain ⟨u, hu, y, hyu, hyv⟩ := hv x hx
  have h1 := (hK u).2.2 hyu
  have h2 := (hK v).2.2 hyv
  rw [Metric.mem_closedBall] at hu h1 h2
  rw [Metric.mem_ball]
  rw [dist_comm] at h1
  linarith [dist_triangle4 x (p u) y (p v)]

end TopologyByExample.OpenProblems.Resolved.TreeFamilies
