/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Boundary.Face

/-!
# Interchanging the two edges of a panel

Reflection across half the height preserves the disk and
interchanges the initial and final heights in each vertical
line. The graph description extends over both tails.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

namespace Boundary

open Crossing PanelContact Tent

variable {X : Type} {e : Space → X} {a b : ℝ} {l : ℝ → ℝ}

/-- The chart with the roles of the two edges exchanged. -/
def turn (e : Space → X) (l : ℝ → ℝ) (p : Space) : X :=
  e (p.1, p.2.1, l p.1 - p.2.2)

theorem turn_chart [MetricSpace X] (he : IsOpenEmbedding e) (hl : Continuous l) :
    IsOpenEmbedding (turn e l) := by
  let j (p : Space) : Space := (p.1, p.2.1, l p.1 - p.2.2)
  have hj : LeftInverse j j :=
    fun _ ↦ Prod.ext rfl (Prod.ext rfl (sub_sub_cancel _ _))
  have hc : Continuous j := by unfold j; fun_prop
  let J : Space ≃ₜ Space := ⟨⟨j, j, hj, hj⟩, hc, hc⟩
  exact he.comp J.isOpenEmbedding

theorem turn_bottom : edge (turn e l) a b 0 = edge e a b l := by
  unfold edge
  apply image_congr
  intro s _
  change e (s, 0, l s - 0) = _
  rw [sub_zero]

theorem turn_top : edge (turn e l) a b l = edge e a b 0 := by
  unfold edge
  apply image_congr
  intro s _
  change e (s, 0, l s - l s) = _
  rw [sub_self]
  rfl

theorem turn_loop : loop (turn e l) a b l = loop e a b l := by
  unfold loop
  rw [turn_bottom, turn_top, union_comm]

theorem turn_disk : disk (turn e l) a b l = disk e a b l := by
  have hs (s z : ℝ) (hz : z ∈ Icc (0 : ℝ) (l s)) : l s - z ∈ Icc (0 : ℝ) (l s) :=
    ⟨sub_nonneg.mpr hz.2, sub_le_self _ hz.1⟩
  apply Subset.antisymm
  · rintro _ ⟨s, ht, z, hz, rfl⟩
    exact ⟨s, ht, l s - z, hs s z hz, rfl⟩
  rintro _ ⟨s, ht, z, hz, rfl⟩
  refine ⟨s, ht, l s - z, hs s z hz, ?_⟩
  change e (s, 0, l s - (l s - z)) = _
  rw [sub_sub_cancel]

end Boundary

end TopologyByExample.FixedPointIndex.Cancellation.Three
