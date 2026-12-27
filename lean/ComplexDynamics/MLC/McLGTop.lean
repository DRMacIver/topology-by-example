/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.McLG
public import MLC.McLTop

public section

/-! # The top theorem without McMullen's theorems on small filled Julia sets

`Primitive.McM71` ([McM94, Theorem 7.1]) and `McL.Almost` ([McM94, Theorem 7.3]) are proved; nothing of `LitRen.McM94P` remains.

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

namespace MLC.McL

/-- `LitRen.McM94P` is a theorem -/
theorem mcM94P' : LitRen.McM94P Btt.Rb := mcM94P almost

end MLC.McL

namespace MLC
open MLC.Fib MLC.StarRot
open MLC.Prim (fill)
open scoped Real
open MLC.Annul MLC.Primitive MLC.SatFam MLC.Prim MLC.PrimCopy MLC.NoSize
open MLC.Lit

end MLC
