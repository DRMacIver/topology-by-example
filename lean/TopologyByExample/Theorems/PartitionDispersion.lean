/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.PartitionLocal
import TopologyByExample.Theorems.ArtinianInflationSeparation
import TopologyByExample.Theorems.QuotientCoverTests
import TopologyByExample.Theorems.PartitionSingletons

/-!
# Partition spaces with a countable dispersion set

The union of all nonsingleton blocks is countable. Each point thus has a
countable neighbourhood, and removing this union from an uncountable space
leaves a closed discrete subset of the same cardinality.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.PartitionTopologySpace

open QuotientCoverTests

variable {Y : Type*} [TopologicalSpace Y] [PartitionTopologySpace Y]
  [HasCountableDispersionSet Y]

/-- Each block is a countable neighbourhood of all its points. -/
theorem locallyCountable_of_dispersion : LocallyCountableSpace Y := by
  have : DiscreteTopology (SeparationQuotient Y) := partition_iff.mp inferInstance
  have h := IndiscreteFibres.quotient Y
  refine h.locallyCountable_iff.mpr ⟨?_, (h.partition_dispersion.mp inferInstance).1⟩
  exact ⟨fun x ↦ ⟨{x}, (isOpen_discrete _).mem_nhds rfl, countable_singleton _⟩⟩

/-- If the space has at least continuum many points, so does the closed
discrete union of its singleton blocks. -/
theorem closedDiscreteContinuum_of_dispersion (hk : ¬ #Y < 𝔠) :
    ∃ s : Set Y, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  have : DiscreteTopology (SeparationQuotient Y) := partition_iff.mp inferInstance
  let p : Y → SeparationQuotient Y := SeparationQuotient.mk
  let m := fun x ↦ #{y // p y = x}
  have h : IndiscreteFibres m p := IndiscreteFibres.quotient Y
  obtain ⟨hm, hn⟩ := h.partition_dispersion.mp inferInstance
  let D := p ⁻¹' {x | m x ≠ 1}
  have hc : D.Countable := (h.countable_preimage_iff _).mpr
    ⟨le_aleph0_iff_set_countable.mp hn, fun x _ ↦ hm x⟩
  have hy := aleph0_lt_continuum.trans_le (not_lt.mp hk)
  have : Infinite Y := Cardinal.infinite_iff.mpr hy.le
  rw [h.partition_closed_discrete, ← h.partition_singletons]
  have he : 𝔠 ≤ #(Dᶜ : Set Y) := by
    rw [mk_compl_of_infinite D (hc.le_aleph0.trans_lt hy)]
    exact not_lt.mp hk
  exact he.trans (mk_le_mk_of_subset (show Dᶜ ⊆ {y | m (p y) = 1} from
    fun _ hD ↦ not_ne_iff.mp hD))

end TopologyByExample.PartitionTopologySpace
