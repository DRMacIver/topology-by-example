/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CDHBernsteinSubsets
public import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.Topology.Algebra.Module.PerfectSpace

/-!
# Bernstein subspaces in dimension greater than one

The closed complement of two proposed separating open sets is countable.
In the ambient normed space this is too small to disconnect.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CDHBernstein

open Cardinal

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V] [CompleteSpace V]
  [SeparableSpace V] [Nontrivial V] {X : Set V}

/-- A Bernstein color in dimension greater than one is connected. -/
theorem Bernstein.connected (h : Bernstein X) (hr : 1 < Module.rank ℝ V) : IsConnected X := by
  have : PerfectSpace V := perfectSpace_of_module ℝ V
  refine ⟨h.dense.nonempty, ?_⟩
  intro U W hu hw hs hx hy
  have hc : (U ∪ W)ᶜ.Countable :=
    h.compl.closed_countable (hu.union hw).isClosed_compl (compl_subset_compl.mpr hs)
  have hd := hc.isConnected_compl_of_one_lt_rank hr
  rw [compl_compl] at hd
  obtain ⟨z, _, hz⟩ := hd.2 U W hu hw Subset.rfl
    (hx.mono (inter_subset_inter_left _ hs)) (hy.mono (inter_subset_inter_left _ hs))
  obtain ⟨y, he, hm⟩ := h.dense.inter_open_nonempty _ (hu.inter hw) ⟨z, hz⟩
  exact ⟨y, hm, he⟩

/-- Even deletion of fewer than continuum many points does not disconnect
a Bernstein color in dimension greater than one. -/
theorem Bernstein.connected_delete (h : Bernstein X) (hr : 1 < Module.rank ℝ V)
    {D : Set X} (hd : #D < 𝔠) : IsConnected Dᶜ := by
  have hc := (h.remaining hd).connected hr
  obtain ⟨_, ⟨x, hx, rfl⟩⟩ := hc.1
  exact ⟨⟨x, hx⟩, IsInducing.subtypeVal.isPreconnected_image.mp hc.2⟩

end TopologyByExample.CDHBernstein
