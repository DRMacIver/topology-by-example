/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.Operators.SparseTwin001
import TopologyByExample.Spaces.OmegaOneInitialCantor
import TopologyByExample.Spaces.SparseTwin017
import TopologyByExample.Theorems.ExtensionTransfers
import TopologyByExample.Theorems.TinyBundle024

/-!
# Closed extensions with fixed points and dispersion points

Adjoin a point belonging to every nonempty open set. A continuous self-map
moving this point into the old T₁ space must be constant. The old space is
closed, so its failure of Lindelöfness persists.

The dispersion point arguments use the witnesses in Deklan Webster’s
solutions to TBE-OP-10289 and TBE-OP-9229. Those proofs establish the
dispersion point property en route to biconnectedness.

Written with OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Resolved.ClosedExtensionFixedPoint

/-- One space simultaneously witnesses both requirements. -/
private theorem joint :
    ∃ (X : Type) (_ : TopologicalSpace X), FixedPointProperty X ∧ HasDispersionPoint X ∧
      HereditarilySeparableSpace X ∧ ¬ LindelofSpace X :=
  ⟨ClosedExtension OmegaOneInitialCantor, inferInstance,
    ClosedExtension.fixed_of_fpp_or_t1 (.inr inferInstance),
    ClosedExtension.hasDispersionPoint_iff.mpr inferInstance,
    ClosedExtension.separable_transfer.mpr inferInstance,
    fun h ↦ OmegaOneInitialCantor.not_lindelofSpace (ClosedExtension.lindelofSpace_iff.mp h)⟩

/-- TBE-OP-8514. Every continuous self-map has a fixed point. -/
public theorem op8514 : FrontierMined.Curated100Frontier8514 := by
  obtain ⟨X, t, hf, -, hs, hn⟩ := joint
  exact ⟨X, t, hf, hs, hn⟩

/-- TBE-OP-9648. Deleting the added point leaves a totally disconnected space. -/
public theorem op9648 : FrontierMined.Curated100Frontier9648 := by
  obtain ⟨X, t, -, hd, hs, hn⟩ := joint
  exact ⟨X, t, hd, hs, hn⟩

/-- TBE-OP-8916. The original tree already forces weight above the continuum. -/
public theorem op8916 : FrontierMined.Curated100Frontier8916 := by
  have := BranchTree.totallySeparatedSpace
  exact ⟨ClosedExtension BranchTree.Node, inferInstance,
    ClosedExtension.hasDispersionPoint_iff.mpr inferInstance,
    ClosedExtension.lindelof_transfer.mpr BranchTree.hereditarilyLindelofSpace,
    fun h ↦ BranchTree.not_weightAtMostContinuum (ClosedExtension.weight_iff.mp h)⟩

end TopologyByExample.OpenProblems.Resolved.ClosedExtensionFixedPoint
