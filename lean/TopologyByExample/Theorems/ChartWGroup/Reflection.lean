/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartWGroup.Rank
public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames

/-!
# Reflecting convergence to a closed cofinal set in W-spaces

A strategy at the proposed limit witnesses convergence using finite
histories. Closing an initial segment under their bounds suffices
to reflect convergence there. The upper and lower ranks allow a move
to be indexed by a pair of points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartWGroup

open Order

variable {L : Type*} [ConditionallyCompleteLinearOrder L] [TopologicalSpace L]
  [OrderTopology L] [NoMaxOrder L]
  (bound : ∀ S : Set L, S.Countable → BddAbove S)

include bound

/-- Suppose points in a W-space converge along their lower ranks.
If only countably many upper ranks, counted with multiplicity, lie
below any bound, convergence is already visible below each cut in
a closed cofinal set. -/
theorem reflect_limit {M Y : Type*} [TopologicalSpace Y] [w : WSpace Y]
    (lo hi : M → L) (small : ∀ c, {z | hi z < c}.Countable)
    (f : M → Y) (y : Y)
    (ht : ∀ U ∈ 𝓝 y, ∃ b, ∀ z, b ≤ lo z → f z ∈ U) :
    ∃ C : Set L, IsClosed C ∧ IsCofinal C ∧ ∀ c ∈ C, ∀ U ∈ 𝓝 y,
      ∃ b < c, ∀ z, b ≤ lo z → hi z < c → f z ∈ U := by
  obtain ⟨U, hu, hw⟩ := w.out y
  choose a ha using fun n (h : Fin n → M) ↦ ht _ (hu n (f ∘ h))
  obtain ⟨C, hc, hd, he⟩ := closed_cofinal_bounds bound hi small a
  refine ⟨C, hc, hd, fun c h V hv ↦ ?_⟩
  by_contra! hn
  let A := {z | hi z < c}
  let g := f ∘ (Subtype.val : A → M)
  have step (n : ℕ) (t : Fin n → A) :
      {z : A | g z ∈ U n (g ∘ t) ∧ g z ∉ V}.Nonempty := by
    have hb := he c h n (Subtype.val ∘ t) (fun i ↦ (t i).property)
    obtain ⟨z, hz, hz', hne⟩ := hn _ hb
    exact ⟨⟨z, hz'⟩, ha n (Subtype.val ∘ t) z hz, hne⟩
  obtain ⟨s, hs⟩ := WSpace.play _ step
  have hconv := hw (g ∘ s) (fun n ↦ (hs n).1)
  obtain ⟨n, hmem⟩ := (hconv.eventually (eventually_mem_set.mpr hv)).exists
  exact (hs n).2 hmem

end TopologyByExample.ChartWGroup
