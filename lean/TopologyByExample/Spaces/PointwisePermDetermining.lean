/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermMetrizable
public import TopologyByExample.Spaces.PointwisePermSequential
public import TopologyByExample.Theorems.DeterminingCoverGroups
public import TopologyByExample.Theorems.DeterminingCoverGame

/-!
# Determining covers of permutation groups

A point-countable determining cover with Gδ points already implies
metrizability. For permutations of countable support the A-space
criterion explains the obstruction for first-countable members.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

open DeterminingCover

namespace Data

variable (d : Data)

theorem aSpace (h : d.Supported) : ASpace d.Space :=
  let _ := d.game h
  game_a

theorem determining_iff :
    (∃ c : Cover d.Space, ∀ P ∈ c.family, ∀ p : P, IsGδ ({p} : Set P)) ↔
      Countable d.I := by
  constructor
  · rintro ⟨c, hc⟩
    exact d.countable_of_points (c.points hc)
  intro h
  have := d.second h
  have hd (U : Set d.Space) : IsOpen U ↔
      ∀ P ∈ ({univ} : Set (Set d.Space)), IsOpen ((Subtype.val : P → d.Space) ⁻¹' U) := by
    refine ⟨fun h _ _ ↦ h.preimage continuous_subtypeVal, ?_⟩
    intro ho
    exact (ho univ rfl).preimage (Homeomorph.Set.univ d.Space).symm.continuous
  refine ⟨⟨{univ}, sUnion_singleton _, hd, fun _ ↦ (countable_singleton _).mono
    (fun _ h ↦ h.1)⟩, ?_⟩
  exact fun P _ ↦ IsGδ.singleton

theorem no_metric_cover (h : ¬ Countable d.I) :
    ¬∃ c : Cover d.Space, ∀ P ∈ c.family, FirstCountableTopology P := by
  rintro ⟨c, hc⟩
  refine h (d.determining_iff.mp ⟨c, ?_⟩)
  intro P hp
  have := hc P hp
  exact IsGδ.singleton

end Data

end TopologyByExample.PointwisePerm
