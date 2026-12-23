/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Spaces.McCordSixPointSpace

/-!
# Solution wrapper for `TBE-OP-11040` and `TBE-OP-11140`

The space construction and property proofs live in
`TopologyByExample.Spaces.McCordSixPointSpace`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample.McCordSixPointSpace
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11040And11140

/-- Resolution of `TBE-OP-11040`: McCord's 6-point Alexandrov space `Fin 3 × Bool` is Noetherian,
simply connected, and not contractible. -/
theorem curated100Frontier11040 : Curated100Frontier11040 :=
  ⟨Space, topology, noetherianSpace, simplyConnectedSpace, not_contractibleSpace⟩

/-- Resolution of `TBE-OP-11140`: McCord's 6-point Alexandrov space `Fin 3 × Bool` is scattered,
simply connected, and not contractible. -/
theorem curated100Frontier11140 : Curated100Frontier11140 :=
  ⟨Space, topology, scatteredSpace, simplyConnectedSpace, not_contractibleSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11040And11140
