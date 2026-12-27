/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermModels
public import TopologyByExample.Spaces.PointwisePermChoquet
public import TopologyByExample.Theorems.CompleteProperties

/-!
# The dense image in the full permutation group

Čech-completeness would realise the group as a dense Gδ in the full
symmetric group. Since the latter is Baire, every translate meets it,
so the subgroup must be the entire group.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

namespace Data

variable (d : Data)

/-- Include the group in the full symmetric group. -/
def includePerm (g : d.Space) : (symmetric d.I).Space :=
  (symmetric d.I).ofPerm (d.act g) (symmetric_case d.I _)

theorem dense_range : Dense (range d.includePerm) := by
  refine (symmetric d.I).dense_finite.mono fun f hf ↦ ?_
  exact ⟨d.ofFinite _ hf, rfl⟩

theorem dense_embedding : IsDenseEmbedding d.includePerm := by
  have he := (symmetric d.I).embedding
  have hi : IsEmbedding d.includePerm := IsEmbedding.of_comp
    (he.continuous_iff.mpr d.embedding.continuous) he.continuous d.embedding
  exact ⟨⟨hi.isInducing, d.dense_range⟩, hi.injective⟩

theorem full_of_cech (h : CechCompleteSpace d.Space) : d.Full := by
  let s := symmetric d.I
  have := s.strong (symmetric_case d.I).containsCountable
  have := StronglyChoquetSpace.baire (X := s.Space)
  have hc := CechCompleteSpace.isGδ_range d.dense_embedding
  intro g
  let a := s.ofPerm g (symmetric_case d.I g)
  obtain ⟨_, ⟨u, rfl⟩, ⟨v, hv⟩⟩ :=
    (Dense.inter_of_Gδ hc (hc.preimage (continuous_const_mul a)) d.dense_range
      (d.dense_range.preimage (isOpenMap_mul_left a))).nonempty
  have he : d.act v = g * d.act u := congrArg s.act hv
  have hm (f : d.Space) : d.act f ∈ d.perms := (show d.perms from f).property
  have hv' := d.perms.mul_mem (hm v) (d.perms.inv_mem (hm u))
  rwa [he, mul_inv_cancel_right] at hv'

end Data

end TopologyByExample.PointwisePerm
