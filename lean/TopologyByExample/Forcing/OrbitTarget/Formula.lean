/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitTarget.Basic
public import TopologyByExample.Forcing.FormulaMeta.SmallSubsets

/-!
# Defining the promised set at each stage

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitTarget

open TransitiveModel TreePoset CaptureFormula

/-- The labels are calculated from the branch, permitted changes, labelling and requests. -/
theorem term_target : Term.{u} fun V _ ρ ↦ target V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  refine Term.of_mem (fun _ _ _ h ↦ target_mem (h 0) (h 1) (h 2) (h 3)) ?_
  simp only [target, ZFSet.mem_sep, OrbitTree.node, Orbit.add]
  uform_auto

theorem uniform_target : Uniform.{u} fun V _ ρ ↦ ρ 0 = target V (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  uform_auto [term_target]

end TopologyByExample.Forcing.OrbitTarget
