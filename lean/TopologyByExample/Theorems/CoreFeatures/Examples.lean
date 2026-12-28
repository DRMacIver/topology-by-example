/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreFeatures.Profile
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.ExistingSpaceProfileCompletions
public import TopologyByExample.Theorems.ReznichenkoUltrafilter
public import TopologyByExample.Spaces.SparseTwin003
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.BouquetClassical

/-!
# Four separable Hausdorff models

The Hilbert cube supplies the dimension obstruction. A free ultrafilter
serves twice, first as a neighborhood filter of an extra point and then
as a subspace of Cantor space. The countably branching fan supplies the
obstruction to k-Lindelöfness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreFeatures

open SelectionPrinciples CoverGames PolishSpaces

/-- A singleton realizes the four positive signs. -/
theorem singleton_model : Model true true true true := by
  refine ⟨Unit, inferInstance, inferInstance, inferInstance, inferInstance, ?_⟩
  exact ⟨iff_of_true countableDimensional_of_subsingleton rfl, iff_of_true inferInstance rfl,
    fun _ ↦ inferInstance, fun _ ↦ rfl, fun _ ↦ CountableKNetwork.of_secondCountable,
    fun _ ↦ rfl⟩

/-- The Hilbert cube realizes only the dimension obstruction. -/
theorem dimension_model : Model false true true true := by
  have hd : ¬CountableDimensionalSpace (ℕ → unitInterval) := by
    intro h
    exact not_weaklyInfiniteDimensionalSpace_hilbertCube
      countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional
  exact ⟨ℕ → unitInterval, inferInstance, inferInstance, inferInstance, inferInstance,
    iff_of_false hd Bool.false_ne_true, iff_of_true inferInstance rfl, fun _ ↦ inferInstance,
    fun _ ↦ rfl, fun _ ↦ CountableKNetwork.of_secondCountable, fun _ ↦ rfl⟩

/-- One ultrafilter limit gives only the obstruction to compact coherence. -/
theorem coherence_model : Model true false true true := by
  let X := SingleUltrafilter (hyperfilter ℕ)
  have : TotallySeparatedSpace X := SingleUltrafilter.totallySeparatedSpace_hyperfilter
  have : AnticompactSpace X := SingleUltrafilter.anticompactSpace_hyperfilter
  have : CountableNetwork X := CountableNetwork.of_countable
  have hn : ¬CompactlyCoherentSpace X := by
    intro hk
    have : DiscreteTopology X := CompactTests.anticompact_discrete
    exact SingleUltrafilter.not_isOpen_singleton_point (F := hyperfilter ℕ) (isOpen_discrete _)
  exact ⟨X, inferInstance, ⟨SingleUltrafilter.point _⟩, inferInstance, inferInstance,
    iff_of_true countableDimensionalSpace_of_countable rfl, iff_of_false hn Bool.false_ne_true,
    fun _ ↦ sigmaCompactSpace_of_countable, fun _ ↦ rfl,
    fun _ ↦ CountableKNetwork.of_anticompact, fun _ ↦ rfl⟩

/-- The same ultrafilter as a Cantor subspace gives only the grouping obstruction. -/
theorem grouping_model : Model true true false true := by
  let X := ReznichenkoUltrafilter.Space (hyperfilter ℕ)
  have : Nontrivial X := ReznichenkoUltrafilter.nontrivial hyperfilter_le_cofinite
  have : ZeroDimensionalSpace X := ReznichenkoUltrafilter.zeroDimensional _
  have hn : ¬OmegaChooseGroupable X :=
    ReznichenkoUltrafilter.not_omegaChooseGroupable hyperfilter_le_cofinite
  exact ⟨X, inferInstance, inferInstance, inferInstance, inferInstance,
    iff_of_true zeroDimensional_countableDimensional rfl, iff_of_true inferInstance rfl,
    fun h ↦ (Bool.false_ne_true h).elim, fun h ↦ (hn h).elim,
    fun _ ↦ CountableKNetwork.of_secondCountable, fun _ ↦ rfl⟩

private theorem fan_hausdorff : T2Space BranchFan.Space := by
  have ho (s : BranchFan.Node) : IsOpen ({BranchFan.Space.pt s} : Set BranchFan.Space) :=
    BranchFan.open_iff.mpr fun h ↦ by simp at h
  constructor
  intro x y h
  cases x with
  | pt s => exact ⟨_, _, ho s, isOpen_compl_singleton, rfl, h.symm, disjoint_compl_right⟩
  | tip =>
    cases y with
    | tip => exact (h rfl).elim
    | pt s => exact ⟨_, _, isOpen_compl_singleton, ho s, h, rfl, disjoint_compl_left⟩

/-- The countably branching sequential fan gives only the k-Lindelöf obstruction. -/
theorem lindelof_model : Model true true true false := by
  have := BranchFan.sequentialSpace
  exact ⟨BranchFan.Space, inferInstance, inferInstance, fan_hausdorff, inferInstance,
    iff_of_true countableDimensionalSpace_of_countable rfl, iff_of_true inferInstance rfl,
    fun _ ↦ sigmaCompactSpace_of_countable, fun _ ↦ rfl, fun h ↦ (Bool.false_ne_true h).elim,
    fun h ↦ (BranchFan.not_kLindelof h).elim⟩

end TopologyByExample.CoreFeatures
