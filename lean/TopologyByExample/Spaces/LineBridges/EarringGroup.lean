/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LineBridges.EarringCentre
public import TopologyByExample.Spaces.LineBridges.EarringRegular
public import TopologyByExample.Spaces.LineBridges.EarringSeparation
public import TopologyByExample.Spaces.LineBridges.EarringStars
public import TopologyByExample.Spaces.LineBridges.SmallLoops
public import TopologyByExample.Theorems.LineBridges.Consequences
public import TopologyByExample.Theorems.LineBridges.Retracts

/-!
# The fundamental group and first homology of the bridged earring

The two-sided attachment argument applies at the common point even
though arbitrarily small loops there are essential.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace BridgedEarring

open scoped Monoid.Coprod

/-- Countably many free generators in addition to the original group. -/
theorem calculation :
    (∀ x : Space, Nonempty (FundamentalGroup Space x ≃*
      (FundamentalGroup HawaiianEarring HawaiianEarring.origin ∗ FreeGroup (Unit × ℕ)))) ∧
    Nonempty (SingularHomology ℤ Space 1 ≃ₗ[ℤ]
      (SingularHomology ℤ HawaiianEarring 1 × ((Unit × ℕ) →₀ ℤ))) :=
  ⟨fun x ↦ row.splitting x _, row.first_homology⟩

end BridgedEarring

end TopologyByExample.LineBridges
