/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.NodecOrbitDegree

/-!
# Local countability without injective convergent sequences

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

variable {X : Type*} [TopologicalSpace X]

/-- A local countable network suffices for local countability when there
are no injective convergent sequences. -/
theorem locally_countable [h : LocallyCountableNetwork X]
    (hn : ¬ HasNontrivialConvergentSequence X) : LocallyCountableSpace X := by
  constructor
  intro x
  obtain ⟨S, hs, hS⟩ := h.out x
  refine ⟨S, hs, countable_coe_iff.mp (NodecOrbit.Network.countable_of_network ?_)⟩
  rintro ⟨⟨f, y, hf, ht⟩⟩
  exact hn ⟨⟨Subtype.val ∘ f, y.val, Subtype.val_injective.comp hf,
    (continuous_subtypeVal.tendsto y).comp ht⟩⟩

end TopologyByExample.Independence
