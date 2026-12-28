/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FunctionallyCountablePSpace
public import TopologyByExample.Theorems.StarCovering

/-!
# Real images of star-Lindelöf P-spaces

For a partition, the star of a union of members is just that union.
Apply this to the open fibres of continuous real-valued functions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

open StarCover

variable {X Y : Type*} [TopologicalSpace X]

/-- A locally constant map with star-Lindelöf domain has countable range. -/
theorem StarCover.StarLindelof.countable_range (h : StarLindelof X) {f : X → Y}
    (hf : IsLocallyConstant f) : (range f).Countable := by
  obtain ⟨s, hs, hc⟩ := FamilyStar.elim h (fun y ↦ f ⁻¹' {y})
    (IsLocallyConstant.iff_isOpen_fiber.mp hf) fun x ↦ ⟨f x, rfl⟩
  refine (show s.Countable from hs).mono ?_
  rintro _ ⟨x, rfl⟩
  obtain ⟨i, hi, j, hj, z, hz, h⟩ := hc x
  have he : f x = j := (show f x = i from hi).trans ((show f z = i from hz).symm.trans h)
  exact he.symm ▸ hj

/-- In a P-space the fibres of a real-valued continuous function are open. -/
theorem FunctionallyCountable.of_pSpace_starLindelof [PSpace X] (h : StarLindelof X) :
    FunctionallyCountable X :=
  fun _ hf ↦ h.countable_range (PSpace.locallyConstant IsGδ.singleton hf)

end TopologyByExample
