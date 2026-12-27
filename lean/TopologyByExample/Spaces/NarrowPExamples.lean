/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NarrowPGroup
public import TopologyByExample.Spaces.RankedPExamples

/-!
# Obstruction to real factorization for ranked support P-spaces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.NarrowP

variable {X : Type} [TopologicalSpace X] [StronglyChoquetSpace X] [Nonempty X]
  {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G] [PSpace G]

/-- A crowded nonempty strongly Choquet space cannot inject continuously
into an ℝ-factorizable Hausdorff P-group. -/
theorem no_injection (hx : ¬HasIsolatedPoint X)
    (hg : RFactorizableGroup G) {e : X → G} (hc : Continuous e)
    (hi : Function.Injective e) : False := by
  have hs := scattered_of_factor hg hc hi
  obtain ⟨x, -, U, hu, he⟩ := scatteredSpace_iff_exists_isolated.mp hs _ univ_nonempty
  apply hx
  refine ⟨x, isOpen_iff_mem_nhds.mpr ?_⟩
  rintro _ rfl
  exact mem_of_superset hu (fun y hy ↦ he ⟨hy, mem_univ y⟩)

theorem ranked (A : Type) [Nonempty A] (q : RankedP.Mode)
    (hg : RFactorizableGroup G) {e : RankedP.Space A q → G} (hc : Continuous e) :
    ¬ Function.Injective e := by
  have := RankedP.choquet A q
  exact no_injection RankedP.crowded hg hc

end TopologyByExample.NarrowP
