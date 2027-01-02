/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ForcingTopology
public import TopologyByExample.Forcing.Logic.CubeLaws

/-!
# Forcing views of the Cantor statements

The splitting criterion and sequential compactness use the
same primitive formulas that define these notions in membership
models. In particular the index set, the sequence and the family
of subsets of ω may all be new in the extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel.Topology

open ZFFormula

variable (M : MembershipModel.{u})

namespace Cube

derive_forcing Agrees
derive_forcing Local
derive_forcing Presents
derive_forcing Bit
derive_forcing Coordinatewise
derive_forcing Stable

end Cube

derive_forcing Splits
derive_forcing IndexedSplitting
derive_forcing HasSplitting
derive_forcing Cube.Transposes
derive_forcing CubeSplitting
derive_forcing CountableCubes

derive_forcing FrechetUrysohn
derive_forcing CantorTight
derive_forcing CantorSequential
derive_forcing CantorSeqCompact
derive_forcing CantorFrechet
derive_forcing CantorCompact

end TopologyByExample.Forcing.MembershipModel.Topology
