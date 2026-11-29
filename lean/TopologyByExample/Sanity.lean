/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Order.ScottTopology

/-!
# Toolchain sanity check

A few trivial facts about familiar spaces, each proved by instance search alone. This file
exists only to show that the Lean toolchain and Mathlib are set up correctly end to end.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

/-- The real line is Hausdorff. -/
example : T2Space ℝ := inferInstance

/-- The real line is second countable. -/
example : SecondCountableTopology ℝ := inferInstance

/-- The real line is locally compact. -/
example : LocallyCompactSpace ℝ := inferInstance

/-- The Sierpiński space (`Prop` with `sierpinskiSpace`) is T₀; Mathlib finds this through the
Scott topology on `Prop`. -/
example : T0Space Prop := inferInstance
