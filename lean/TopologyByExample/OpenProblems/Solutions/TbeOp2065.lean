/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.Bula.Interval

/-!
# Lifting a surjection to the interval product

Gutev and Valov, *Open maps having the Bula property*, Fund. Math. 205 (2009),
Theorem 5.1, implies the positive answer to Problem 3.1 of Chapter 65 of
*Open Problems in Topology II*.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2065

/-- The surjection admits an interval coordinate which is onto on every fiber. -/
public theorem proved : Opit2Ch57To70.NorthBayGutevOpenMapCspaceLiftsToIntervalProduct := by
  intro X Y _ _ _ _ hc f hf ho hs hp
  apply Bula.intervalLift hc hf ho hs _ (fun y ↦ (hp y).1)
  intro x U hU hx
  obtain ⟨z,hz,hn⟩ := (hp (f x)).2 x rfl U hU hx
  exact ⟨z,hz.2,hz.1,hn⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2065
