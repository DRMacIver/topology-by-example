/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UniversalDendrite
public import TopologyByExample.Theorems.SplitInverseSequences

/-!
# Retained finite stages of the universal dendrite

Actual forward inclusions retain every rational port and realize the pairing schedule.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.UniversalDendriteConstruction

open SequentialInverseLimit

/-- The actual inclusion of a finite attachment stage into the constructed dendrite. -/
def retained (n : ℕ) : C((stage n).carrier, Space) :=
  retainedStage (X := fun n ↦ (stage n).carrier) bonding inclusion bonding_inclusion n

/-- The retained inclusion is injective. -/
theorem injective_retained (n : ℕ) : Function.Injective (retained n) :=
  injective_retainedStage (X := fun n ↦ (stage n).carrier) bonding inclusion bonding_inclusion n

/-- Retained copies of successive stages agree under their actual inclusions. -/
theorem retained_inclusion (n : ℕ) (x : (stage n).carrier) :
    retained (n + 1) (inclusion n x) = retained n x :=
  retainedStage_inclusion (X := fun n ↦ (stage n).carrier) bonding inclusion bonding_inclusion n x

/-- A port retains its exact power-of-two index under any finite forward inclusion. -/
theorem forward_port (m n : ℕ) (hmn : m ≤ n) (i : ℕ) :
    forward (X := fun n ↦ (stage n).carrier) inclusion m n hmn ((stage m).port i) =
      (stage n).port (2 ^ (n - m) * i) := by
  induction n, hmn using Nat.le_induction with
  | base => simp only [forward_self, ContinuousMap.id_apply, Nat.sub_self, pow_zero, one_mul]
  | succ n hn ih =>
    rw [forward_succ inclusion m n hn]
    change inclusion n (forward inclusion m n hn ((stage m).port i)) = _
    rw [ih, inclusion_port]
    congr 1
    rw [show n + 1 - m = n - m + 1 by omega, pow_succ]
    ring

/-- Each earlier port is the exact target of arbitrarily late new attachments. -/
theorem attachments_at_retained_port (k i N : ℕ) :
    ∃ (n : ℕ) (hkn : k ≤ n), N ≤ n ∧ attachmentPoint n =
      forward (X := fun n ↦ (stage n).carrier) inclusion k n hkn ((stage k).port i) := by
  obtain ⟨n, hnN, hnk, hni⟩ := schedule_unbounded k i N
  have hkn : k ≤ n := hnk ▸ scheduledStage_le n
  refine ⟨n, hkn, hnN, ?_⟩
  rw [forward_port]
  simp only [attachmentPoint, currentPortIndex, hnk, hni]

end TopologyByExample.UniversalDendriteConstruction
