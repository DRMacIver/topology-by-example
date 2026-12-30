/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactTraces.Traces
public import TopologyByExample.Theorems.SparseSubmaximal.SparseLayer
public import TopologyByExample.Theorems.NodecUniqueLimits

/-!
# Non-isolated points in nodec Lindelöf Σ-spaces

Every compact subset of a nodec space with unique sequential limits
contains only finitely many non-isolated points of the whole space.
The countable network for a compact cover bounds their total number.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.NodecSpace

variable {X : Type*} [TopologicalSpace X] [UniqueSequentialLimitsSpace X]

/-- The derivative is countable even without submaximality. -/
theorem countable_nonisolated_of_lindelofSigma (h : NodecSpace X) (hl : LindelofSigma X) :
    {x : X | ¬ IsOpen ({x} : Set X)}.Countable :=
  hl.countable_of_finite_compact_traces fun _ hk ↦
    h.finite_nonisolated_of_unique hk inter_subset_right (fun _ hx ↦ hx.1)

omit [UniqueSequentialLimitsSpace X] in
private theorem discrete_outside : IsDiscrete {x : X | ¬ IsOpen ({x} : Set X)}ᶜ := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_
  exact ⟨{x},by_contra hx,inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩

/-- Cover the space by the isolated points and countably many singletons. -/
theorem sigma_discrete_of_lindelofSigma (h : NodecSpace X) (hl : LindelofSigma X) :
    SigmaDiscreteSpace X :=
  SigmaDiscreteSpace.of_countable_discrete (h.countable_nonisolated_of_lindelofSigma hl)
    discrete_outside

/-- Removing the non-isolated points leaves a discrete space. -/
theorem dispersion_of_lindelofSigma (h : NodecSpace X) (hl : LindelofSigma X) :
    HasCountableDispersionSet X := by
  have := isDiscrete_iff_discreteTopology.mp (discrete_outside (X := X))
  exact ⟨_,h.countable_nonisolated_of_lindelofSigma hl,
    totallyDisconnectedSpace_subtype_iff.mp inferInstance⟩

/-- With a clopen base, every subspace admits disjoint open refinements. -/
theorem hereditary_of_lindelofSigma [ZeroDimensionalSpace X] (h : NodecSpace X)
    (hl : LindelofSigma X) : HereditarilyParacompactSpace X := by
  refine ⟨fun S ↦ ?_⟩
  have := SubmaximalSpace.ultra_subspace_of_countable
    (h.countable_nonisolated_of_lindelofSigma hl) S
  have : StronglyParacompactSpace S := strong_of_ultra
  exact paracompact_of_strong

end TopologyByExample.NodecSpace
