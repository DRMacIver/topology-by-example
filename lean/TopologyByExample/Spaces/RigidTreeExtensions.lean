/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.RigidTreeLayer
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.ExtensionDispersion
public import TopologyByExample.Theorems.ExtensionTransfers
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.DensePointMetacompact
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.HomeomorphismGroupOperators

/-!
# Two rigid spaces with a dispersion point

Adjoining a point to the rigid tree layer preserves rigidity in both the open and
closed extensions. In the former, every sequence converges to the new point.
In the latter, every nonempty open set contains the new point.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RigidTreeExtensions

open RigidTreeLayer

/-- The rigid tree layer with a point whose sole neighborhood is the whole space. -/
abbrev OpenTree := OpenExtension X

/-- The rigid tree layer with a point in every nonempty open set. -/
abbrev ClosedTree := ClosedExtension X

private theorem layer_not_baire : ¬BaireSpace X :=
  fun _ ↦ not_isMeagre_univ_of_baireSpace meagre

private theorem layer_not_countablyCompact : ¬CountablyCompactSpace X :=
  fun _ ↦ layer_not_baire baireSpace_of_countablyCompactSpace_of_regularSpace

private theorem layer_not_weaklyLocallyCompact : ¬WeaklyLocallyCompactSpace X :=
  fun _ ↦ layer_not_baire baireSpace_of_regularSpace_of_weaklyLocallyCompactSpace

private theorem layer_not_hyperconnected : ¬PreirreducibleSpace X :=
  fun _ ↦ not_subsingleton X subsingleton_of_preirreducibleSpace_of_t2Space

private theorem layer_not_sequential : ¬SequentialSpace X :=
  fun _ ↦ not_discrete discreteTopology_of_sequentialSpace_of_sequentiallyDiscreteSpace

private theorem layer_not_scattered : ¬ScatteredSpace X :=
  fun _ ↦ layer_not_baire baireSpace_of_scatteredSpace

private theorem layer_not_pSpace : ¬PSpace X :=
  fun _ ↦ not_discrete PSpace.discreteTopology_of_countable

namespace OpenTree

/-- The open extension contains an infinite copy of the layer. -/
theorem infinite : Infinite OpenTree :=
  Infinite.of_injective OpenExtension.some OpenExtension.some_injective

attribute [local instance] infinite

/-- Deleting the new point leaves the totally separated layer. -/
theorem dispersion : HasDispersionPoint OpenTree :=
  OpenExtension.hasDispersionPoint_iff.mpr inferInstance

/-- Every homeomorphism fixes the new point and restricts to the rigid layer. -/
theorem rigid : RigidSpace OpenTree := HomeoGroups.openExtension_rigid_iff.mpr inferInstance

/-- Every injective sequence converges to the new point. -/
theorem convergentSequence : HasNontrivialConvergentSequence OpenTree :=
  ⟨Infinite.natEmbedding OpenTree, OpenExtension.point, (Infinite.natEmbedding OpenTree).injective,
    OpenExtension.tendsto_nhds_point atTop _⟩

/-- The whole extension is an infinite compact subset. -/
theorem not_anticompact : ¬AnticompactSpace OpenTree :=
  fun h ↦ infinite_univ (h.finite_of_isCompact _ isCompact_univ)

/-- The new point belongs to the closure of each ordinary singleton. -/
theorem not_t1 : ¬T1Space OpenTree := OpenExtension.not_t1Space

/-- Disjoint nonempty open subsets of the layer remain open in the extension. -/
theorem not_hyperconnected : ¬PreirreducibleSpace OpenTree :=
  fun h ↦ layer_not_hyperconnected (OpenExtension.preirreducibleSpace_iff.mp h)

/-- The new point belongs to the closures of disjoint nonempty open sets. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected OpenTree :=
  fun h ↦ layer_not_hyperconnected (OpenExtension.extremallyDisconnected_iff.mp h)

/-- Local connectedness would make the open totally disconnected layer discrete. -/
theorem not_locallyConnected : ¬LocallyConnectedSpace OpenTree :=
  fun h ↦ not_locallyConnectedSpace_of_not_discreteTopology not_discrete
    (OpenExtension.locallyConnectedSpace_iff.mp h)

/-- The open extension fails local path connectedness. -/
theorem not_locallyPathConnected : ¬LocallyPathConnectedSpace OpenTree :=
  fun _ ↦ not_locallyConnected inferInstance

