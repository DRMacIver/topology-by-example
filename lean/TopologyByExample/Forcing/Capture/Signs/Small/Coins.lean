/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Events

/-!
# Definable fair coins

Pairwise independence suffices to estimate the number of coins which a single event can bias.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing.CaptureSmall

open TransitiveModel MeasureTheory Filter


/-- A definable sequence of pairwise independent fair coins. -/
structure Coins {M : CTM.{u}} {P : ForcingPoset M.carrier}
    (m : MeasureRep.{u, v} M.carrier P) where
  /-- The event that each coin shows heads. -/
  heads : ZFSet.{u} → Set m.X
  /-- Each coin gives a measurable event. -/
  meas : ∀ i, MeasurableSet (heads i)
  /-- The family is definable in the model. -/
  event : IsEvent m heads
  /-- Each coin is fair. -/
  half : ∀ i ∈ ZFSet.omega.{u}, m.μ.real (heads i) = 1 / 2
  /-- Distinct coins are independent. -/
  quarter : ∀ i ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, i ≠ j →
    m.μ.real (heads i ∩ heads j) = 1 / 4

end TopologyByExample.Forcing.CaptureSmall
