/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.RingDD
public import MLC.Schoen
public import MLC.UnifC

public section

/-! # The top theorem without `Annul.RingQc`

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

namespace MLC.RingD
open MLC.CoverFacts MLC.Annul

/-- `ringQc` from the uniformization of plane domains alone: the theorem of Schoenflies is proved (`schoenflies`), and the Riemann mapping theorem follows from both. -/
theorem ringQc_of_unif (hU : PlaneUnif) : RingQc := ringQc hU (extRiemann (Unif.riemannMapping hU schoenflies)) schoenflies

end MLC.RingD

namespace MLC
open scoped Real
open MLC.Annul MLC.Primitive MLC.Prim

end MLC
