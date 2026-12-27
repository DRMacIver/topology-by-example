/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionSelection
public import TopologyByExample.Spaces.ThinDeletionLargeGDelta
public import TopologyByExample.Theorems.CantorCopiesRothberger

/-!
# Failure of Rothberger selection

The original Polish space contains a copy of Cantor space,
which prevents Rothberger selection already before refinement.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal CoverGames

variable {X : Type} [TopologicalSpace X] [PolishSpace X] [Uncountable X]
  {κ : Cardinal.{0}}

theorem no_rothberger : ¬Wins .point .one .sequence (Space X κ) := by
  obtain ⟨f, hf, hi, -⟩ := cantor_test X
  have hc : ContainsCantorSet X := ⟨_, (hf.isClosedEmbedding hi).isEmbedding⟩
  exact fun h ↦ hc.not_rothberger (point_original h)

end TopologyByExample.ThinDeletion
