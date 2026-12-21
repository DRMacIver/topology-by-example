/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AntipodalRegular
public import TopologyByExample.Spaces.AntipodalMotion
public import TopologyByExample.Theorems.TripleStabilizers
public import TopologyByExample.Theorems.TripleMeta
public import TopologyByExample.Theorems.TripleMotion
import TopologyByExample.Theorems.Paracompactness

/-!
# The incidence construction on antipodal pairs of real sequences

The original copy is the only nontrivial path component. Adding the
markers and isolated incidences leaves the space sober and metacompact
with only finitely many homeomorphism orbits. The private extension
also has a compact-open topological homeomorphism group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.AntipodalIncidence

/-- Record all open sets of the antipodal quotient by pairs of markers. -/
abbrev Space := TripleSpace.Space AntipodalSequences.Space

attribute [local instance] AntipodalSequences.hausdorff AntipodalSequences.nontrivial
  AntipodalSequences.path_connected AntipodalSequences.aspherical AntipodalSequences.homogeneous
  AntipodalSequences.regular AntipodalSequences.second_countable

theorem nonempty : Nonempty Space := ⟨.right ∅⟩

theorem t1 : T1Space Space := inferInstance

theorem quasiSober : QuasiSober Space := TripleSpace.quasiSober

theorem metacompact : MetacompactSpace Space := TripleSpace.metacompact

theorem orbits : FinitelyManyOrbitsSpace Space := TripleSpace.orbits

theorem aspherical : AsphericalSpace Space := TripleSpace.aspherical

theorem not_torsionFreeFundamentalGroup : ¬TorsionFreeFundamentalGroupSpace Space :=
  fun _ ↦ AntipodalSequences.not_torsionFreeFundamentalGroup TripleSpace.torsionFree

theorem privateNonempty : Nonempty (PrivateExtension Space) :=
  ⟨PrivateExtension.base (.right ∅)⟩

theorem privateCompactOpen : CompactOpenHomeoGroup (PrivateExtension Space) := by
  have : PathConnectedSpace AntipodalSequences.Space := PathPreconnectedSpace.pathConnectedSpace
  exact TripleSpace.privateCompactOpen

end TopologyByExample.AntipodalIncidence
