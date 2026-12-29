/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
import Mathlib.Tactic.TypeStar

/-!
# Countable tightness in an induced topology

A countable witness for a closure point in the image lifts by choosing one point
of the original set in each relevant fibre. No injectivity assumption is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Countable tightness pulls back along inducing maps. -/
theorem CountablyTightSpace.of_isInducing {f : X → Y} (hf : IsInducing f)
    [CountablyTightSpace Y] : CountablyTightSpace X where
  out A x hx := by
    rw [hf.closure_eq_preimage_closure_image] at hx
    obtain ⟨C, hs, hc, h⟩ := CountablyTightSpace.out (f '' A) (f x) hx
    obtain ⟨B, hb, hi, rfl⟩ := SurjOn.exists_subset_injOn_image_eq hs
    refine ⟨B, hb, countable_of_injective_of_countable_image hi hc, ?_⟩
    rwa [hf.closure_eq_preimage_closure_image]

/-- Countable tightness is hereditary. -/
theorem CountablyTightSpace.subtype [h : CountablyTightSpace X] (K : Set X) :
    CountablyTightSpace K :=
  .of_isInducing IsInducing.subtypeVal

end TopologyByExample
