/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinCone.ArmDimension
public import TopologyByExample.Spaces.TwinCone.Countable
public import TopologyByExample.Spaces.TwinCone.Finite
public import TopologyByExample.Spaces.TwinCone.Obstruction
public import TopologyByExample.Spaces.TwinCone.Orbits
public import TopologyByExample.Spaces.TwinCone.Topology
public import TopologyByExample.Spaces.TwinCone.Weak

/-!
# Joined cones over a disk of approach directions

The cones joined at the unsplit base centre give a first-countable
locally connected compact Hausdorff space which is weakly contractible
and fails to be semilocally contractible. Its covering dimension is
finite and it is a countable union of zero-dimensional subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.TwinCone

/-- The two cones together form a compact space. -/
theorem compact : CompactSpace Space := inferInstance

/-- The product model gives Hausdorff separation. -/
theorem hausdorff : T2Space Space := inferInstance

/-- The disk has a uniform bound on the order of finite cover refinements. -/
theorem finiteDim : FiniteDimensionalSpace Space := finite_of_disk diskFinite

/-- The disk has a countable cover by zero-dimensional subspaces. -/
theorem countableDim : CountableDimensionalSpace Space := countable_of_disk diskCountable

end TopologyByExample.TwinCone
