/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.JulExtB
public import MLC.TopBase

public section

/-! # The top theorem with the facts on hyperbolic Julia sets and on the rays at a vertex proved

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex

namespace MLC
open scoped Real
open MLC.Annul MLC.Primitive MLC.SatFam MLC.Prim

/-- `JuliaRays` from the Riemann mapping theorem -/
lemma juliaRays (hRM : Ident.RiemannMapping) : JuliaRays := ⟨HypJ.juliaExt, HypJ.allRays hRM⟩

end MLC
