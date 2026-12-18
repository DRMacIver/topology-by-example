/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.OpenProblems.Resolved.CompactProfiles
import TopologyByExample.OpenProblems.Resolved.MultiCatLayer057
import TopologyByExample.Spaces.OmegaOnePlusOneDoubledEndpoint
import TopologyByExample.Theorems.OrdinalCardinalityRemainder
import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# Two consequences of existing catalogue results

For 9383, the obstruction in 8966 gives the exact minimum cardinal of a
counterexample. The doubled endpoint used in the earlier positive half
attains this minimum. For 4999, forget the extra properties in 5844.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

open Cardinal
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.ProfileProjections

open FrontierMined

/-- The least size of a noncoherent space with unique sequential limits is ℵ₁. -/
public theorem op9383_iff_not_ch :
    Curated100Frontier9383 ↔ (𝔠 : Cardinal.{0}) ≠ ℵ₁ := by
  constructor
  · rintro ⟨X, t, hx, hu, hn⟩ h
    rw [h] at hx
    exact UltrafilterCoherence.op8966
      ⟨X, t, mk_le_aleph0_iff.mp (lt_aleph_one_iff.mp hx), hu, hn⟩
  · intro h
    exact ⟨OmegaOnePlusOneDoubledEndpoint, inferInstance,
      OrdinalCardinalities.less_of_not_ch OrdinalCardinalityRemainder.doubledEndpoint h,
      OmegaOnePlusOneDoubledEndpoint.uniqueSequentialLimitsSpace,
      OmegaOnePlusOneDoubledEndpoint.not_coherentSpace⟩

/-- The remaining direction for TBE-OP-9383. -/
public theorem not_op9383 (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ Curated100Frontier9383 := fun hx ↦ op9383_iff_not_ch.mp hx h

/-- TBE-OP-4999, positive consistency direction under diamond. -/
public theorem op4999 (h : OrdinalCombinatorics.Diamond) :
    CompactHausdorffRowMUA3x004NotCardinalityAtMostCAndSeparableAndSequentialH231FE0 := by
  obtain ⟨X, t, hc, ht, hcard, hd, _, hs, _⟩ := AgyProfilesCompact24.op5844 h
  exact ⟨X, t, hcard, hc, hd, hs, ht⟩

end TopologyByExample.OpenProblems.Solutions.ProfileProjections
