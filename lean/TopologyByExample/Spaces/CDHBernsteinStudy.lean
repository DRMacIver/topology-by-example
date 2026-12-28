/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CDHBernsteinAnalytic
public import TopologyByExample.Spaces.CDHBernsteinBaire
public import TopologyByExample.Spaces.CDHBernsteinBalls
public import TopologyByExample.Spaces.CDHBernsteinConsequences
public import TopologyByExample.Spaces.CDHBernsteinInstances
public import TopologyByExample.Spaces.CDHBernsteinMenger
public import TopologyByExample.Theorems.GridProperties

/-!
# Bernstein subspaces of real Banach spaces

The ambient dimension governs connectedness. Rigidity and countable
dense homogeneity are realized by separate constructions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CDHBernstein

open Cardinal

variable {V : Type} [TopologicalSpace V] [PolishSpace V] [PerfectSpace V] {X : Set V}

/-- Every relatively open singleton would contradict the size of nonempty open sets. -/
theorem Bernstein.crowded (h : Bernstein X) : ¬HasIsolatedPoint X := by
  intro hi
  obtain ⟨x, hx⟩ := hi.exists_isOpen_singleton
  have hc := le_aleph0_iff_set_countable.mpr (countable_singleton x)
  rw [h.open_card hx (singleton_nonempty _)] at hc
  exact aleph0_lt_continuum.not_ge hc

/-- Each Bernstein color has at least two points in a nonempty ambient space. -/
theorem Bernstein.nontrivial [Nonempty V] (h : Bernstein X) : Nontrivial X := by
  have := h.uncountable
  infer_instance

end TopologyByExample.CDHBernstein
