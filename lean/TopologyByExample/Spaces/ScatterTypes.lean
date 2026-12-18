/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Indices for the scattered space with inseparable end fibres

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open Set Filter Cardinal Ordinal
open scoped Topology

namespace TopologyByExample.Scatter

/-- The ranks of points. -/
abbrev Rank := (ω₁ : Ordinal.{0}).ToType

/-- The stages of the construction. -/
abbrev Stage := (Order.succ (𝔠 : Cardinal.{0})).ord.ToType

/-- A rank, a real label and a real code. -/
abbrev X := Rank × ℝ × ℝ

/-- Rank of a point. -/
def r (x : X) : Rank := x.1

/-- Label of a point. -/
def h (x : X) : ℝ := x.2.1

/-- The input to a generating operation. A centre indicates a clopen generator. -/
structure Tag where
  /-- Stage of introduction. -/
  stage : Stage
  /-- Open set on which to operate. -/
  input : Set X
  /-- Centre of the clopen generator, if any. -/
  center : Option X

/-- Simultaneous bit and function commands. -/
abbrev Cmd := Bool × C(ℝ, ℝ)

end TopologyByExample.Scatter
