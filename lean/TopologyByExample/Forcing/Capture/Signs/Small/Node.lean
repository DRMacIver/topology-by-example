/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Requests
public import TopologyByExample.Forcing.Capture.Frame.Base.PredictionStep

/-!
# Node filters for the coding stages

At a coding stage the filter of letters at a node has two properties. The
places of the letters tend to infinity, and every column of the matrix
selects the sign prescribed by the coded set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

variable {M : Set ZFSet.{u}} [TransitiveModel M] {L x Y U J : ZFSet.{u}}
  {Δ : ZFSet.{u} → ZFSet.{u} → Prop}

/-- The two properties of a node ultrafilter used for coding. -/
structure Codes (V : Set ZFSet.{u}) [TransitiveModel V] (L x Y U : ZFSet.{u}) : Prop where
  /-- Places of the letters tend to infinity. -/
  high : ∀ n ∈ ZFSet.omega, Large U (Later L n)
  /-- The sign selected by the indexed column agrees with the given set. -/
  right : ∀ α ∈ aleph1In V, Large U (Right L x Y α)

end TopologyByExample.Forcing.CaptureSmall
