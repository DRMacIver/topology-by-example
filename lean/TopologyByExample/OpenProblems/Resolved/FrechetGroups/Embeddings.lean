/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FrechetGroups.Metric
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.Spaces.DoubleArrow

/-!
# Metrization and embeddings under Malykhin's principle

The separable case of the metrization theorem rules out embedding the double arrow
in a Hausdorff Fréchet–Urysohn group.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.FrechetGroups

/-- A countable Raĭkov-complete Fréchet–Urysohn group is metrizable under Malykhin's
principle, even without using completeness. -/
public theorem op1120 (h : Malykhin) :
    ArhangelskiiTkachenkoGroups1.At361CountableRaikovCompleteFrechetGroupMetrizable := by
  intro G _ _ hc hr hF
  exact h G hc hr.1 hr.2.1 hF

/-- The separable case follows without the countable compactness hypothesis. -/
public theorem op663 (h : Malykhin) :
    ArhangelskiiTkachenkoGroups2.SeparableCountablyCompactFrechetUrysohnGroupMetrizable := by
  intro G _ _ _ _ _ _ _
  exact h.metrizable_of_separable

/-- A separable space embedding in a Hausdorff Fréchet–Urysohn group is metrizable. -/
public theorem Malykhin.metrizable_of_embedding (h : Malykhin)
    {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
    [FrechetUrysohnSpace G] {X : Type*} [TopologicalSpace X] [SeparableSpace X]
    {e : X → G} (he : IsEmbedding e) : MetrizableSpace X := by
  have : MetrizableSpace (range e) := h.metrizable_of_isSeparable (isSeparable_range he.continuous)
  exact he.toHomeomorph.isEmbedding.metrizableSpace

/-- The double arrow is a first-countable compact Hausdorff counterexample under
Malykhin's principle. -/
public theorem op656 (h : Malykhin) :
    ¬ ArhangelskiiTkachenkoGroups1.At471FirstCountableCompactEmbedsInFrechetGroup := by
  intro H
  obtain ⟨G, g, t, e, hg, ht, hf, he⟩ :=
    H DoubleArrow inferInstance inferInstance inferInstance
  exact DoubleArrow.not_metrizableSpace (h.metrizable_of_embedding he)

end TopologyByExample.OpenProblems.Resolved.FrechetGroups
