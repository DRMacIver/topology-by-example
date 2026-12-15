/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.OmegaOneInitialCantor
public import TopologyByExample.Theorems.ExtensionDispersion
public import TopologyByExample.Theorems.ExtensionTransfers
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07

/-!
# A biconnected hereditarily separable space that is not Lindelöf (TBE-OP-10289)

The witness is the closed extension of `OmegaOneInitialCantor`: a new point is added to every
nonempty open set. `OmegaOneInitialCantor` is totally separated, hereditarily separable and not
Lindelöf. The closed extension of a totally disconnected space has a dispersion point, hence is
biconnected; it is Lindelöf exactly when the original space is. A subset containing the new point
has that point as a dense point, and a subset missing it is a copy of a subspace of the original
space, so the closed extension is hereditarily separable.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10289

open ClosedExtension

/-- TBE-OP-10289 has a positive answer: the closed extension of `OmegaOneInitialCantor` is
biconnected and hereditarily separable but not Lindelöf. -/
theorem curated100Frontier10289 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10289 := by
  have : HasDispersionPoint (ClosedExtension OmegaOneInitialCantor) :=
    ClosedExtension.hasDispersionPoint_iff.2 inferInstance
  exact ⟨ClosedExtension OmegaOneInitialCantor, inferInstance, inferInstance,
    ClosedExtension.separable_transfer.2 inferInstance,
    fun h ↦ OmegaOneInitialCantor.not_lindelofSpace (lindelofSpace_iff.1 h)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10289
