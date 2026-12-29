/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Route

/-!
# Concatenate two corrected connections

The ambient changes preserve and are supported in disjoint open slabs.
Their composite obeys the same displacement bound as either change.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {S T D E K L P Q U V O : Set Pt} {a b x y : Pt} {h r t : ℝ} {i j k : Axis}

namespace Ramp

variable {u v w : ℝ}

variable {β : ℝ} {B : Set Pt} {J : Pt ≃ₜ Pt} {p q d : Shift}

open Sweep

variable {l : ℝ}

variable {γ η : ℝ → Shift} {f g : Pt ≃ₜ Pt}

theorem Route.trans (h : Route K B O β u v p q γ f) (h' : Route K B O β v w q d η g) :
    Route K B O β u w p d (fun t ↦ γ t + η t - q) (f.trans g) := by
  have hl (t) (ht : t ≤ v) : γ t + η t - q = γ t := by
    rw [h'.left t ht, add_sub_cancel_right]
  have hr (t) (ht : v ≤ t) : γ t + η t - q = η t := by
    rw [h.right t ht, add_comm, add_sub_cancel_right]
  refine ⟨h.order.trans h'.order, (h.continuous.add h'.continuous).sub continuous_const,
    (h.rules.plus h'.rules).sub (.const _ _), ?_,
    fun t ht ↦ (hl t (ht.trans h.order)).trans (h.left t ht),
    fun t ht ↦ (hr t (h'.order.trans ht)).trans (h'.right t ht), ?_, ?_, ?_⟩
  · intro t
    rcases le_total t v with ht | ht
    · exact (hl t ht).symm ▸ h.bounded t
    exact (hr t ht).symm ▸ h'.bounded t
  · refine (h.adjusts.mono (U := slab O u w) ?_).trans (h'.adjusts.mono ?_)
    · exact fun _ hx ↦ ⟨hx.1, hx.2.1, hx.2.2.trans_le h'.order⟩
    exact fun _ hx ↦ ⟨hx.1, h.order.trans_lt hx.2.1, hx.2.2⟩
  · intro x
    rw [Homeomorph.trans_apply]
    rcases le_total (x 0) v with ht | ht
    · rw [h'.left_apply h.adjusts _ ht]
      exact h.small x
    rw [h.right_apply x ht]
    exact h'.small x
  intro t ht hk
  rw [Homeomorph.trans_apply]
  rcases le_total t v with ht' | ht'
  · rw [hl _ ht', h'.left_apply h.adjusts _ ht']
    exact h.avoids _ ⟨ht.1, ht'⟩ hk
  rw [hr _ ht', h.right_apply _ ht']
  exact h'.avoids _ ⟨ht', ht.2⟩ hk

theorem Link.trans (h : Link K B O β u v p q) (h' : Link K B O β v w q d) :
    Link K B O β u w p d := by
  obtain ⟨_, _, ha⟩ := h
  obtain ⟨_, _, hb⟩ := h'
  exact ⟨_, _, ha.trans hb⟩

end Ramp

end TopologyByExample.FixedPointIndex.Cubical
