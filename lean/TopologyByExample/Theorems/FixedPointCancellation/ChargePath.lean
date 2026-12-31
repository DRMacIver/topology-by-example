/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.ChargeChange
public import TopologyByExample.Theorems.FixedPointCancellation.Window

/-!
# Following the local charge along a polygonal path

A chain of linear segments can be followed by a sequence
of modifications inside successively smaller coordinate balls.
For this calculation only the two endpoint maps have prescribed
germs. The intermediate maps can be arbitrary continuous maps.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Metric Topology

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {X E : Type} [MetricSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E]
  {f g : C(X, X)} {e : E → X} {x : E} {A B : E →ₗ[ℝ] E}
variable [FiniteDimensional ℝ E] [TietzeExtension.{0, 0} E]

open Lefschetz

theorem Germ.charge_step (I : Index X) (he : IsOpenEmbedding e) (h : Germ f e x A)
    (hl : ∀ t ∈ Icc (0 : ℝ) 1, ∀ y, blend A B t y = y → y = 0) :
    ∃ g : C(X, X), I.eval {e x} f = I.eval {e x} g ∧ Germ g e x B := by
  obtain ⟨c, hc, ha, hw⟩ := h.window
  obtain ⟨g, hi, hg⟩ := charge_change I (he.comp c.isOpenEmbedding) hw hl
  exact ⟨g, by simpa only [comp_apply, hc] using hi, germ_of_window hc (ha B) hg⟩

theorem Germ.charge_path (I : Index X) (he : IsOpenEmbedding e) (h : Germ f e x A)
    (hr : Connects A B) :
    ∃ g : C(X, X), I.eval {e x} f = I.eval {e x} g ∧ Germ g e x B := by
  induction hr with
  | single hl => exact h.charge_step I he (fun t ht ↦ (hl t ht).fixed)
  | tail _ hl ih =>
    obtain ⟨g, hg, h'⟩ := ih
    obtain ⟨u, hu, hu'⟩ := h'.charge_step I he (fun t ht ↦ (hl t ht).fixed)
    exact ⟨u, hg.trans hu, hu'⟩

end TopologyByExample.FixedPointIndex.Cancellation
