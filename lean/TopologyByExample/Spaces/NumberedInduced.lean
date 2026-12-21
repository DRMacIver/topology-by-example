/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InducedLabels
public import TopologyByExample.Theorems.NumberedOrder
public import TopologyByExample.Theorems.NumberedMotion
public import TopologyByExample.Theorems.NumberedHomotopy
public import TopologyByExample.Theorems.RatioCount
public import TopologyByExample.Theorems.RatioHomotopy
public import TopologyByExample.Theorems.RatioLimits
public import TopologyByExample.Theorems.GridProperties

/-!
# Blocks of induced labels with distinct multiplicities

Number the orbits, then replace each by a different finite number of
indistinguishable copies. This preserves the homotopy groups and makes
the compact-open topology on homeomorphisms indiscrete.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.NumberedCopies

variable {X : Type} [Countable X] [TopologicalSpace X]

/-- Common specialisations lift along the projection. -/
theorem ultraconnected [UltraconnectedSpace X] : UltraconnectedSpace (Space X) := by
  apply ultraconnectedSpace_iff_exists_specializes.mpr
  intro x y
  obtain ⟨p, hx, hy⟩ := ultraconnectedSpace_iff_exists_specializes.mp
    (inferInstance : UltraconnectedSpace X) (project x) (project y)
  exact ⟨sectionMap p, inducing.specializes_iff.mp hx, inducing.specializes_iff.mp hy⟩

/-- Every fibre contains at least two indistinguishable points. -/
theorem not_isolated [T0Space X] : ¬HasIsolatedPoint (Space X) := by
  rintro ⟨⟨⟨x, i⟩, hx⟩⟩
  have h (j : Fin (d X x + 2)) : (⟨x, j⟩ : Space X) = ⟨x, i⟩ := by
    have he := (same_fibre (X := X) (x := ⟨x, j⟩) (y := ⟨x, i⟩)).mp rfl
    exact (he.mem_open_iff hx).mpr (Set.mem_singleton _)
  have he : (0 : Fin (d X x + 2)) = 1 :=
    eq_of_heq (Sigma.mk.inj ((h 0).trans (h 1).symm)).2
  exact zero_ne_one he

end TopologyByExample.NumberedCopies

namespace TopologyByExample.NumberedInduced

open InducedLabels

attribute [local instance] InducedLabels.countable

/-- The orbit space of blocks of induced labels. -/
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

theorem finitelyGeneratedFundamentalGroup : FinitelyGeneratedFundamentalGroupSpace Space :=
  InducedLabels.fg_fundamentalGroup fundamentalGroup

theorem not_torsionFreeFundamentalGroup : ¬TorsionFreeFundamentalGroupSpace Space := by
  have := nonempty
  exact InducedLabels.not_torsionFree fundamentalGroup

theorem acyclic : AcyclicSpace Space := by
  have := pathConnected
  have := aspherical
  exact InducedLabels.acyclic fundamentalGroup

end TopologyByExample.NumberedInduced
