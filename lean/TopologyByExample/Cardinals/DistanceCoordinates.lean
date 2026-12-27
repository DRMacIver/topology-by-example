/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.ProductWeight

/-!
# Embedding metric spaces by distance coordinates

The distances to a dense set determine the topology of a metric space.
In particular every nonempty metric space of density at most the
cardinality of an index set embeds in the corresponding power of the line.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal Topology TopologicalSpace Filter

namespace TopologyByExample.Cardinals

universe u v

variable {I : Type u} {X : Type v} [MetricSpace X]

theorem isEmbedding_distances {f : I → X} (hf : DenseRange f) :
    IsEmbedding (fun x i ↦ dist x (f i)) := by
  have hc : Continuous (fun x i ↦ dist x (f i)) :=
    continuous_pi fun _ ↦ continuous_id.dist continuous_const
  refine IsInducing.isEmbedding (isInducing_iff_nhds.mpr fun x ↦
    le_antisymm hc.continuousAt.tendsto.le_comap ?_)
  intro U hU
  obtain ⟨r, hr, hs⟩ := Metric.mem_nhds_iff.mp hU
  obtain ⟨i, hi⟩ := hf.exists_dist_lt x (half_pos hr)
  refine mem_comap.mpr ⟨{p : I → ℝ | p i < r / 2},
    (continuous_apply i).continuousAt.preimage_mem_nhds (gt_mem_nhds hi), fun y hy ↦ hs ?_⟩
  exact Metric.mem_ball.mpr ((dist_triangle_right _ _ (f i)).trans_lt
    ((add_lt_add (show dist y (f i) < r / 2 from hy) hi).trans_eq (add_halves _)))

/-- A metric space admits an embedding into the corresponding power of
the line if the index is at least its density. -/
theorem exists_embedding_real_power [Nonempty X]
    (h : lift.{u} (density X) ≤ lift.{v} #I) :
    ∃ f : X → I → ℝ, IsEmbedding f := by
  obtain ⟨D, hd, he⟩ := exists_dense_mk_le_density X
  obtain ⟨i⟩ := lift_mk_le'.mp ((lift_le.mpr he).trans h)
  have : Nonempty D := hd.nonempty.to_subtype
  have hf : DenseRange (fun j ↦ (Function.invFun i j).val) := by
    refine hd.mono fun x hx ↦ ⟨i ⟨x, hx⟩, ?_⟩
    exact congrArg Subtype.val (Function.leftInverse_invFun i.injective ⟨x, hx⟩)
  exact ⟨_, isEmbedding_distances hf⟩

universe w

/-- One of the number of coordinates and the factor weight must be
large enough to accommodate an embedded subspace. -/
theorem lift_density_le_of_embedding_power {X : Type v} [TopologicalSpace X]
    {Y : Type w} [TopologicalSpace Y] {f : X → I → Y}
    (hf : IsEmbedding f) :
    lift.{u} (density X) ≤ lift.{v} (card I) ∨
      lift.{w} (density X) ≤ lift.{v} (weight Y) := by
  have h := (lift_le.mpr (density_le_weight _)).trans
    ((lift_weight_le_of_isInducing hf.isInducing).trans (lift_le.mpr (weight_power_le I Y)))
  rw [lift_max, le_max_iff] at h
  rcases h with h | h
  · left
    rwa [← Cardinal.lift_le.{w}, Cardinal.lift_lift, Cardinal.lift_lift,
      ← Cardinal.lift_lift.{w, v, u}]
  right
  rwa [← Cardinal.lift_le.{u}, Cardinal.lift_lift, Cardinal.lift_lift,
      ← Cardinal.lift_lift.{u, v, w}]

end TopologyByExample.Cardinals
