/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitFree.Basic
public import TopologyByExample.Forcing.FormulaMeta.SmallSubsets

/-!
# Reading the common relation from the stage parameters

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitFree

open TransitiveModel TreePoset CaptureFormula

/-- The relation is computed directly from the branch, set of allowed
changes, numbering and table. -/
theorem term_amalgam : Term.{u} fun V _ ρ ↦ amalgam V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  refine Term.of_mem (fun _ _ _ h ↦ amalgam_mem (h 0) (h 1) (h 2) (h 3)) ?_
  simp only [amalgam, ZFSet.mem_pairSep, vertex, Orbit.add]
  uform_auto

/-- The same defining formula applies in every intermediate model. -/
theorem uniform_amalgam : Uniform.{u} fun V _ ρ ↦ ρ 0 = amalgam V (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  uform_auto [term_amalgam]

end TopologyByExample.Forcing.OrbitFree
