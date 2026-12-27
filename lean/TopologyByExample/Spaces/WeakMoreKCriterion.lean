/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakMoreKFailure
public import TopologyByExample.Spaces.WeakProductMetric
public import TopologyByExample.ForbiddenTriples.Games

/-!
# The compact-set covering criterion for mixed weak powers

The countable-base argument gives the converse of the row obstruction
precisely when the group is separable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct.Switch

open CoverGames

variable {I G : Type} [One G] [TopologicalSpace G] [MetrizableSpace G] {L : Set I}
  [Nonempty I]

theorem k_lindelof_iff : CountableSubcover .compact (Mixed G L) ↔
    Countable I ∧ SeparableSpace G := by
  constructor
  · intro h
    have hi : Countable I := by
      by_contra hn
      have : Uncountable I := ⟨hn⟩
      exact not_k_lindelof h
    have : LindelofSpace (Mixed G L) := Classical.byContradiction
      (ForbiddenTriples.k2_1 _ h)
    obtain ⟨i⟩ := (inferInstance : Nonempty I)
    have : LindelofSpace G := LindelofSpace.of_continuous_surjective
      (value_continuous.comp (continuous_coord (b := base G L) i))
      fun g ↦ ⟨line L i g, by simp [line_at, value]⟩
    have : SecondCountableTopology G := by infer_instance
    exact ⟨hi, inferInstance⟩
  rintro ⟨_, _⟩
  have := factor_metrizable (G := G)
  have := factor_separable (G := G)
  let := pseudoMetrizableSpaceUniformity (Factor G)
  have := pseudoMetrizableSpaceUniformity_countably_generated (Factor G)
  have := UniformSpace.secondCountable_of_separable (Factor G)
  exact Classical.byContradiction (ForbiddenTriples.k4_1 _ inferInstance)

end TopologyByExample.WeakProduct.Switch
