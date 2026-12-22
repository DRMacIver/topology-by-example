/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleStar
public import TopologyByExample.Spaces.PairedFanWings
import all TopologyByExample.Spaces.DoubleStar.Covers
import all TopologyByExample.Spaces.PairedFanGroup

/-!
# Finite point closures of the doubled star and paired fan with wings

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.DoubleStar

open Point

/-- Only the original position, the centre and one leaf can contribute copies
to the closure of a singleton. -/
theorem finite_point_closures (x : Space) : (closure {x}).Finite := by
  have hf : ({x.val, hub, leaf (arm x.val)} : Set Point).Finite := by simp
  apply ((hf.prod (finite_univ (α := Bool))).image (fun p ↦ Space.mk p.1 p.2)).subset
  rintro ⟨p, b⟩ hp
  have h : Above p x.val := spec_iff.mp (specializes_iff_mem_closure.mpr hp)
  refine ⟨(p, b), ⟨?_, trivial⟩, rfl⟩
  cases p <;> cases he : x.val <;> simp_all [Above, arm]

end TopologyByExample.DoubleStar

namespace TopologyByExample.PairedFan

/-- Both the base and the wings are copies of the paired fan with finite point closures. -/
theorem wings_finite_point_closures (z : Wings) : (closure {z}).Finite :=
  DoubleRay.finite_point_closures finite_closure finite_closure z

end TopologyByExample.PairedFan
