/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Nudge
public import Mathlib.Topology.Constructions.SumProd

/-!
# Translating the sweep in the working region

Every sufficiently small translation of the output is obtained by
a second sweep with the same endpoint bounds and support. Only the
coordinates of the output inside the working cube matter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

namespace Route

variable {m : ℕ} {δ : ℝ} (R : Route m δ)

theorem shift_route :
    ∀ᶠ v : V m in 𝓝 0, ∃ S : Route m δ, ∀ z, (S.e z).1 = shift v (R.e z).1 := by
  have hs : ∀ᶠ v : V m in 𝓝 0, ‖v‖ < 1 / 16 :=
    continuousAt_id.norm.eventually (gt_mem_nhds (by simp))
  filter_upwards [hs, R.shift_bounds] with v hv h
  obtain ⟨b, hb⟩ := tent_homeo (show (0 : ℝ) < 1 / 8 by norm_num)
    (show ‖v‖ ≤ 1 / 8 / 2 by linarith) (3 / 8)
  let e := R.e.trans (b.prodCongr (Homeomorph.refl ℝ))
  have he (z : E m) : (e z).1 = shift v (R.e z).1 := hb _
  have hl (z : E m) : (e z).2 = z.2 := R.level z
  refine ⟨⟨e, hl, ?_, ?_, ?_, ?_, ?_⟩, he⟩
  · have hr := ((shift_rules v).after R.rules.fst).pair (Rules.identity univ).snd
    exact hr.congr fun z _ ↦ Prod.ext (he z) (hl z)
  · intro z hz
    apply Prod.ext _ (hl z)
    rw [he, R.outside z hz, shift_out _ hz]
  · obtain ⟨a, ha, h₀, h₁⟩ := R.ends
    exact ⟨a, ha, fun x t ht ↦ by rw [he, he, h₀ x t ht],
      fun x t ht ↦ by rw [he, he, h₁ x t ht]⟩
  · intro x
    rw [he]
    exact h.1 x
  · intro x hx
    rw [he]
    exact h.2 x hx

end Route

end TopologyByExample.FixedPointIndex.Sweep
