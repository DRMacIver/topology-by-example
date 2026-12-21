/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FilippovDisk

/-!
# Splitting every point of the punctured open disk

The centre is left unsplit. It has arbitrarily small connected neighbourhoods,
but no path can leave it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.TwinCone

open FilippovDiskConstructions

/-- The points replaced by circles of approach directions. -/
def centres : Set ℂ := Metric.ball (0 : ℂ) 1 \ {0}

/-- Every split point lies in the open disk. -/
theorem centres_sub : centres ⊆ Metric.ball (0 : ℂ) 1 := sdiff_subset

/-- The disk with its nonzero interior points split. -/
abbrev Disk := FilippovSet centres

/-- The point at the centre of the disk. -/
def origin : Disk := liftOff ⟨0, by simp⟩ (by simp [centres])

/-- The projection takes the centre to zero. -/
@[simp] theorem proj_origin : (proj origin).val = 0 := rfl

instance : Nonempty Disk := ⟨origin⟩

instance : CompactSpace Disk := compactSpace_filippovSet centres

end TopologyByExample.TwinCone
