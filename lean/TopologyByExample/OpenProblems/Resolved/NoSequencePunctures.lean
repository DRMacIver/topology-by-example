/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.HereditaryCovering
import TopologyByExample.Theorems.TinyBundle015
import TopologyByExample.OpenProblems.Resolved.SequentiallyDiscreteClosedPoints
import TopologyByExample.OpenProblems.Resolved.WellFilteredPunctures
import TopologyByExample.Spaces.FinitePuncture
import TopologyByExample.Theorems.CompactExtraction

/-!
# Coherence and well-filteredness without injective convergent sequences

The closed-point construction supplies an infinite compact sequentially
discrete subspace. Finite puncturing then witnesses failure of well-filteredness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved

open FrontierMined CompactHausdorff

private theorem op7821_of_nonanticompact {X : Type} [TopologicalSpace X]
    [HereditarilySeparableSpace X] (hn : ¬ HasNontrivialConvergentSequence X)
    (ha : ¬ AnticompactSpace X) : Curated100Frontier7821 := by
  obtain ⟨Y, t, f, hf, hc, hi, hs⟩ := exists_sequentiallyDiscrete_compact ha hn
  have : HereditarilySeparableSpace Y :=
    (Homeomorph.hereditarilySeparableSpace_iff hf.toHomeomorph).mpr
      (HereditarilySeparableSpace.subtype _)
  obtain ⟨E, he, hw⟩ := Puncture.exists_not_wellFiltered (X := Y)
  exact ⟨Puncture E, inferInstance, Puncture.hereditarilySeparable,
    Puncture.sequentiallyDiscrete he, hw⟩

/-- The hereditary separability question can use absence of injective
convergent sequences in place of sequential discreteness. -/
public theorem op7985_iff_op7821 : Curated100Frontier7985 ↔ Curated100Frontier7821 := by
  constructor
  · rintro ⟨X, t, hs, hn, hw⟩
    exact op7821_of_nonanticompact hn fun _ ↦ hw wellFilteredSpace_of_anticompactSpace
  · rintro ⟨X, t, hs, hd, hw⟩
    exact ⟨X, t, hs, sequentiallyDiscrete_not_hasNontrivialConvergentSequence, hw⟩

/-- Failure of coherence gives another equivalent formulation. -/
public theorem op8182_iff_op7821 : Curated100Frontier8182 ↔ Curated100Frontier7821 := by
  constructor
  · rintro ⟨X, t, hs, hc, hn⟩
    exact op7821_of_nonanticompact hn fun _ ↦ hc coherentSpace_of_anticompactSpace
  · intro h
    obtain ⟨X, t, hs, hd, hc⟩ := op7970_iff_op7821.mpr h
    exact ⟨X, t, hs, hc, sequentiallyDiscrete_not_hasNontrivialConvergentSequence⟩

/-- The analogous question excluding βℕ. -/
public theorem op8159_iff_op7112 : Curated100Frontier8159 ↔ Curated100Frontier7112 := by
  constructor
  · rintro ⟨X, t, hb, hn, hw⟩
    exact op7214_iff_op7112.mp ⟨X, t, fun _ ↦ hw wellFilteredSpace_of_anticompactSpace, hb, hn⟩
  · intro h
    obtain ⟨X, t, hd, hb, hw⟩ := op7876_iff_op7112.mpr h
    exact ⟨X, t, hb, sequentiallyDiscrete_not_hasNontrivialConvergentSequence, hw⟩

end TopologyByExample.OpenProblems.Resolved
