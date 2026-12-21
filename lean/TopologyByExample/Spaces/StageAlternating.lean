/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PartialAlternating
public import TopologyByExample.Theorems.StageHomotopy
public import TopologyByExample.Theorems.StageDownsets
public import TopologyByExample.Theorems.StageCount

/-!
# Alternating group labels along an incidence ray

The alternating group has torsion and trivial abelianisation. The stage
construction realises these two properties of the fundamental group on a
locally finite metacompact space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.StageAlternating

/-- The ray of finite labellings by the alternating group modulo translation. -/
abbrev Space := StageLabels.Space (alternatingGroup (Fin 5))

/-- The covering space contains a word. -/
theorem nonempty : Nonempty Space := StageLabels.pathConnected.nonempty

/-- There are countably many orbits. -/
theorem countable : Countable Space := StageLabels.countable

/-- Positive tests and the incidence topology separate the points of each sheet. -/
theorem t0 : T0Space Space := StageLabels.t0

/-- Neighbourhoods involve only finitely many stages and finite sets of words. -/
theorem locallyFinite : LocallyFiniteSpace Space := StageLabels.locallyFinite

/-- Least neighbourhoods give a point-finite refinement. -/
theorem metacompact : MetacompactSpace Space := StageLabels.metacompact

/-- Singleton closures are finite. -/
theorem compactOpen : CompactOpenHomeoGroup Space := StageLabels.compactOpen

/-- Paths descend from the covering space. -/
theorem path_connected : PathPreconnectedSpace Space := StageLabels.path_connected

/-- Sphere maps in dimensions at least two lift and contract. -/
theorem aspherical : AsphericalSpace Space := StageLabels.aspherical

/-- At every point the fundamental group is the alternating group. -/
theorem fundamentalGroup (x : Space) :
    Nonempty (FundamentalGroup Space x ≃* alternatingGroup (Fin 5)) :=
  StageLabels.fundamentalGroup x

/-- The alternating group is finite. -/
theorem finiteFundamentalGroup : FiniteFundamentalGroupSpace Space :=
  ⟨fun x ↦ Finite.of_equiv _ (fundamentalGroup x).some.symm.toEquiv⟩

/-- Nonidentity elements of the alternating group have finite order. -/
theorem not_torsionFreeFundamentalGroup : ¬TorsionFreeFundamentalGroupSpace Space := by
  have : PathConnectedSpace Space := StageLabels.pathConnected
  exact PartialAlternating.torsion_of_equiv fundamentalGroup

/-- The alternating group on five letters is perfect. -/
theorem trivialFirst : TrivialFirstHomologySpace Space := by
  have : PathConnectedSpace Space := StageLabels.pathConnected
  exact PartialAlternating.trivialFirst_of_equiv fundamentalGroup

end TopologyByExample.StageAlternating
