/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.QchA
public import MLC.MilSI
public import MLC.MilSF
public import MLC.MilSTop

public section

/-! # The top theorem without the statements of [Mil00b] on satellite portraits

`MilS.Mil00bS` had the last two fields of `Orbit.Mil00bL`: `rotation` is proved in `MLC/MilSF.lean`, and `only`, for the angles that are periodic or preperiodic under doubling, in `MLC/MilSI.lean`.

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

namespace MLC.MilS

/-- **The statements of [Mil00b] on satellite portraits are proved.** -/
theorem mil00bS : Mil00bS Btt.Phi Btt.Rb where
  rotation := itf.mil_rotation
  only := itf.mil_only (PlaneRest.cuspUnif Uz.planeUnif (Gauss.area Uz.planeUnif)) (Near.schottky Uz.planeUnif)

end MLC.MilS

namespace MLC
open MLC.Fib MLC.StarRot
open MLC.Prim (fill)
open scoped Real
open MLC.Annul MLC.Primitive MLC.SatFam MLC.Prim MLC.PrimCopy MLC.NoSize
open MLC.Lit

end MLC
