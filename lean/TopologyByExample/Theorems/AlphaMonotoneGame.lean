/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMonotone
public import TopologyByExample.Theorems.AlphaQuotientGame
public import TopologyByExample.Theorems.AlphaSeparable
import TopologyByExample.Theorems.Subspaces.Selection

/-!
# The k-Menger game on closures of countable sets

Every α-property can be checked on separable closed subspaces. On such a subspace
the image under a continuous injection into a monotonically normal space is
hereditarily Lindelöf, giving countable closed pseudocharacter on the domain.
Now the game argument applies on the subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample

namespace AlphaMonotone

open CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [MonotonicallyNormalSpace X] {e : Y → X}

/-- On each separable domain the image has Lindelöf punctures, so its isolating
families pull back to the domain. -/
theorem closedPseudo [SeparableSpace Y] (he : Continuous e) (hi : Injective e) :
    CountableClosedPseudocharacter Y := by
  obtain ⟨hm, hl⟩ := range_properties he
  have := MonotoneContraction.t4 (range e)
  have hp : CountableClosedPseudocharacter (range e) :=
    closedPseudo_of_punctures fun _ ↦ HereditarilyLindelofSpace.isLindelof _
  exact hp.of_injective he.rangeFactorization (rangeFactorization_injective.mpr hi)

/-- The game strategy restricts to closed separable subspaces where countable closed
pseudocharacter suffices to turn α₄ into α₁. -/
theorem game_of_injection [Alpha.Space .four Y] (he : Continuous e) (hi : Injective e)
    (h : Wins .compact .fin .history Y) : Alpha.Space .one Y := by
  refine Alpha.closed_separable_iff.mpr fun C hc _ ↦ ?_
  have : Alpha.Space .four C := Alpha.of_embedding IsEmbedding.subtypeVal
  exact CoverGames.alphaOne (Wins.of_closedEmbedding hc.isClosedEmbedding_subtypeVal h)
    (closedPseudo (he.comp continuous_subtypeVal) (hi.comp Subtype.val_injective))

/-- In a monotonically normal space the strategic k-Menger property collapses
the gap between α₄ and α₁. -/
theorem game [Alpha.Space .four X] (h : Wins .compact .fin .history X) : Alpha.Space .one X :=
  game_of_injection continuous_id injective_id h

end AlphaMonotone

end TopologyByExample
