/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
import TopologyByExample.OpenProblems.Resolved.SequentialPushout
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.HereditaryCovering
import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact
import TopologyByExample.Theorems.TinyBundle015
import TopologyByExample.Spaces.FinitePuncture

/-!
# Sequentially discrete spaces failing well-filteredness

In an infinite compact subspace choose a chain of infinite closed sets whose
total intersection is finite. Removing that intersection gives witnesses
failing well-filteredness with several possible extra requirements.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved

open FrontierMined

private theorem infinite_compact {X : Type} [TopologicalSpace X] (h : ¬ AnticompactSpace X) :
    ∃ K : Set X, CompactSpace K ∧ Infinite K := by
  by_contra! hn
  exact h ⟨fun K hk ↦ finite_coe_iff.mp (hn K (isCompact_iff_compactSpace.mp hk))⟩

/-- Well-filteredness and anticompactness give equivalent existence questions
in the presence of countable tightness and sequential discreteness. -/
public theorem op7997_iff_op7304 : Curated100Frontier7997 ↔ Curated100Frontier7304 := by
  constructor
  · rintro ⟨X, t, ht, hs, hw⟩
    exact ⟨X, t, ht, hs, fun _ ↦ hw wellFilteredSpace_of_anticompactSpace⟩
  · rintro ⟨X, t, ht, hs, hn⟩
    obtain ⟨K, hk, hi⟩ := infinite_compact hn
    have := SequentiallyDiscreteSpace.subtype K
    have := CountablyTightSpace.subtype K
    have : T1Space K := SequentiallyDiscreteSpace.t1Space
    obtain ⟨E, he, hw⟩ := Puncture.exists_not_wellFiltered (X := K)
    exact ⟨Puncture E, inferInstance, Puncture.countablyTight he,
      Puncture.sequentiallyDiscrete he, hw⟩

/-- The same reduction works when a copy of βℕ is forbidden. -/
public theorem op7876_iff_op7112 : Curated100Frontier7876 ↔ Curated100Frontier7112 := by
  constructor
  · rintro ⟨X, t, hs, hb, hw⟩
    exact ⟨X, t, hs, fun _ ↦ hw wellFilteredSpace_of_anticompactSpace, hb⟩
  · rintro ⟨X, t, hs, hn, hb⟩
    obtain ⟨K, hk, hi⟩ := infinite_compact hn
    have := SequentiallyDiscreteSpace.subtype K
    have : T1Space K := SequentiallyDiscreteSpace.t1Space
    obtain ⟨E, he, hw⟩ := Puncture.exists_not_wellFiltered (X := K)
    refine ⟨Puncture E, inferInstance, Puncture.sequentiallyDiscrete he, fun h ↦ hb ?_, hw⟩
    obtain ⟨f, hf⟩ := (Puncture.containsBetaNat he h).out
    exact ⟨⟨Subtype.val ∘ f, IsEmbedding.subtypeVal.comp hf⟩⟩

/-- In the hereditarily separable case, the earlier reduction of KC to
coherence gives another equivalent formulation. -/
public theorem op7970_iff_op7821 : Curated100Frontier7970 ↔ Curated100Frontier7821 := by
  rw [← Solutions.SequentialPushout.op8039_iff_op7970]
  constructor
  · rintro ⟨X, t, ht, hs, hk⟩
    have : T1Space X := SequentiallyDiscreteSpace.t1Space
    have hn : ¬ AnticompactSpace X := fun h ↦ hk
      ⟨fun K hc ↦ (h.finite_of_isCompact K hc).isClosed⟩
    obtain ⟨K, hc, hi⟩ := infinite_compact hn
    have := SequentiallyDiscreteSpace.subtype K
    have := HereditarilySeparableSpace.subtype K
    obtain ⟨E, he, hw⟩ := Puncture.exists_not_wellFiltered (X := K)
    exact ⟨Puncture E, inferInstance, Puncture.hereditarilySeparable,
      Puncture.sequentiallyDiscrete he, hw⟩
  · rintro ⟨X, t, ht, hs, hw⟩
    exact ⟨X, t, ht, hs, fun _ ↦ hw wellFilteredSpace_of_kcSpace⟩

end TopologyByExample.OpenProblems.Resolved
