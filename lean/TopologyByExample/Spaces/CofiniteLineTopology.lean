/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CofiniteLineSums
public import TopologyByExample.Operators.CofinitePointCovers
public import TopologyByExample.Operators.CofinitePointNeighborhoods
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Operators.CofinitePointSize
import TopologyByExample.Theorems.PiCharacterTransfers
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Operators.LeafBundle001
import TopologyByExample.Theorems.LeafBundle007

/-!
# Local structure of sums of lines with two cofinite points

All real functions are constant. Each cofinite point prevents an arc
from entering it. Countably many lines give hereditary separability and
hereditary Lindelöfness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CofiniteLineSums

open CofinitePoint

variable {D : Type*} [TopologicalSpace D] [DiscreteTopology D]

/-- The sum and both extensions are T₁. -/
theorem t1 : T1Space (Space D) :=
  t1Space_iff.mpr (t1Space_iff.mpr inferInstance)

/-- The sum and both extensions are locally compact. -/
theorem locallyCompact : LocallyCompactSpace (Space D) :=
  locallyCompactSpace_iff.mpr (locallyCompactSpace_iff.mpr inferInstance)

/-- The sum and both extensions are sober. -/
theorem sober : SoberSpace (Space D) :=
  soberSpace_iff.mpr (soberSpace_iff.mpr soberSpace_of_t2Space)

/-- Each extra point is a limit of every injective sequence of ordinary points. -/
theorem frechet : FrechetUrysohnSpace (Space D) :=
  frechet_iff.mpr (frechet_iff.mpr inferInstance)

/-- Every subspace of the extension on countably many lines is separable. -/
theorem hereditarilySeparable [Countable D] : HereditarilySeparableSpace (Space D) := by
  have : SecondCountableTopology D := inferInstance
  exact hereditarilySeparable_iff.mpr
    (hereditarilySeparable_iff.mpr CompactHausdorff.secondCountable_hereditarilySeparable)

/-- Every subspace of the extension on countably many lines is Lindelöf. -/
theorem hereditarilyLindelof [Countable D] : HereditarilyLindelofSpace (Space D) := by
  have : SecondCountableTopology D := inferInstance
  exact hereditarilyLindelof_iff.mpr (hereditarilyLindelof_iff.mpr inferInstance)

/-- The sum is metrizable and the two extensions preserve hereditary paracompactness. -/
theorem hereditarilyParacompact : HereditarilyParacompactSpace (Space D) :=
  hereditarilyParacompact_iff.mpr
    (hereditarilyParacompact_iff.mpr CompactHausdorff.metrizable_hereditarilyParacompact)

/-- Over a countable index set add the two singletons to a countable network. -/
theorem countableNetwork [Countable D] : CountableNetwork (Space D) := by
  have : SecondCountableTopology D := inferInstance
  have : CountableKNetwork (D × ℝ) := CountableKNetwork.of_secondCountable
  exact countableNetwork_iff.mpr (countableNetwork_iff.mpr CountableKNetwork.network)

/-- A countable basis of the sum still works as a π-base. -/
theorem countablePiWeight [Countable D] : CountablePiWeight (Space D) := by
  have : SecondCountableTopology D := inferInstance
  exact countablePiWeight_iff.mpr (countablePiWeight_iff.mpr CountablePiWeight.of_second)

/-- Countable local π-bases suffice, independently of the number of lines. -/
theorem countablePiCharacter : CountablePiCharacter (Space D) :=
  CountablePiCharacter.cofinitePoint.mpr
    (CountablePiCharacter.cofinitePoint.mpr CountablePiCharacter.of_first)

/-- The neighbourhood player wins by excluding already played ordinary points. -/
theorem wSpace : WSpace (Space D) :=
  wSpace_iff.mpr (wSpace_iff.mpr WSpace.of_first)

/-- A compact open basis would restrict to one on a line. -/
theorem not_compactOpenBasis [Nonempty D] : ¬PrespectralSpace (Space D) := by
  intro h
  have : PrespectralSpace (D × ℝ) := prespectralSpace_iff.mp (prespectralSpace_iff.mp h)
  have hr : PrespectralSpace ℝ := (chart (Classical.arbitrary D)).prespectralSpace
  obtain ⟨U, ⟨hu, hc⟩, hx, hs⟩ := hr.isTopologicalBasis.exists_subset_of_mem_open
    (show (0 : ℝ) ∈ Iio 1 from zero_lt_one) isOpen_Iio
  rcases isClopen_iff.mp (show IsClopen U from ⟨hc.isClosed, hu⟩) with he | he
  · exact (show U.Nonempty from ⟨0, hx⟩).ne_empty he
  exact lt_irrefl (1 : ℝ) (hs (by rw [he]; exact mem_univ _))

omit [DiscreteTopology D] in
/-- No neighbourhood of the outer point is arc connected. -/
theorem not_locallyArc [Infinite D] : ¬LocallyArcConnectedSpace (Space D) := by
  have : Infinite (CofinitePoint (D × ℝ)) := Infinite.of_injective base base_injective
  exact not_locallyArcConnected

omit [DiscreteTopology D] in
/-- Every continuous real function is constant. -/
theorem stronglyConnected [Infinite D] : StronglyConnectedSpace (Space D) := by
  constructor
  intro f x y
  have aux (z : Space D) : f z = f point := by
    by_contra hz
    obtain ⟨U, V, hu, hv, hzu, hpv, hd⟩ := t2_separation hz
    have ho := hv.preimage f.continuous
    have hf : (f ⁻¹' V)ᶜ.Finite := ho.2 hpv
    apply large _ (hu.preimage f.continuous) ⟨z, hzu⟩
    exact hf.countable.mono (show f ⁻¹' U ⊆ (f ⁻¹' V)ᶜ from
      fun _ h h' ↦ disjoint_left.mp hd h h')
  exact (aux x).trans (aux y).symm

end TopologyByExample.CofiniteLineSums
