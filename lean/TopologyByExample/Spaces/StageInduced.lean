/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StageHomotopy
public import TopologyByExample.Theorems.StageDownsets
public import TopologyByExample.Theorems.StageCount
public import TopologyByExample.Spaces.InducedLabels

/-!
# Induced labels along an incidence ray

Both principal open sets and singleton closures are finite. The group of
translations supplies torsion in the fundamental group, while the integral
homology vanishes in positive degrees.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.StageInduced

open InducedLabels

attribute [local instance] InducedLabels.countable

/-- The quotient of the ray of finite induced labellings. -/
abbrev Space := StageLabels.Space G

/-- The quotient of the weakly contractible covering space has a point. -/
theorem nonempty : Nonempty Space := StageLabels.pathConnected.nonempty

/-- Each stage has only countably many finite labellings. -/
theorem countable : Countable Space := StageLabels.countable

/-- The covering charts distinguish distinct orbits. -/
theorem t0 : T0Space Space := StageLabels.t0

/-- The stage and ratio bounds make each least open neighbourhood finite. -/
theorem locallyFinite : LocallyFiniteSpace Space := StageLabels.locallyFinite

/-- Only finitely many least open neighbourhoods contain any given point. -/
theorem metacompact : MetacompactSpace Space := StageLabels.metacompact

/-- All points have least neighbourhoods and finite closures. -/
theorem compactOpen : CompactOpenHomeoGroup Space := StageLabels.compactOpen

/-- The images of paths in the covering space join any two orbits. -/
theorem path_connected : PathPreconnectedSpace Space := StageLabels.path_connected

/-- Spheres lift to the weakly contractible covering space in degrees at least two. -/
theorem aspherical : AsphericalSpace Space := StageLabels.aspherical

/-- Each lifted loop determines an induced group element. -/
theorem fundamentalGroup (x : Space) : Nonempty (G ≃* FundamentalGroup Space x) :=
  (StageLabels.fundamentalGroup x).map MulEquiv.symm

/-- The generators of the acting group and two conditional permutations suffice. -/
theorem finitelyGeneratedFundamentalGroup : FinitelyGeneratedFundamentalGroupSpace Space :=
  InducedLabels.fg_fundamentalGroup fundamentalGroup

/-- The conditional interchange has order two. -/
theorem not_torsionFreeFundamentalGroup : ¬TorsionFreeFundamentalGroupSpace Space := by
  have := nonempty
  exact InducedLabels.not_torsionFree fundamentalGroup

attribute [local instance] StageLabels.pathConnected aspherical

/-- Every positive cycle bounds by the split extension argument. -/
theorem acyclic : AcyclicSpace Space := InducedLabels.acyclic fundamentalGroup

end TopologyByExample.StageInduced
