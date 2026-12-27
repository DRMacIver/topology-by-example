/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinSeparable
public import TopologyByExample.Spaces.IncidentTwinCompact
public import TopologyByExample.Spaces.IncidentTwinNested
public import TopologyByExample.Spaces.IncidentTwinExamples
public import TopologyByExample.Spaces.IncidentTwinCellularity
public import TopologyByExample.Spaces.IncidentTwinCompression
public import TopologyByExample.Spaces.IncidentTwinExpansion

/-!
# Incidence spaces over isolated twin pairs

The graph controls continuous Urysohn separation and the
sequential order, while the set of old twin pairs controls
the existence of a coarser metric.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins.Graph

open Set Filter Topology TopologicalSpace Space UrysohnSeparators

variable (G : Graph)

theorem local_structure :
    IsClosedEmbedding (old (G := G)) ∧
    (∀ e i, IsOpen ({node (G := G) e i} : Set G.Space)) ∧
    ∀ a i, (𝓝 (old (G.anchor a i))).HasBasis (fun _ ↦ True) (G.tail a i) ∧
      ∀ n, IsClopen (G.tail a i n) :=
  ⟨G.old_embedding, G.node_open, fun a i ↦
    ⟨G.tail_basis a i, fun n ↦ ⟨G.tail_closed a i n, G.tail_open a i n⟩⟩⟩

theorem keys : Continuous G.key ∧ ∀ x y, x ≠ y → (G.key x = G.key y ↔
    ∃ (a : G.base.extra) (i j : Bool),
      x = old (G.anchor a i) ∧ y = old (G.anchor a j) ∧ i ≠ j) := by
  refine ⟨G.continuous_key, fun x y hn ↦ ⟨fun h ↦ G.anchors_of_eq h hn, ?_⟩⟩
  rintro ⟨_, _, _, rfl, rfl, _⟩
  rfl

theorem metrics (hs : G.base.Selective) :
    (SubmetrizableSpace G.Space ↔ G.base.extra.Countable) ∧
      (SeparableCompression G.Space ↔ G.base.extra.Countable) :=
  ⟨G.submetrizable_iff hs, G.compression_iff hs⟩

theorem sequence_criteria :
    (FirstCountableTopology G.Space ↔ IsClosed G.active) ∧
      (FrechetUrysohnSpace G.Space ↔ IsClosed G.active) :=
  ⟨G.first_iff, G.frechet_iff⟩

theorem not_nested (hs : G.base.Selective) (hf : G.Full)
    (ha : ¬G.base.extra.Countable) :
    ¬∃ B : Set (Set G.Space), Nested B ∧ IsTopologicalBasis B := by
  rintro ⟨B, hn, hb⟩
  exact G.no_strong hs hf ha (hn.strong hb)

end TopologyByExample.IncidentTwins.Graph
