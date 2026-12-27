/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.PlanarRetractInvariant
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Local contractibility from invariant neighbourhoods

For a retraction preserving arbitrarily small contractible open
neighbourhoods, the traces of these neighbourhoods on the retract give a
basis of open contractible sets. We also relate this condition to Mathlib's
strong local contractibility.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- An open contractible neighbourhood basis is a contractible neighbourhood
basis in the sense of Mathlib. -/
theorem LocalHomotopy.LocalContractible.stronglyLocallyContractibleSpace
    (h : LocalHomotopy.LocalContractible X) : StronglyLocallyContractibleSpace X where
  contractible_basis x := by
    rw [Filter.hasBasis_self]
    intro U hU
    obtain ⟨V, hv, -, hsub, hc⟩ := h x U hU
    exact ⟨V, hv, hc, hsub⟩

/-- A basis of contractible open invariant sets around the points of a
monotone retract induces an open contractible basis on the retract. -/
theorem IsMonotoneRetraction.localContractible_of_invariant_basis
    {K : Set X} {r : X → X} (hr : IsMonotoneRetraction r K)
    (h : ∀ x ∈ K, ∀ U ∈ 𝓝 x, ∃ V ⊆ U,
      x ∈ V ∧ IsOpen V ∧ ContractibleSpace V ∧ MapsTo r V V) :
    LocalHomotopy.LocalContractible K := by
  intro x W hw
  obtain ⟨U, hu, huw⟩ := (mem_nhds_subtype K x W).mp hw
  obtain ⟨V, hvu, hx, hv, hc, hrv⟩ := h x x.property U hu
  have ho : IsOpen ((Subtype.val : K → X) ⁻¹' V) := hv.preimage continuous_subtypeVal
  exact ⟨_, ho.mem_nhds hx, ho, (preimage_mono hvu).trans huw,
    hr.contractibleSpace_of_mapsTo hrv⟩

end TopologyByExample