/-- The open layer has no isolated point. -/
theorem not_scattered : ¬ScatteredSpace OpenTree :=
  fun h ↦ layer_not_scattered (OpenExtension.scatteredSpace_iff.mp h)

/-- The layer and its one-point remainder are both meagre. -/
theorem meagre_univ : IsMeagre (univ : Set OpenTree) :=
  not_not.mp fun h ↦ OpenExtension.not_isMeagre_univ_iff.mp h meagre

/-- The nonempty open extension is meagre in itself. -/
theorem not_baire : ¬BaireSpace OpenTree :=
  fun _ ↦ not_isMeagre_univ_of_baireSpace meagre_univ

/-- The ordinary layer is a noncompact open subspace. -/
theorem not_noetherian : ¬NoetherianSpace OpenTree := by
  intro h
  have := OpenExtension.noetherianSpace_iff.mp h
  exact layer_not_countablyCompact inferInstance

/-- Sequentiality would make the sequentially discrete open layer discrete. -/
theorem not_sequential : ¬SequentialSpace OpenTree :=
  fun h ↦ layer_not_sequential (OpenExtension.sequential_iff.mp h)

/-- A Fréchet–Urysohn space would be sequential. -/
theorem not_frechetUrysohn : ¬FrechetUrysohnSpace OpenTree :=
  fun _ ↦ not_sequential inferInstance

/-- Radiality and countable tightness would imply the Fréchet–Urysohn property. -/
theorem not_radial : ¬RadialSpace OpenTree := by
  intro h
  have : CountablyTightSpace OpenTree :=
    ⟨fun s _ hx ↦ ⟨s, Subset.rfl, Set.to_countable s, hx⟩⟩
  exact not_frechetUrysohn CompactHausdorff.radial_countablyTight_frechetUrysohn

/-- First countability would imply sequentiality. -/
theorem not_firstCountable : ¬FirstCountableTopology OpenTree :=
  fun _ ↦ not_sequential inferInstance

/-- The extension admits no countable base. -/
theorem not_secondCountable : ¬SecondCountableTopology OpenTree :=
  fun _ ↦ not_firstCountable inferInstance

/-- A σ-locally finite base would imply first countability. -/
theorem not_sigmaLocallyFiniteBase : ¬SigmaLocallyFiniteBase OpenTree :=
  fun _ ↦ not_firstCountable inferInstance

/-- An Alexandrov space is first countable. -/
theorem not_alexandrov : ¬AlexandrovDiscrete OpenTree :=
  fun _ ↦ not_firstCountable inferInstance

/-- The ordinary layer is a nondiscrete countable T₁ space. -/
theorem not_pSpace : ¬PSpace OpenTree :=
  fun h ↦ layer_not_pSpace (OpenExtension.pSpace_iff.mp h)

/-- The layer has no compact neighborhood at any node. -/
theorem not_locallyCompact : ¬LocallyCompactSpace OpenTree := by
  intro h
  have := OpenExtension.locallyCompactSpace_iff.mp h
  exact layer_not_weaklyLocallyCompact inferInstance

/-- Core compactness would imply local compactness on the Hausdorff layer. -/
theorem not_coreCompact : ¬CoreCompactSpace OpenTree := by
  intro h
  have := OpenExtension.coreCompactSpace_iff.mp h
  have : SoberSpace X := soberSpace_of_t2Space
  have : LocallyCompactSpace X := locallyCompactSpace_of_sober_of_coreCompact
  exact layer_not_weaklyLocallyCompact inferInstance

end OpenTree

namespace ClosedTree

/-- Deleting the new point leaves the totally separated layer. -/
theorem dispersion : HasDispersionPoint ClosedTree :=
  ClosedExtension.hasDispersionPoint_iff.mpr inferInstance

/-- Homeomorphisms of the closed extension also fix every point. -/
theorem rigid : RigidSpace ClosedTree := HomeoGroups.closedExtension_rigid_iff.mpr inferInstance

/-- Two distinct ordinary singletons are closed and have no disjoint neighborhoods. -/
theorem not_normal : ¬NormalSpace ClosedTree := ClosedExtension.not_normalSpace

/-- The new point is dense, so its singleton cannot be closed. -/
theorem not_t1 : ¬T1Space ClosedTree := ClosedExtension.not_t1Space

