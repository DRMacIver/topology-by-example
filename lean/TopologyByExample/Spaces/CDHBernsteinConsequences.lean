/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CDHBernsteinConnected
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CutPoints
import Mathlib.Topology.Algebra.Module.PerfectSpace

/-!
# Cut points and dispersion in higher-dimensional Bernstein colors

A countable deletion leaves a connected set. The remaining set still
has continuum many points, so cannot be totally disconnected.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CDHBernstein

open Cardinal

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V] [CompleteSpace V]
  [SeparableSpace V] [Nontrivial V] {X : Set V}

theorem Bernstein.no_cut (h : Bernstein X) (hr : 1 < Module.rank ℝ V) :
    ¬HasCutPoint X := by
  intro hc
  obtain ⟨x, hx⟩ := hc.exists_point
  exact hx (h.connected_delete hr
    ((le_aleph0_iff_set_countable.mpr (countable_singleton x)).trans_lt
      aleph0_lt_continuum)).2

theorem Bernstein.no_dispersion (h : Bernstein X) (hr : 1 < Module.rank ℝ V) :
    ¬HasCountableDispersionSet X := by
  intro hd
  obtain ⟨D, hc, ht⟩ := hd.exists_set
  have hm := (le_aleph0_iff_set_countable.mpr hc).trans_lt aleph0_lt_continuum
  have hs := ht _ Subset.rfl (h.connected_delete hr hm).2
  have : PerfectSpace V := perfectSpace_of_module ℝ V
  have := h.uncountable
  exact not_countable_univ (α := X) (by simpa using hc.union hs.countable)

end TopologyByExample.CDHBernstein
