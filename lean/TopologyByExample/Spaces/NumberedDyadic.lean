/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DyadicLabels
public import TopologyByExample.Spaces.NumberedInduced

/-!
# Blocks of dyadic double labels with distinct multiplicities

Number the orbits, then replace each by a different finite number of
indistinguishable copies. This preserves the homotopy groups and makes
the compact-open topology on homeomorphisms indiscrete.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.NumberedDyadic

open DyadicLabels

attribute [local instance] DyadicLabels.countable

/-- The orbit space of blocks of dyadic double labels. -/
abbrev Base := RatioBlocks.Space G

theorem countBase : Countable Base := RatioBlocks.countable

attribute [local instance] countBase

/-- The orbits repeated with distinct finite multiplicities. -/
abbrev Space := NumberedCopies.Space Base

theorem countable : Countable Space := by
  unfold Space NumberedCopies.Space
  infer_instance

theorem ultraconnected : UltraconnectedSpace Space := by
  have : UltraconnectedSpace Base := RatioBlocks.ultraconnected
  exact NumberedCopies.ultraconnected

theorem quasiSober : QuasiSober Space := by
  have : QuasiSober Base := RatioBlocks.quasiSober
  exact NumberedCopies.quasiSober

theorem coherent : CoherentSpace Space := by
  have : CoherentSpace Base := RatioBlocks.coherent
  exact NumberedCopies.coherent

theorem locallyCompact : LocallyCompactSpace Space := by
  have : LocallyCompactSpace Base := RatioBlocks.locallyCompact
  exact NumberedCopies.locallyCompact

theorem compactOpen : CompactOpenHomeoGroup Space := by
  have : T0Space Base := RatioBlocks.t0
  exact NumberedCopies.compactOpen

theorem not_isolated : ¬HasIsolatedPoint Space := by
  have : T0Space Base := RatioBlocks.t0
  exact NumberedCopies.not_isolated

theorem pathConnected : PathConnectedSpace Space := by
  have : PathConnectedSpace Base := RatioBlocks.pathConnected
  exact NumberedCopies.pathConnected

theorem nonempty : Nonempty Space := pathConnected.nonempty

theorem path_connected : PathPreconnectedSpace Space := ⟨pathConnected.joined⟩

theorem aspherical : AsphericalSpace Space := by
  have : AsphericalSpace Base := RatioBlocks.aspherical
  exact NumberedCopies.aspherical

/-- Lifting loops after forgetting copy numbers identifies the fundamental group. -/
theorem fundamentalGroup (x : Space) : Nonempty (G ≃* FundamentalGroup Space x) := by
  obtain ⟨e⟩ := NumberedCopies.fundamentalGroup x
  obtain ⟨f⟩ := RatioBlocks.fundamentalGroup (NumberedCopies.project x)
  exact ⟨(e.trans f).symm⟩

attribute [local instance] pathConnected aspherical

theorem finitelyGeneratedFundamentalGroup : FinitelyGeneratedFundamentalGroupSpace Space :=
  DyadicLabels.fg fundamentalGroup

theorem torsionFreeFundamentalGroup : TorsionFreeFundamentalGroupSpace Space :=
  DyadicLabels.torsionFree fundamentalGroup

theorem trivialFirst : TrivialFirstHomologySpace Space :=
  DyadicLabels.trivialFirst fundamentalGroup

theorem torsionFreeHomology : TorsionFreeHomologySpace Space :=
  DyadicLabels.torsionFreeHomology fundamentalGroup

theorem infinite : ¬ FinitelyGeneratedHomologySpace Space :=
  DyadicLabels.infinite fundamentalGroup

theorem finiteRational : IndependentProjection.FiniteRationalHomology Space :=
  DyadicLabels.finiteRational fundamentalGroup

end TopologyByExample.NumberedDyadic