/-- Point-star refinements would imply normality. -/
theorem not_fullyT4 : ¬FullyT4Space ClosedTree := fun _ ↦ not_normal inferInstance

/-- Complete normality would imply normality. -/
theorem not_completelyNormal : ¬CompletelyNormalSpace ClosedTree :=
  fun _ ↦ not_normal inferInstance

/-- Disjoint closed singletons prevent ultraconnectedness. -/
theorem not_ultraconnected : ¬UltraconnectedSpace ClosedTree :=
  fun _ ↦ not_normal inferInstance

/-- The closed subspace of ordinary points has no isolated point. -/
theorem not_scattered : ¬ScatteredSpace ClosedTree :=
  fun h ↦ layer_not_scattered (ClosedExtension.scatteredSpace_iff.mp h)

/-- Sequentiality passes to the closed ordinary layer. -/
theorem not_sequential : ¬SequentialSpace ClosedTree :=
  fun _ ↦ layer_not_sequential ClosedExtension.sequential_reflect

/-- The closed ordinary layer is a nondiscrete countable T₁ space. -/
theorem not_pSpace : ¬PSpace ClosedTree :=
  fun h ↦ layer_not_pSpace (ClosedExtension.pSpace_iff.mp h)

/-- A compact subset intersects the closed layer in a finite set. -/
theorem anticompact : AnticompactSpace ClosedTree :=
  ClosedExtension.anticompact_iff.mpr inferInstance

/-- Countable compactness fails on the closed layer. -/
theorem not_countablyCompact : ¬CountablyCompactSpace ClosedTree :=
  fun h ↦ layer_not_countablyCompact (ClosedExtension.countablyCompactSpace_iff.mp h)

/-- The closed extension is noncompact. -/
theorem not_compact : ¬CompactSpace ClosedTree :=
  fun _ ↦ not_countablyCompact inferInstance

/-- Sequential compactness would imply countable compactness. -/
theorem not_seqCompact : ¬SeqCompactSpace ClosedTree :=
  fun _ ↦ not_countablyCompact inferInstance

/-- The T₁ layer fails limit point compactness. -/
theorem not_limitPointCompact :
    ¬(∀ s : Set ClosedTree, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  fun h ↦ layer_not_countablyCompact
    (countablyCompactSpace_of_limitPointCompact (ClosedExtension.limitPoint_reflect h))

/-- All nonempty opens contain the new point, so a point-finite open refinement
would reduce any countable open cover to a finite subcover. -/
theorem not_countablyMetacompact : ¬CountablyMetacompactSpace ClosedTree :=
  fun _ ↦ not_countablyCompact
    (countablyCompactSpace_of_countablyMetacompact_of_dense_point ClosedExtension.point
      fun _ ho hn ↦ ClosedExtension.point_mem_of_isOpen ho hn)

/-- The closed extension fails metacompactness. -/
theorem not_metacompact : ¬MetacompactSpace ClosedTree :=
  fun _ ↦ not_countablyMetacompact inferInstance

/-- The closed extension fails countable paracompactness. -/
theorem not_countablyParacompact : ¬CountablyParacompactSpace ClosedTree :=
  fun _ ↦ not_countablyMetacompact inferInstance

/-- The closed extension fails paracompactness. -/
theorem not_paracompact : ¬ParacompactSpace ClosedTree :=
  fun _ ↦ not_metacompact inferInstance

/-- The closed extension fails hereditary paracompactness. -/
theorem not_hereditarilyParacompact : ¬HereditarilyParacompactSpace ClosedTree :=
  fun _ ↦ not_paracompact CompactHausdorff.hereditarilyParacompact_paracompact

/-- Compact neighborhoods would restrict to compact neighborhoods on the layer. -/
theorem not_weaklyLocallyCompact : ¬WeaklyLocallyCompactSpace ClosedTree :=
  fun h ↦ layer_not_weaklyLocallyCompact (ClosedExtension.weaklyLocallyCompactSpace_iff.mp h)

/-- Local relative compactness would imply weak local compactness. -/
theorem not_locallyRelativelyCompact : ¬LocallyRelativelyCompactSpace ClosedTree :=
  fun _ ↦ not_weaklyLocallyCompact inferInstance

end ClosedTree

end TopologyByExample.RigidTreeExtensions
