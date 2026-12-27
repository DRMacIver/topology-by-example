/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinBinary

/-!
# The number of anchor pairs and metric injections

The key records all the vertices. Countably many additional tests
suffice exactly when the old subspace admits a coarser metric.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins.Graph

open Set Topology TopologicalSpace Space

variable (G : Graph)

theorem compression (h : G.base.extra.Countable) : SeparableCompression G.Space := by
  have := h.to_subtype
  exact SeparableCompression.of_injection G.continuous_test G.test_injective

theorem submetrizable (h : G.base.extra.Countable) : SubmetrizableSpace G.Space := by
  constructor
  obtain ⟨t, ht, hm, -⟩ := (G.compression h).exists_topology
  exact ⟨t, ht, hm⟩

private theorem pull {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : Continuous f) (hi : Function.Injective f)
    (h : SubmetrizableSpace Y) : SubmetrizableSpace X := by
  obtain ⟨⟨t, ht, hm⟩⟩ := h
  have hg := (continuous_iff_le_induced.mp hf).trans (induced_mono ht)
  constructor
  refine ⟨induced f t, hg, ?_⟩
  let _ : TopologicalSpace Y := t
  let _ : TopologicalSpace X := induced f t
  have he : IsEmbedding f := ⟨⟨rfl⟩, hi⟩
  exact he.metrizableSpace

theorem restrict_metric (h : SubmetrizableSpace G.Space) :
    SubmetrizableSpace G.base.Space := pull G.continuous_old (fun _ _ h ↦ old.inj h) h

theorem submetrizable_iff (hs : G.base.Selective) :
    SubmetrizableSpace G.Space ↔ G.base.extra.Countable :=
  ⟨fun h ↦ (G.base.submetrizable_iff hs).mp (G.restrict_metric h), G.submetrizable⟩

theorem compression_iff (hs : G.base.Selective) :
    SeparableCompression G.Space ↔ G.base.extra.Countable := by
  refine ⟨fun h ↦ (G.submetrizable_iff hs).mp ?_, G.compression⟩
  constructor
  obtain ⟨t, ht, hm, -⟩ := h.exists_topology
  exact ⟨t, ht, hm⟩

end TopologyByExample.IncidentTwins.Graph
