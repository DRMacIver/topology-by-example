/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Theorems.PathsWithoutSequences
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SizeTwoGapResolutions

/-!
# Paths and local arc connectedness without injective convergent sequences

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6680

open FrontierMined Set

attribute [local instance] kcSpace_of_t2Space paracompactSpace_of_pseudoMetrizableSpace

/-- TBE-OP-6680. A locally arc-connected space without injective convergent sequences
is discrete, so compact subsets are finite. -/
theorem op6680 : ¬ Curated100Frontier6680 := by
  rintro ⟨X, t, ha, h, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h ⟨fun _ h ↦ h.finite_of_discrete⟩

/-- TBE-OP-7405. A locally arc-connected space without injective convergent sequences
is discrete, so perfect normality holds. -/
theorem op7405 : ¬ Curated100Frontier7405 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-7517. A locally arc-connected space without injective convergent sequences
is discrete, so complete regularity holds. -/
theorem op7517 : ¬ Curated100Frontier7517 := by
  rintro ⟨X, t, ha, h, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-7520. A locally arc-connected space without injective convergent sequences
is discrete, so the singleton cover gives point-star refinements. -/
theorem op7520 : ¬ Curated100Frontier7520 := by
  rintro ⟨X, t, ha, h, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-7521. A locally arc-connected space without injective convergent sequences
is discrete, so every subspace is paracompact. -/
theorem op7521 : ¬ Curated100Frontier7521 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h ⟨fun _ ↦ inferInstance⟩

/-- TBE-OP-7648. A locally arc-connected space without injective convergent sequences
is discrete, so paracompactness holds. -/
theorem op7648 : ¬ Curated100Frontier7648 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-7649. A locally arc-connected space without injective convergent sequences
is discrete, so regularity holds. -/
theorem op7649 : ¬ Curated100Frontier7649 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-7661. A locally arc-connected space without injective convergent sequences
is discrete, so sobriety holds. -/
theorem op7661 : ¬ Curated100Frontier7661 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h soberSpace_of_t2Space

/-- TBE-OP-7796. A locally arc-connected space without injective convergent sequences
is discrete, so countable paracompactness holds. -/
theorem op7796 : ¬ Curated100Frontier7796 := by
  rintro ⟨X, t, ha, h, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-7803. A locally arc-connected space without injective convergent sequences
is discrete, so metacompactness holds. -/
theorem op7803 : ¬ Curated100Frontier7803 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-7813. A locally arc-connected space without injective convergent sequences
is discrete, so complete normality holds. -/
theorem op7813 : ¬ Curated100Frontier7813 := by
  rintro ⟨X, t, ha, h, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-7816. A locally arc-connected space without injective convergent sequences
is discrete, so local compactness holds. -/
theorem op7816 : ¬ Curated100Frontier7816 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-7928. A locally arc-connected space without injective convergent sequences
is discrete, so there can be no copy of βℕ. -/
theorem op7928 : ¬ Curated100Frontier7928 := by
  rintro ⟨X, t, hb, ha, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact SizeTwoGapResolutions.not_anticompactSpace_of_containsBetaNat (X := X)
    ⟨fun _ h ↦ h.finite_of_discrete⟩

/-- TBE-OP-7932. A locally arc-connected space without injective convergent sequences
is discrete, so countable metacompactness holds. -/
theorem op7932 : ¬ Curated100Frontier7932 := by
  rintro ⟨X, t, ha, h, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-7934. A locally arc-connected space without injective convergent sequences
is discrete, so the specialisation order gives a d-space. -/
theorem op7934 : ¬ Curated100Frontier7934 := by
  rintro ⟨X, t, ha, h, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h dSpace_of_t1Space

/-- TBE-OP-7938. A locally arc-connected space without injective convergent sequences
is discrete, so tightness is countable. -/
theorem op7938 : ¬ Curated100Frontier7938 := by
  rintro ⟨X, t, ha, h, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h CompactHausdorff.sequential_countablyTight

/-- TBE-OP-7941. A locally arc-connected space without injective convergent sequences
is discrete, so every point has an open neighbourhood with compact closure. -/
theorem op7941 : ¬ Curated100Frontier7941 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h LocallyRelativelyCompactSpace.of_weaklyLocallyCompactSpace_of_r1Space

/-- TBE-OP-7942. A locally arc-connected space without injective convergent sequences
is discrete, so countable intersections of open sets are open. -/
theorem op7942 : ¬ Curated100Frontier7942 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-7943. A locally arc-connected space without injective convergent sequences
is discrete, so singletons witness radiality. -/
theorem op7943 : ¬ Curated100Frontier7943 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h CompactHausdorff.frechetUrysohn_radial

/-- TBE-OP-8082. A locally arc-connected space without injective convergent sequences
is discrete, so well-filteredness holds. -/
theorem op8082 : ¬ Curated100Frontier8082 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h wellFilteredSpace_of_kcSpace

/-- TBE-OP-8089. A locally arc-connected space without injective convergent sequences
is discrete, so compact saturated sets have compact intersections. -/
theorem op8089 : ¬ Curated100Frontier8089 := by
  rintro ⟨X, t, ha, h, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h coherentSpace_of_kcSpace

