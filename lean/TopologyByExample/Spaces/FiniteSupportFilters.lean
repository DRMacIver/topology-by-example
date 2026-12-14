/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.FiniteSupportExtension
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Theorems.AntiSequential
public import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.CompactHausdorffCore
import Mathlib.Order.Minimal
import Mathlib.Topology.Baire.Lemmas

/-!
# Finite support extensions of two ultrafilter spaces

Both extensions are countable, ultraconnected and anticompact. The single ultrafilter
space gives a scattered extension without weak local compactness or radiality. The free
ultrafilter topology gives a non-Baire extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Filter Set TopologicalSpace Topology

namespace TopologyByExample.FiniteSupportExtension

/-- An isolated point in the trace on the open subspace remains isolated in the given set.
For a set of vertices alone, choose one with inclusion-minimal support. -/
theorem scatteredSpace_of_scatteredSpace {Y : Type*} [TopologicalSpace Y] [ScatteredSpace Y] :
    ScatteredSpace (FiniteSupportExtension Y) := by
  refine scatteredSpace_iff_exists_isolated.mpr fun s hs ↦ ?_
  by_cases h : (base ⁻¹' s).Nonempty
  · obtain ⟨y, hy, U, hU, hi⟩ := ScatteredSpace.exists_isolated h
    obtain ⟨V, hVU, hV, hyV⟩ := mem_nhds_iff.mp hU
    refine ⟨base y, hy, base '' V, (isOpenEmbedding_base.isOpenMap V hV).mem_nhds
      ⟨y, hyV, rfl⟩, ?_⟩
    rintro _ ⟨⟨z, hz, rfl⟩, hzs⟩
    exact congrArg base (hi ⟨hVU hz, hzs⟩)
  have hv : ∃ F, vertex F ∈ s := by
    obtain ⟨y | F, hx⟩ := hs
    · exact (h ⟨y, hx⟩).elim
    · exact ⟨F, hx⟩
  obtain ⟨F, hF, hmin⟩ := exists_minimal_of_wellFoundedLT (fun F ↦ vertex F ∈ s) hv
  refine ⟨vertex F, hF, chart F, (isOpen_chart F).mem_nhds
    (vertex_mem_chart.mpr (Finset.Subset.refl _)), ?_⟩
  rintro (y | G) ⟨hg, hgs⟩
  · exact (h ⟨y, hgs⟩).elim
  · have hGF := vertex_mem_chart.mp hg
    exact congrArg vertex (le_antisymm hGF (hmin hgs hGF))

/-- The finite support extension of the single free ultrafilter space. -/
abbrev SingleFilter := FiniteSupportExtension (SingleUltrafilter (hyperfilter ℕ))

namespace SingleFilter

/-- Every compact subset of the extension is finite. -/
theorem anticompactSpace : AnticompactSpace SingleFilter := by
  have := SingleUltrafilter.anticompactSpace_hyperfilter
  infer_instance

/-- No injective sequence in the extension converges. -/
theorem not_hasNontrivialConvergentSequence : ¬HasNontrivialConvergentSequence SingleFilter := by
  have := anticompactSpace
  exact not_hasNontrivialConvergentSequence_of_anticompactSpace

/-- The original space has only one nonisolated point, so the extension is scattered. -/
theorem scatteredSpace : ScatteredSpace SingleFilter := by
  have := scatteredSpace_of_forall_ne_isOpen_singleton
    (SingleUltrafilter.point (hyperfilter ℕ)) fun _ ↦ SingleUltrafilter.isOpen_singleton_of_ne
  exact scatteredSpace_of_scatteredSpace

private theorem not_discrete_base : ¬DiscreteTopology (SingleUltrafilter (hyperfilter ℕ)) :=
  fun _ ↦ SingleUltrafilter.not_isOpen_singleton_point (F := hyperfilter ℕ) (isOpen_discrete _)

/-- The open subspace is totally disconnected and nondiscrete. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace SingleFilter := by
  intro h
  have := SingleUltrafilter.totallySeparatedSpace_hyperfilter
  have := (isOpenEmbedding_base (Y := SingleUltrafilter (hyperfilter ℕ))).locallyConnectedSpace
  exact not_discrete_base discreteTopology_of_locallyConnectedSpace

/-- The original countable T₁ subspace would be discrete in a P-space. -/
theorem not_pSpace : ¬PSpace SingleFilter := by
  intro h
  have := SingleUltrafilter.totallySeparatedSpace_hyperfilter
  have := PSpace.of_isInducing
    (isOpenEmbedding_base (Y := SingleUltrafilter (hyperfilter ℕ))).isEmbedding.isInducing
  exact not_discrete_base PSpace.discreteTopology_of_countable

private theorem not_alexandrovDiscrete : ¬AlexandrovDiscrete SingleFilter := by
  intro h
  apply not_pSpace
  constructor
  intro s hs
  obtain ⟨U, ho, rfl⟩ := hs.eq_iInter_nat
  exact isOpen_iInter ho

/-- Weak local compactness would give each point a finite neighbourhood. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace SingleFilter := by
  intro h
  have := anticompactSpace
  exact not_alexandrovDiscrete alexandrovDiscrete_of_anticompactSpace_of_weaklyLocallyCompactSpace

/-- A sequential anticompact space is Alexandrov discrete. -/
theorem not_sequentialSpace : ¬SequentialSpace SingleFilter := by
  intro h
  have := anticompactSpace
  exact not_alexandrovDiscrete alexandrovDiscrete_of_anticompactSpace_of_sequentialSpace

/-- The extension fails first countability. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology SingleFilter :=
  fun _ ↦ not_sequentialSpace inferInstance

/-- Countability would turn radiality into the Fréchet–Urysohn property. -/
theorem not_radialSpace : ¬RadialSpace SingleFilter := by
  intro h
  have : CountablyTightSpace SingleFilter := ⟨fun A _ hx ↦ ⟨A, subset_rfl, to_countable _, hx⟩⟩
  have := CompactHausdorff.radial_countablyTight_frechetUrysohn (X := SingleFilter)
  exact not_sequentialSpace inferInstance

end SingleFilter

/-- The finite support extension of the free ultrafilter topology on the naturals. -/
abbrev CrowdedFilter := FiniteSupportExtension (UltrafilterTopology (hyperfilter ℕ))

namespace CrowdedFilter

/-- Every compact subset of the extension is finite. -/
theorem anticompactSpace : AnticompactSpace CrowdedFilter := by
  have := UltrafilterTopology.anticompactSpace_hyperfilter
  infer_instance

/-- No injective sequence in the extension converges. -/
theorem not_hasNontrivialConvergentSequence : ¬HasNontrivialConvergentSequence CrowdedFilter := by
  have := anticompactSpace
  exact not_hasNontrivialConvergentSequence_of_anticompactSpace

/-- The countable open subspace is T₁ and has no isolated points, so it fails the
Baire property. -/
theorem not_baireSpace : ¬BaireSpace CrowdedFilter := by
  intro h
  let Y := UltrafilterTopology (hyperfilter ℕ)
  have : Nonempty Y := ⟨(UltrafilterTopology.equivNat _).symm 0⟩
  have : T1Space Y := UltrafilterTopology.t1Space_hyperfilter
  have := (isOpenEmbedding_base (Y := Y)).baireSpace
  have hd (x : Y) : Dense ({x}ᶜ : Set Y) := by
    refine dense_compl_singleton_iff_not_open.mpr fun ho ↦ ?_
    exact UltrafilterTopology.notMem_filter_of_finite hyperfilter_le_cofinite
      (finite_singleton x) (UltrafilterTopology.mem_filter_of_isOpen ho (singleton_nonempty x))
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen (fun _ ↦ isOpen_compl_singleton) hd).nonempty
  exact mem_iInter.mp hx x rfl

end CrowdedFilter

end TopologyByExample.FiniteSupportExtension
