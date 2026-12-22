/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.CompactnessVariants

/-!
# Compact neighbourhoods with compact closure

In a weakly locally compact fully `T₄` space, two successive point-star refinements of the
interiors of compact neighbourhoods give every point a neighbourhood with compact closure.

Extracted from `TopologyByExample.OpenProblems.Solutions.CompactRefinements` (written by
Codex under the direction of Evgenii Pavlov) by Gemini (Google's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [WeaklyLocallyCompactSpace X]

/-- Every fully `T₄` weakly locally compact space is locally relatively compact. -/
theorem locallyRelativelyCompactSpace_of_fullyT4Space_of_weaklyLocallyCompactSpace
    [FullyT4Space X] : LocallyRelativelyCompactSpace X := by
  choose K hk hn using fun x : X ↦ exists_compact_mem_nhds x
  let U (x : X) := interior (K x)
  have hcov : ⋃₀ range U = univ :=
    eq_univ_of_forall fun x ↦ mem_sUnion.mpr
      ⟨U x, mem_range_self x, mem_interior_iff_mem_nhds.mpr (hn x)⟩
  obtain ⟨V, hv, hvc, hvs⟩ := FullyT4Space.pointStar_refinement (range U)
    (by rintro _ ⟨x, rfl⟩; exact isOpen_interior) hcov
  obtain ⟨W, hw, hwc, hws⟩ := FullyT4Space.pointStar_refinement V hv hvc
  have hw' (y : X) := mem_sUnion.mp (show y ∈ ⋃₀ W by rw [hwc]; trivial)
  constructor
  intro x
  obtain ⟨A, ha, hx⟩ := hw' x
  obtain ⟨_, ⟨p, rfl⟩, hp⟩ := hvs x
  refine ⟨A, hw A ha, hx, (hk p).of_isClosed_subset isClosed_closure ?_⟩
  intro y hy
  obtain ⟨B, hb, hyb⟩ := hw' y
  obtain ⟨z, hzb, hza⟩ := mem_closure_iff.mp hy B (hw B hb) hyb
  obtain ⟨C, hc, hz⟩ := hws z
  exact interior_subset (hp C hc (hz A ha hza hx) (hz B hb hzb hyb))

end TopologyByExample
