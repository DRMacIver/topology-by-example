/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Depth
public import TopologyByExample.Theorems.FixedPointCancellation.Move
import Mathlib.Tactic.Linarith

/-!
# Preparing angular grids one dimension at a time

The available small movements need only separate the complementary
skeletons. At each step we protect all existing disjoint pairs before
subdividing the newly treated dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Sweep.Grid

variable {m : ℕ} {P Q : Grid m}

open Cancellation

/-- Descend from dimensions above the ambient space to the vertices. -/
theorem descend {𝒢 : Set (Grid m)} (g : 𝒢.Nonempty) (r : Refinable 𝒢)
    (Q : Grid m) (H : E m ≃ₜ E m) {O : Set (E m)}
    (hw : ∀ (P : Grid m) (k : ℕ), k ≤ m → ∀ (H' : E m ≃ₜ E m) (a : ℝ), 0 < a →
      ∃ L : E m ≃ₜ E m, Inside L O ∧ (∀ y, dist (L y) y < a) ∧
        Disjoint ((H'.trans L) '' (base m '' P.skeleton k)) (base m '' Q.skeleton (m - k)))
    {ε : ℝ} (hε : 0 < ε) {k : ℕ} (hk : k ≤ m + 1) :
    ∃ P ∈ 𝒢, ∃ L : E m ≃ₜ E m, Inside L O ∧ (∀ y, dist (L y) y < ε) ∧
      P.Depth Q (H.trans L) k k := by
  induction hk using Nat.decreasingInduction generalizing ε with
  | self =>
    obtain ⟨P, hp⟩ := g
    exact ⟨P, hp, _, Inside.refl _, fun y ↦ (dist_self y).trans_lt hε, Depth.top _ _ _⟩
  | of_succ k hk ih =>
    obtain ⟨P, hp, L, hl, hd, ha⟩ := ih (half_pos hε)
    obtain ⟨δ, hδ, hu⟩ := P.stable Q (H.trans L)
    obtain ⟨M, hm, hd', hsep⟩ := hw P k (by omega) _ (min δ (ε / 2)) (lt_min hδ (half_pos hε))
    have ha' := ha.inherit (hu M (fun x ↦ (lt_min_iff.mp (hd' x)).1))
    obtain ⟨R, hr, hb⟩ := (ha'.lower (by omega) hsep).refine
      ((H.trans L).trans M).continuous hp r
    refine ⟨R, hr, _, hl.trans hm, fun y ↦ ?_, hb⟩
    rw [Homeomorph.trans_apply]
    exact (dist_triangle _ (L y) _).trans_lt
      (by linarith only [(lt_min_iff.mp (hd' (L y))).2, hd y])

end TopologyByExample.FixedPointIndex.Sweep.Grid
