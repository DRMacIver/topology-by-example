/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofSigmaMaps
public import TopologyByExample.Theorems.LindelofSigmaProducts

/-!
# Lindelöf Σ-spaces and projections

Projections give converses for products with nonempty factors and
for countable powers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.LindelofSigma

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Products with nonempty factors reflect the property. -/
theorem prod_iff [Nonempty X] [Nonempty Y] :
    LindelofSigma (X × Y) ↔ LindelofSigma X ∧ LindelofSigma Y :=
  ⟨fun h ↦ ⟨h.image continuous_fst Prod.fst_surjective,
    h.image continuous_snd Prod.snd_surjective⟩, fun h ↦ h.1.prod h.2⟩

/-- The condition on a countable power is equivalent to the condition
on the base. -/
theorem power_iff : LindelofSigma (ℕ → X) ↔ LindelofSigma X :=
  ⟨fun h ↦ h.image (continuous_apply 0) fun x ↦ ⟨fun _ ↦ x, rfl⟩,
    fun h ↦ pi (A := fun _ : ℕ ↦ X) fun _ ↦ h⟩

end TopologyByExample.LindelofSigma
