/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SelectionRefinement
public import TopologyByExample.Operators.CocountableSelectionTest
public import TopologyByExample.Operators.PrivateCocountableExtension

/-!
# The Gerlits–Nagy properties on co-countable extensions

Test the cover on countably many copies of the sum. A γ-subcover gives a
sequence with eventual membership, which survives both taking preimages
and enlargement. For the δ property use the same two operations on a
family closed under countable lower limits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology Filter

namespace TopologyByExample

open CoverGames SelectionPrinciples

variable {X N : Type*} [TopologicalSpace X] [TopologicalSpace N] [Nonempty X]

namespace CocountableExtension

/-- The extension has the γ property precisely when the sum does. -/
theorem gamma_iff : OmegaGamma (CocountableExtension X N) ↔ OmegaGamma (X ⊕ N) := by
  refine ⟨fun h ↦ h.of_isInducing isClosedEmbedding_sum.isEmbedding.isInducing
    isClosedEmbedding_sum.isClosed_range, fun h U hu ↦ ?_⟩
  obtain ⟨q, hv⟩ := omega_test h.omegaRothberger.finite.countable hu
  exact h.prod_countable.of_refinement hu hv

/-- The extension has the δ property precisely when the sum does. -/
theorem delta_iff : GerlitsNagyDelta (CocountableExtension X N) ↔ GerlitsNagyDelta (X ⊕ N) := by
  refine ⟨fun h ↦ h.of_isInducing isClosedEmbedding_sum.isEmbedding.isInducing
    isClosedEmbedding_sum.isClosed_range, fun h U hu L hl hlim ↦ ?_⟩
  obtain ⟨q, hv⟩ := omega_test h.omegaLindelof hu
  exact h.prod_countable.of_refinement hv L hl hlim

end CocountableExtension

namespace PrivateCocountableExtension

/-- The private extension has the γ property precisely when the sum does. -/
theorem gamma_iff : OmegaGamma (PrivateCocountableExtension X N) ↔ OmegaGamma (X ⊕ N) :=
  ⟨fun h ↦ h.of_isInducing isClosedEmbedding_sum.isEmbedding.isInducing
      isClosedEmbedding_sum.isClosed_range,
    fun h ↦ (CocountableExtension.gamma_iff.mpr h).of_isInducing
      isClosedEmbedding_incl.isEmbedding.isInducing isClosedEmbedding_incl.isClosed_range⟩

/-- The private extension has the δ property precisely when the sum does. -/
theorem delta_iff :
    GerlitsNagyDelta (PrivateCocountableExtension X N) ↔ GerlitsNagyDelta (X ⊕ N) :=
  ⟨fun h ↦ h.of_isInducing isClosedEmbedding_sum.isEmbedding.isInducing
      isClosedEmbedding_sum.isClosed_range,
    fun h ↦ (CocountableExtension.delta_iff.mpr h).of_isInducing
      isClosedEmbedding_incl.isEmbedding.isInducing isClosedEmbedding_incl.isClosed_range⟩

end PrivateCocountableExtension

end TopologyByExample
