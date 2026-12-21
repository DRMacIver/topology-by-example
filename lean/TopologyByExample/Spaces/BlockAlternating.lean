/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PartialAlternating
public import TopologyByExample.Theorems.BlockContraction
public import TopologyByExample.Theorems.BlockCount
public import TopologyByExample.Theorems.BlockSober
import TopologyByExample.Theorems.UpperHomotopy
import TopologyByExample.Theorems.CWComplexExclusionsBase
import Mathlib.Algebra.Group.Equiv.Opposite

/-!
# Locally compact block labellings by even permutations

The compact inclusions upstairs are nullhomotopic, so the orbit space has
fundamental group A₅ and no higher homotopy groups. The same space is
ultraconnected and locally compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.CompactBlocks

variable {G : Type*} [Group G]

/-- An open quotient of a locally compact space is locally compact. -/
theorem locallyCompact [Finite G] : LocallyCompactSpace (Space G) := by
  have := total_locallyCompact (G := G)
  exact quotient_covering.isOpenQuotientMap.locallyCompactSpace

private theorem upstairs :
    PathConnectedSpace (Total G) ∧ SimplyConnectedSpace (Total G) ∧ AsphericalSpace (Total G) :=
  homotopy_of_null_inclusions nullhomotopic

/-- Paths upstairs descend through the orbit map. -/
theorem pathConnected : PathConnectedSpace (Space G) := by
  have := (upstairs (G := G)).1
  exact quotient_covering.surjective.pathConnectedSpace quotient_covering.continuous

/-- Higher homotopy groups agree with those upstairs. -/
theorem aspherical : AsphericalSpace (Space G) := by
  have := (upstairs (G := G)).2.2
  exact CWComplexes.isCoveringMap_aspherical_of_aspherical
    quotient_covering.isCoveringMap quotient_covering.surjective

/-- The lifted endpoint identifies each fundamental group with the label group. -/
theorem fundamentalGroup (x : Space G) : Nonempty (FundamentalGroup (Space G) x ≃* G) := by
  have := (upstairs (G := G)).2.1
  have hp := quotient_covering (G := G)
  obtain ⟨v, hv⟩ := hp.surjective x
  exact ⟨((MulEquiv.inv' _).trans (hp.fundamentalGroupEquiv (x := x) ⟨v, hv⟩).symm).symm⟩

end TopologyByExample.CompactBlocks

namespace TopologyByExample.BlockAlternating

/-- Blocks of partial labellings by even permutations, up to simultaneous translation. -/
abbrev Space := CompactBlocks.Space (alternatingGroup (Fin 5))

/-- A constant sequence of singleton blocks represents an orbit. -/
theorem nonempty : Nonempty Space := CompactBlocks.pathConnected.nonempty

/-- A finite initial segment and a constant tail specify a point upstairs. -/
theorem countable : Countable Space := CompactBlocks.countable

/-- The images of finite label tests form a countable basis. -/
theorem secondCountable : SecondCountableTopology Space :=
  CompactBlocks.secondCountable

/-- Finite tests bound the level and have compact images. -/
theorem locallyCompact : LocallyCompactSpace Space := CompactBlocks.locallyCompact

/-- The orbits specialise to common tails. -/
theorem ultraconnected : UltraconnectedSpace Space := CompactBlocks.ultraconnected

/-- The orbit projection is proper and the space upstairs is coherent. -/
theorem coherent : CoherentSpace Space := CompactBlocks.coherent

/-- The greatest ultrafilter limit criterion applies in each covering chart. -/
theorem quasiSober : QuasiSober Space := CompactBlocks.quasiSober

/-- Any two orbits can be joined by a path. -/
theorem path_connected : PathPreconnectedSpace Space := ⟨CompactBlocks.pathConnected.joined⟩

/-- Sphere maps of dimension at least two lift and contract. -/
theorem aspherical : AsphericalSpace Space := CompactBlocks.aspherical

/-- The fundamental group at any point is A₅. -/
theorem fundamentalGroup (x : Space) :
    Nonempty (FundamentalGroup Space x ≃* alternatingGroup (Fin 5)) :=
  CompactBlocks.fundamentalGroup x

/-- The fundamental group is finite at every point. -/
theorem finiteFundamentalGroup : FiniteFundamentalGroupSpace Space :=
  ⟨fun x ↦ Finite.of_equiv _ (fundamentalGroup x).some.symm.toEquiv⟩

/-- Nonidentity elements of A₅ have finite order. -/
theorem not_torsionFreeFundamentalGroup : ¬TorsionFreeFundamentalGroupSpace Space := by
  have : PathConnectedSpace Space := CompactBlocks.pathConnected
  exact PartialAlternating.torsion_of_equiv fundamentalGroup

/-- The perfect fundamental group has trivial abelianization. -/
theorem trivialFirst : TrivialFirstHomologySpace Space := by
  have : PathConnectedSpace Space := CompactBlocks.pathConnected
  exact PartialAlternating.trivialFirst_of_equiv fundamentalGroup

end TopologyByExample.BlockAlternating
