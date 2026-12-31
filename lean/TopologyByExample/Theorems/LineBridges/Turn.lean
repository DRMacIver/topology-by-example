/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Straight

/-!
# Oriented charts on the line of bridges

The real coordinates on either side of the chart centre differ
from the ordinary line coordinates by translations. This holds
even when the two translations are different.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Pattern

variable {I : Type} (P : Pattern I)

/-- A chart centred at a real point or bridge, continued to the whole line. -/
def turn : P.Space → ℝ → P.Space :=
  Sum.elim (fun x t ↦ P.rows.base (x + t)) P.rows.cross

theorem turn_zero (x : P.Space) : P.turn x 0 = x := by
  rcases x with y | b
  · exact congrArg P.rows.base (add_zero y)
  exact P.rows.cross_zero b

theorem negative (x : P.Space) {t : ℝ} (ht : t < 0) :
    P.turn x t = P.rows.base (P.enter x + t) := by
  rcases x with y | b
  · rfl
  change P.rows.cross b t = P.rows.base (P.rows.mark b + t)
  rw [P.rows.left b ht, P.chart, P.mark]

theorem positive (x : P.Space) {t : ℝ} (ht : 0 < t) :
    P.turn x t = P.rows.base (P.leave x + t) := by
  rcases x with y | b
  · rfl
  change P.rows.cross b t = P.rows.base (P.rows.mark (step b) + t)
  rw [P.rows.right b ht, P.chart, P.mark]

theorem open_turn (x : P.Space) :
    ∃ S : Set ℝ, 0 ∈ S ∧ IsOpenEmbedding (P.turn x ∘ ((↑) : S → ℝ)) := by
  rcases x with y | b
  · exact ⟨univ, mem_univ _, P.rows.open_base.comp
      ((Homeomorph.addLeft y).isOpenEmbedding.comp isOpen_univ.isOpenEmbedding_subtypeVal)⟩
  obtain ⟨a, c, ha, hc, hi⟩ := P.rows.window b
  exact ⟨Ioo a c, ⟨ha, hc⟩, P.rows.window_open b hi⟩

end Pattern

end TopologyByExample.LineBridges
