/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanObstruction
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.TinyBundle067
public import TopologyByExample.OpenProblems.Definitions

/-!
# Moore and weight adapters for compact trace obstructions

Convert pointed open developments to open covers, use stars to get a
countable local base, and apply the regular-host obstruction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.CompactTraceAdapter

open Set Cardinal Topology TopologicalSpace CompactTraceTests PsiPartitions

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

theorem moore (h : Develop.Moore X) : IsMooreSpace X := by
  obtain ⟨⟨hr, ht⟩, ⟨V, hv, hs⟩⟩ := h
  refine ⟨hr, inferInstance, fun n ↦ range (V n), fun n ↦ ⟨?_, ?_⟩, ?_⟩
  · rintro _ ⟨p, rfl⟩
    exact (hv n p).1
  · exact eq_univ_of_forall fun p ↦ ⟨_, mem_range_self p, (hv n p).2⟩
  intro p U hu hp
  obtain ⟨n, hn⟩ := hs p U (hu.mem_nhds hp)
  refine ⟨n, ?_⟩
  rintro q ⟨_, ⟨⟨x, rfl⟩, hx⟩, hq⟩
  exact hn x hx hq

theorem weight (h : WeightAtMostContinuum X) : topWeight X ≤ 𝔠 := by
  obtain ⟨B, hb, hc⟩ := h.out
  exact le_trans (b := #B) (csInf_le' ⟨B, hb, rfl⟩) hc

private theorem first (h : IsMooreSpace Y) : FirstCountableTopology Y := by
  obtain ⟨_, _, G, hg, hb⟩ := h
  refine ⟨fun y ↦ Filter.HasBasis.isCountablyGenerated
    (p := fun _ : ℕ ↦ True) (s := fun n ↦ starPoint y (G n)) ?_⟩
  refine ⟨fun U ↦ ⟨fun hu ↦ ?_, ?_⟩⟩
  · obtain ⟨V, hs, ho, hy⟩ := mem_nhds_iff.mp hu
    obtain ⟨n, hn⟩ := hb y V ho hy
    exact ⟨n, trivial, hn.trans hs⟩
  rintro ⟨n, _, hn⟩
  obtain ⟨V, hv, hy⟩ := mem_sUnion.mp ((hg n).2.symm ▸ mem_univ y)
  exact Filter.mem_of_superset (((hg n).1 _ hv).mem_nhds hy)
    fun _ hz ↦ hn ⟨_, ⟨hv, hy⟩, hz⟩

theorem no_embedding (h : CompactTests X) (hc : SmallLambdaLargeD) (e : X → Y)
    (hm : IsMooreSpace Y) (hs : SeparableSpace Y) : ¬ IsEmbedding e := by
  have := hm.1
  have := first hm
  exact h.no_embedding hc e

end TopologyByExample.OpenProblems.Resolved.CompactTraceAdapter
