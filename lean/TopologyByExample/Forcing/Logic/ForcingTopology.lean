/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ForcingPrimitives
public import TopologyByExample.Forcing.Logic.Separation
public import TopologyByExample.Forcing.Logic.Operations

/-!
# Forcing predicates for topological spaces

These are predicates about names for the carrier, topology,
open sets, sequences and covers. The interpretation theorems
hold for any name model. In particular an existential conclusion
will visibly request a dense set of witnesses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel.Topology

open ZFFormula

variable (M : MembershipModel.{u})

derive_forcing Power
derive_forcing Family
derive_forcing IsTopology
derive_forcing Covers
derive_forcing Finite
derive_forcing Subcover
derive_forcing Compact
derive_forcing CountablyCompact
derive_forcing Hausdorff
derive_forcing Adherent
derive_forcing CountablyTight
derive_forcing Separable
derive_forcing HereditarilySeparable
derive_forcing Small
derive_forcing Subsets
derive_forcing Difference
derive_forcing Intersection
derive_forcing FiniteDifference
derive_forcing FiniteIntersection
derive_forcing FinitePart
derive_forcing ValueIn
derive_forcing Cofinal
derive_forcing Along
derive_forcing SeqCompact
derive_forcing Closed
derive_forcing Sequential
derive_forcing Separates
derive_forcing Normal
derive_forcing GDelta
derive_forcing PerfectlyNormal
derive_forcing CompletelyNormal
derive_forcing T1
derive_forcing FirstCountable
derive_forcing DiscreteIn
derive_forcing L
derive_forcing N
derive_forcing K
derive_forcing T
derive_forcing A
derive_forcing B
derive_forcing J
derive_forcing V

end TopologyByExample.Forcing.MembershipModel.Topology
