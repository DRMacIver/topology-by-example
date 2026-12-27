/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.RootPE
public import MLC.BoettR
public import MLC.WakeDTop

public section

/-! # The top theorem without [Mil00b, Theorem 1.2]

The field `root` of `LitRen.Mil00bU`, the parabolic part of [Mil00b, Theorem 1.2], is proved (`RootP.root_of`); nothing of this structure remains.

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

namespace MLC.RootP

/-- `LitRen.Mil00bU` is a theorem -/
theorem mil00bU : LitRen.Mil00bU Btt.Phi Btt.Rb := ⟨root_of RayL.janiszewski Btt.rays Btt.boe Btt.hRY (RayL.raysLand Flw.flower) Flw.flower Btt.extMap Btt.dh⟩

end MLC.RootP

namespace MLC
open MLC.Fib MLC.StarRot
open MLC.Prim (fill)
open scoped Real
open MLC.Annul MLC.Primitive MLC.SatFam MLC.Prim MLC.PrimCopy MLC.NoSize
open MLC.Lit

end MLC
