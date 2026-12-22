/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.Opit1SetTheoretic

/-!
# The test cardinal for countable compactness of powers

Reindexing a power by a bijection preserves countable compactness. Thus quantifying
over a cardinal or a representative type gives the same threshold problem.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.CompactPowerThreshold

open Cardinal Set

/-- Testing one index set is equivalent to testing all index sets of its size. -/
theorem threshold_iff :
    Opit1SetTheoretic.VaughanComfortPowerCountableCompactnessThreshold ↔
      EncyclopediaAndHandbook.VaughanReduceTwoPowCInProductCountableCompactness := by
  constructor
  · rintro ⟨I, hi, h⟩
    exact ⟨#I, hi, fun X _ ht hc ↦ h X ht (hc I rfl)⟩
  rintro ⟨κ, hk, h⟩
  refine ⟨κ.out, by rwa [mk_out], ?_⟩
  intro X _ ht hc
  apply h X ht
  intro I hi
  let e : (κ.out → X) ≃ₜ (I → X) :=
    Homeomorph.piCongrLeft (Y := fun _ ↦ X) (Cardinal.eq.mp ((mk_out κ).trans hi.symm)).some
  apply isCountablyCompact_univ_iff.mp
  simpa only [image_univ, e.surjective.range_eq] using
    (isCountablyCompact_univ_iff.mpr hc).image e.continuous

end TopologyByExample.OpenProblems.Resolved.CompactPowerThreshold
