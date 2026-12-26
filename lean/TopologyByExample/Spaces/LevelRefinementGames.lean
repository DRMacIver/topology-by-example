/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LevelRefinementCompact
public import TopologyByExample.Theorems.CoverPairs
import TopologyByExample.ForbiddenTriples.Games
import Mathlib.Topology.Compactification.StoneCech

/-!
# Selection principles for ideal refinements

A splitting level function on a compact Hausdorff space gives Markov
k-Menger. For βℕ any refinement by these deletions still maps onto a
nontrivial real interval, which obstructs the Rothberger property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LevelRefinement

open CoverGames

/-- Splitting gives anticompactness, so the Markov strategy for finite tests suffices. -/
theorem markov {Y : Type} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    {h : Y → ℕ} (hs : Splits h) : Wins .compact .fin .current (Space h) := by
  have := anticompact hs
  have := sigmaRelative (h := h)
  exact markovK_of_anticompact_relative

namespace Beta

variable {h : Ultrafilter ℕ → ℕ}

/-- The range of a continuous real function on any of the refinements covers an interval. -/
theorem interval :
    ∃ f : Space h → ℝ, Continuous f ∧ Icc 0 5 ⊆ range f := by
  let J := Icc (0 : ℝ) 5
  have : Nonempty J := ⟨⟨0, le_rfl, by norm_num⟩⟩
  let g := denseSeq J
  let G := Ultrafilter.extend g
  have hc : Continuous G := continuous_ultrafilter_extend g
  have hd : range g ⊆ range G := by
    rintro _ ⟨n, rfl⟩
    exact ⟨pure n, ultrafilter_extend_pure g n⟩
  have he : Surjective G := fun t ↦
    closure_minimal hd (isCompact_range hc).isClosed (denseRange_denseSeq J t)
  refine ⟨fun p ↦ (G p.val).val, continuous_subtypeVal.comp (hc.comp continuous_val), ?_⟩
  intro x hx
  obtain ⟨p, hp⟩ := he ⟨x, hx⟩
  exact ⟨⟨p⟩, congrArg Subtype.val hp⟩

/-- The interval image prevents Rothberger selection. -/
theorem not_rothberger : ¬Wins .point .one .sequence (Space h) := by
  obtain ⟨_, hc, hr⟩ := interval (h := h)
  exact not_rothberger_of_interval hc hr

/-- For splitting levels the interval image also rules out k-Rothberger selection. -/
theorem not_kRothberger (hs : Splits h) : ¬Wins .compact .one .sequence (Space h) :=
  fun hwin ↦ ForbiddenTriples.k13_3 _ (anticompact hs) hwin
    fun hu ↦ ForbiddenTriples.k13_4 _ hu not_rothberger

end Beta

end TopologyByExample.LevelRefinement
