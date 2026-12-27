/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveGroup.MoveBound
public import Mathlib.Topology.UniformSpace.Pi
import Mathlib.Topology.Algebra.Monoid

/-!
# Passing from simple to complete controls

Simple sequences have dense image in the product of the completions. For a
fixed cylinder the orbit map is uniformly continuous, since it sees only a
finite prefix of the controls.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

open UniformSpace
open scoped Uniformity

noncomputable section

/-- The acting product. -/
abbrev Controls (B : Base) := ℕ → EventGroup B

variable {B : Base}

/-- Embed each control in the corresponding completion. -/
def embed (b : ℕ → Event B) : Controls B := fun i ↦ b i

theorem embed_add (b c : ℕ → Event B) : embed (b + c) = embed b + embed c :=
  funext fun i ↦ Completion.coe_add (b i) (c i)

theorem embed_zero : embed (0 : ℕ → Event B) = 0 := funext fun _ ↦ Completion.coe_zero

theorem dense_embed : DenseRange (embed (B := B)) :=
  DenseRange.piMap (f := fun _ : ℕ ↦ ((↑) : Event B → EventGroup B))
    fun _ ↦ Completion.denseRange_coe

theorem inducing_embed : IsUniformInducing (embed (B := B)) := by
  constructor
  rw [Pi.uniformity, Pi.uniformity, Filter.comap_iInf]
  refine iInf_congr fun i ↦ ?_
  rw [← (Completion.isUniformInducing_coe (Event B)).comap_uniformity, Filter.comap_comap,
    Filter.comap_comap]
  rfl

theorem uc_move (e : Event B.extend) :
    UniformContinuous (fun b : ℕ → Event B ↦ (move b e : EventGroup B.extend)) := by
  let P := (ℕ → Event B) × (ℕ → Event B)
  let d (i : ℕ) (p : P) := dist (p.1 i) (p.2 i)
  have hd (i : ℕ) : Tendsto (d i) (𝓤 (ℕ → Event B)) (𝓝 0) :=
    tendsto_uniformity_iff_dist_tendsto_zero.mp
      (Pi.uniformContinuous_proj (fun _ : ℕ ↦ Event B) i)
  have hs := tendsto_finsetSum (Finset.range e.finite.choose) fun i _ ↦ hd i
  rw [Finset.sum_const_zero] at hs
  refine Metric.uniformity_basis_dist.tendsto_right_iff.mpr fun ε hε ↦ ?_
  filter_upwards [hs.eventually (gt_mem_nhds hε)] with p hp
  rw [Completion.dist_eq]
  exact (move_change _ _ e).trans_lt hp

/-- The extended orbit of a simple event. -/
def orbit (b : Controls B) (e : Event B.extend) : EventGroup B.extend :=
  (inducing_embed.isDenseInducing dense_embed).extend
    (fun a ↦ (move a e : EventGroup B.extend)) b

theorem uc_orbit (e : Event B.extend) : UniformContinuous (fun b ↦ orbit b e) :=
  uniformContinuous_uniformly_extend inducing_embed dense_embed (uc_move e)

theorem orbit_embed (b : ℕ → Event B) (e : Event B.extend) :
    orbit (embed b) e = (move b e : EventGroup B.extend) :=
  uniformly_extend_of_ind inducing_embed dense_embed (uc_move e) b

end
end TopologyByExample.InjectiveGroup
