/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RealsCocountablePoint
public import TopologyByExample.Theorems.CantorCopies
public import TopologyByExample.Theorems.CoverGames
import Mathlib.Topology.Instances.CantorSet

/-!
# Cantor copies and selections at a cocountable point

The open real subspace contains a Cantor copy. The point at infinity
gives the second player a winning strategy in the Rothberger game.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.RealsCocountablePoint

/-- The usual Cantor set embeds through the real subspace. -/
theorem containsCantorSet : ContainsCantorSet RealsCocountablePoint :=
  ⟨_, isOpenEmbedding_ofReal.isEmbedding.comp
    (IsEmbedding.subtypeVal.comp cantorSetHomeomorphNatToBool.symm.isEmbedding)⟩

/-- The first selection can leave at most countably many points uncovered. -/
theorem strategicallyRothberger : CoverGames.Wins .point .one .history RealsCocountablePoint := by
  refine CoverGames.strategic_of_cocountable infty fun U hU hp ↦ ?_
  apply (((isOpen_iff.mp hU).2 hp).image ofReal).mono
  intro x hx
  rcases eq_infty_or_exists x with rfl | ⟨y, rfl⟩
  · exact (hx hp).elim
  exact ⟨y, hx, rfl⟩

end TopologyByExample.RealsCocountablePoint
