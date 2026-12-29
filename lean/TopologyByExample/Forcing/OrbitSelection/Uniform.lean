/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitSelection.Basic
public import TopologyByExample.Forcing.FormulaMeta.SmallSubsets
import TopologyByExample.Forcing.OrbitChoice.Uniform
import TopologyByExample.Forcing.Orbit.Family

/-!
# A term for the selected order

Only the list, the tag, the parameter and the orbit filter are needed to pick
the order. All the tests refer to the current model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitSelection

open TreePoset CaptureFormula

/-- Selection is uniformly first-order definable on all inputs. -/
theorem term_select : Term.{u} fun V _ ρ ↦ select V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  refine Term.of_mem (fun V _ _ _ ↦ select_mem V _ _ _ _) ?_
  simp only [select, ZFSet.mem_sep, First]
  uform_auto [OrbitChoice.uniform_kind, Orbit.term_eval]

end TopologyByExample.Forcing.OrbitSelection
