/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.RecordWire

@[expose] public section

/-! # The top theorem with the inputs of Section 22 replaced by three statements

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex

namespace MLC
open MLC.Primitive MLC.SatFam

/-- Textbook facts used by `RecordWire.recordInputs` besides `SatTextbook`. ALL FIELDS ARE PROVED where used (`RayRest.full`). -/
structure RayTextbook (Y : ℂ → ℂ → ℂ) (Φ : ℂ → ℂ) : Prop where
  /-- extension of holomorphic motions -/
  slodkowski : Moving.Slodkowski
  /-- Riemann maps of the basins extend to the boundary (Jordan domains) -/
  jordan : AMap.JordanFact
  /-- the Böttcher coordinate at `∞` -/
  boe : RecordWire.Boe Y
  /-- Douady-Hubbard: the parameter coordinate of `c` is the dynamic coordinate of the critical value -/
  dh : ∀ z : ℂ, 1 < ‖z‖ → Y z (Φ z) = Φ z
  /-- the external angles of the portrait rays [Mil00b] -/
  portrait : RecordWire.PortraitAngles Y

end MLC