/-- TBE-OP-8094. A locally arc-connected space without injective convergent sequences
is discrete, so normality holds. -/
theorem op8094 : ¬ Curated100Frontier8094 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-8095. A locally arc-connected space without injective convergent sequences
is discrete, so semiregularity holds. -/
theorem op8095 : ¬ Curated100Frontier8095 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-8103. A locally arc-connected space without injective convergent sequences
is discrete, so the space is T₀. -/
theorem op8103 : ¬ Curated100Frontier8103 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-8104. A locally arc-connected space without injective convergent sequences
is discrete, so every point has a compact neighbourhood. -/
theorem op8104 : ¬ Curated100Frontier8104 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-8109. A locally arc-connected space without injective convergent sequences
is discrete, so the Baire property holds. -/
theorem op8109 : ¬ Curated100Frontier8109 := by
  rintro ⟨X, t, ha, h, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-8110. A locally arc-connected space without injective convergent sequences
is discrete, so core compactness holds. -/
theorem op8110 : ¬ Curated100Frontier8110 := by
  rintro ⟨X, t, ha, h, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h coreCompactSpace_of_locallyCompactSpace

/-- TBE-OP-8119. A locally arc-connected space without injective convergent sequences
is discrete, so the identity witnesses countable dense homogeneity. -/
theorem op8119 : ¬ Curated100Frontier8119 := by
  rintro ⟨X, t, ha, h, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h PolishSpaces.countableDenseHomogeneous_of_discrete

/-- TBE-OP-8122. A locally arc-connected space without injective convergent sequences
is discrete, so the closure of every open set is open. -/
theorem op8122 : ¬ Curated100Frontier8122 := by
  rintro ⟨X, t, ha, h, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-8943. Anticompactness forces paths to have finite image,
which gives strong connectedness by path connectedness. -/
theorem op8943 : ¬ Curated100Frontier8943 := by
  rintro ⟨X, t, ha, hc, h⟩
  have hn := not_hasNontrivialConvergentSequence_of_anticompactSpace (X := X)
  have := stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-9011. Anticompactness forces paths to have finite image,
which gives pseudocompactness by path connectedness. -/
theorem op9011 : ¬ Curated100Frontier9011 := by
  rintro ⟨X, t, ha, hc, h⟩
  have hn := not_hasNontrivialConvergentSequence_of_anticompactSpace (X := X)
  have := stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-9180. Anticompactness forces paths to have finite image,
which gives pseudocompactness by path connectedness. -/
theorem op9180 : ¬ Curated100Frontier9180 := by
  rintro ⟨X, t, ha, hc, h⟩
  have hn := not_hasNontrivialConvergentSequence_of_anticompactSpace (X := X)
  have := stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-9262. Absence of injective convergent sequences forces paths to have finite image,
which gives strong connectedness by path connectedness. -/
theorem op9262 : ¬ Curated100Frontier9262 := by
  rintro ⟨X, t, hc, hn, h⟩
  have := stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-9269. Anticompactness forces paths to have finite image,
which gives pseudocompactness by path connectedness. -/
theorem op9269 : ¬ Curated100Frontier9269 := by
  rintro ⟨X, t, ha, hc, h⟩
  have hn := not_hasNontrivialConvergentSequence_of_anticompactSpace (X := X)
  have := stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-9556. Absence of injective convergent sequences forces paths to have finite image,
which gives pseudocompactness by path connectedness. -/
theorem op9556 : ¬ Curated100Frontier9556 := by
  rintro ⟨X, t, hc, hn, h⟩
  have := stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-9589. Absence of injective convergent sequences forces paths to have finite image,
which gives strong connectedness by path connectedness. -/
theorem op9589 : ¬ Curated100Frontier9589 := by
  rintro ⟨X, t, hc, hn, h⟩
  have := stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-9734. Absence of injective convergent sequences forces paths to have finite image,
which gives pseudocompactness by path connectedness. -/
theorem op9734 : ¬ Curated100Frontier9734 := by
  rintro ⟨X, t, hc, hn, h⟩
  have := stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-9827. Anticompactness forces paths to have finite image,
which gives strong connectedness by path connectedness. -/
theorem op9827 : ¬ Curated100Frontier9827 := by
  rintro ⟨X, t, ha, hc, h⟩
  have hn := not_hasNontrivialConvergentSequence_of_anticompactSpace (X := X)
  have := stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-9894. Absence of injective convergent sequences forces paths to have finite image,
which gives pseudocompactness by path connectedness. -/
theorem op9894 : ¬ Curated100Frontier9894 := by
  rintro ⟨X, t, hc, hn, h⟩
  have := stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-10058. Anticompactness forces paths to have finite image,
which gives strong connectedness by path connectedness. -/
theorem op10058 : ¬ Curated100Frontier10058 := by
  rintro ⟨X, t, ha, hc, h⟩
  have hn := not_hasNontrivialConvergentSequence_of_anticompactSpace (X := X)
  have := stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-10080. Absence of injective convergent sequences forces paths to have finite image,
which gives strong connectedness by path connectedness. -/
theorem op10080 : ¬ Curated100Frontier10080 := by
  rintro ⟨X, t, hc, hn, h⟩
  have := stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence hn
  exact h inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp6680
