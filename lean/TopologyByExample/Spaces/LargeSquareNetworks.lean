/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Spaces.CayleyThickExamples
public import TopologyByExample.Theorems.CompactSquareNetworks
public import TopologyByExample.Theorems.AttachedRigidContinua

/-!
# Values of the large compact networks

The large networks attach copies of the large rigid continuum at the sources of a compact
metrizable network, so their values follow from those of the original networks.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Cayley.Compact

namespace Ends

variable (H F : Type) [Group H] [Group F] [Infinite H] [Countable H] [Finite F]

/-- The large networks with ends are dyadic. -/
theorem large_dyadic : DyadicSpace (large H F).Space :=
  have := metrizable H F
  Thickening.Attached.dyadic (large H F).closed (large H F).nonempty

/-- The large networks with ends have more than `2 ^ 𝔠` points. -/
theorem large_not_cardinalityAtMostTwoToContinuum :
    ¬Cardinal.mk (large H F).Space ≤ 2 ^ Cardinal.continuum :=
  Thickening.Attached.not_cardinalityAtMostTwoToContinuum (large H F).nonempty

/-- The large networks with ends are path connected. -/
theorem large_pathPreconnected : PathPreconnectedSpace (large H F).Space :=
  Thickening.Attached.pathPreconnected (orbit H F).pathPreconnected

/-- The large networks with ends are not locally connected. -/
theorem large_not_locallyConnected : ¬LocallyConnectedSpace (large H F).Space :=
  fun h ↦ (orbit H F).not_locallyConnected (Thickening.Attached.locallyConnected h)

end Ends

namespace Profinite

variable (G : Type) (n : ℕ) [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [CompactSpace G] [T2Space G] [TotallyDisconnectedSpace G] [SecondCountableTopology G]

/-- The large profinite networks are dyadic. -/
theorem large_dyadic : DyadicSpace (large G n).Space :=
  have := metrizable G n
  Thickening.Attached.dyadic (large G n).closed (large G n).nonempty

/-- The large profinite networks have more than `2 ^ 𝔠` points. -/
theorem large_not_cardinalityAtMostTwoToContinuum :
    ¬Cardinal.mk (large G n).Space ≤ 2 ^ Cardinal.continuum :=
  Thickening.Attached.not_cardinalityAtMostTwoToContinuum (large G n).nonempty

/-- The large profinite networks are path connected. -/
theorem large_pathPreconnected : PathPreconnectedSpace (large G n).Space :=
  Thickening.Attached.pathPreconnected (pathPreconnected G n)

/-- The large profinite networks are not locally connected. -/
theorem large_not_locallyConnected : ¬LocallyConnectedSpace (large G n).Space :=
  fun h ↦ not_locallyConnected G n (Thickening.Attached.locallyConnected h)

end Profinite

end TopologyByExample.Cayley.Compact
