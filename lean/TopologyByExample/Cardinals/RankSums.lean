/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.CoreCoverage
public import TopologyByExample.Cardinals.GapUnion

/-!
# A simultaneous lower bound when the continuum is large

The unconditional ranks have no intermediate cardinal between ℵ₀ and
the continuum. They therefore contribute in full in addition to the
1010 profiles with such an intermediate cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals.Coverage

/-- At least 1301 profiles occur together when the continuum is at least ℵ_ω. -/
theorem large_continuum_lower (h : aleph Ordinal.omega0 ≤ (𝔠 : Cardinal.{0})) :
    1301 ≤ realisedRows.ncard := by
  have hd : (zfc ++ gapRanks).Nodup := by
    refine List.nodup_append.mpr ⟨zfc_nodup, gapRanks_nodup, ?_⟩
    intro x hx y hy e
    subst y
    exact Bool.noConfusion ((zfc_isChRule hx).symm.trans (gapRanks_not_ch hy))
  have hl : (zfc ++ gapRanks).length = 1301 := by
    rw [List.length_append, zfc_length, gapRanks_length]
  rw [← hl]
  refine length_le_realisedRows_ncard _ hd fun r hr ↦ ?_
  rcases List.mem_append.mp hr with hr | hr
  · exact zfc_realised hr
  · exact gapRanks_realised h hr

assert_standard_axioms large_continuum_lower

end TopologyByExample.Cardinals.Coverage
