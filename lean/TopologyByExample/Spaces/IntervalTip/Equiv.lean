/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IntervalTip.Base
public import TopologyByExample.Theorems.SpecializationContractions

/-!
# Homotopy type of the extended ray

The projection is a homotopy equivalence, since the composite with the section
specialises pointwise from the identity. A path between two points of the
original closed ray would project to a path between those points in the ray.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IntervalTip

open Space

/-- The projection gives a homotopy equivalence with the closed long ray. -/
def equiv : ContinuousMap.HomotopyEquiv Space (OnePoint LongRay) := by
  let f : C(Space, OnePoint LongRay) := ⟨proj, continuous_proj⟩
  let g : C(OnePoint LongRay, Space) := ⟨base, continuous_base⟩
  have he : f.comp g = ContinuousMap.id _ := ContinuousMap.ext proj_base
  exact ⟨f, g, (SpecializationContractions.homotopic_of_specializes
    (f := ContinuousMap.id Space) (g := g.comp f) specializes_proj).symm,
    he.symm ▸ ContinuousMap.Homotopic.refl _⟩

/-- Adding the interval does not make the original ray path connected. -/
theorem not_path : ¬PathPreconnectedSpace Space := by
  intro h
  refine ClosedLongRay.not_pathPreconnectedSpace ⟨fun x y ↦ ?_⟩
  exact (h.joined (base x) (base y)).map continuous_proj

end TopologyByExample.IntervalTip
