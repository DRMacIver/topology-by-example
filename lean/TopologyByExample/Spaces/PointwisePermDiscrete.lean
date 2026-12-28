/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermGraph
public import TopologyByExample.Cardinals.SparseTwin002

/-!
# Coordinate partitions of permutation groups

Evaluating at one point gives a partition into nonempty clopen sets.
Transpositions provide a closed discrete set meeting each piece once.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

open Cardinal Cardinals Equiv

namespace Data

variable (d : Data)

theorem transposition_apply (x y : d.I) : d.act (d.transposition x y) x = y := by
  classical
  exact swap_apply_left _ _

theorem transposition_inj (x : d.I) : Function.Injective (d.transposition x) := by
  intro y z he
  exact (d.transposition_apply x y).symm.trans
    (by rw [he, d.transposition_apply])

theorem space_lower : #d.I ≤ #d.Space :=
  mk_le_of_injective (d.transposition_inj (Classical.arbitrary d.I))

theorem sectionClosed (x : d.I) :
    IsClosed (range (d.transposition x)) ∧ IsDiscrete (range (d.transposition x)) := by
  let s (z : WithDiscreteTopology d.I) := d.transposition x z.ofTopology
  have hs : Function.LeftInverse (fun g ↦ d.code g x) s := by
    intro z
    exact congrArg (WithTopology.toTopology ⊥) (d.transposition_apply x z.ofTopology)
  have he := hs.isClosedEmbedding ((continuous_apply x).comp d.embedding.continuous)
    continuous_of_discreteTopology
  have hr : range (d.transposition x) = range s := by
    ext g
    exact ⟨by rintro ⟨y, rfl⟩; exact ⟨WithTopology.toTopology ⊥ y, rfl⟩,
      by rintro ⟨z, rfl⟩; exact ⟨z.ofTopology, rfl⟩⟩
  rw [hr]
  exact ⟨he.isClosed_range, he.isInducing.isDiscrete_range⟩

theorem extent_lower : #d.I ≤ extent d.Space := by
  let x := Classical.arbitrary d.I
  obtain ⟨hc, hd⟩ := d.sectionClosed x
  exact (mk_range_eq _ (d.transposition_inj x)).symm.trans_le
    (mk_le_extent hc hd)

theorem cellularity_lower : #d.I ≤ cellularity d.Space := by
  let x := Classical.arbitrary d.I
  have hi : Function.Injective (d.window x) := by
    intro y z he
    exact (d.transposition_apply x y).symm.trans (show d.transposition x y ∈ d.window x z by
      rw [← he]
      exact d.transposition_apply x y)
  refine (mk_range_eq _ hi).symm.trans_le (mk_le_cellularity ?_ ?_)
  · rintro _ ⟨y, rfl⟩
    exact ⟨(d.window_clopen _ _).2, d.transposition x y, d.transposition_apply _ _⟩
  rintro _ ⟨y, rfl⟩ _ ⟨z, rfl⟩ h
  exact disjoint_left.mpr fun g hy hz ↦
    h (congrArg (d.window x) ((show d.act g x = y from hy).symm.trans hz))

end Data

end TopologyByExample.PointwisePerm
