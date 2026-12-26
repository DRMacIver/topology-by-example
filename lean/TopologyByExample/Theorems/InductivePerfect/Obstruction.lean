/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.InductivePerfect.Local
public import Mathlib.Topology.MetricSpace.Perfect

/-!
# The perfect obstruction to a closed restriction

Late changes to even digits show that the core has no isolated points.
Its closure is therefore an uncountable closed subset of Cantor space.
A point meeting the prescribed base off the countable skeleton provides
a contradiction to the height forced throughout this closure.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.MichaelMaps.Restriction

open scoped unitInterval OnePoint

variable {L : Set (Bits × Height)} {Y : Set I}

theorem Part.preperfect (h : Part L Y) (hb : Base Y) : Preperfect (core L) := by
  refine preperfect_iff_nhds.mpr fun x hx U hu ↦ ?_
  obtain ⟨N, hn⟩ := finite_even hx.2.1
  have ht : Tendsto (fun n : ℕ ↦ 2 * n) atTop atTop :=
    tendsto_atTop_mono (f := id) (by intro n; simp; omega) tendsto_id
  have h₁ := ((tendsto_turn x).comp ht).eventually hu
  have h₂ := ht.eventually (h.turn_avoids hb hx)
  obtain ⟨n, hu', ha, hi⟩ := (h₁.and (h₂.and (eventually_ge_atTop N))).exists
  refine ⟨turn x (2 * n), ⟨hu', turn_even hx.1 _, turn_finite hx.2.1 _, ha⟩, fun he ↦ ?_⟩
  exact hn n hi ((congrFun he (2 * n)).symm.trans (turn_self _ _))

theorem perfect_uncountable {X : Type} [TopologicalSpace X] [PolishSpace X] {C : Set X}
    (hp : Perfect C) (hn : C.Nonempty) : ¬C.Countable := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable X
  obtain ⟨f, hf, _, hi⟩ := hp.exists_nat_bool_injection hn
  intro hc
  have hm := (hc.mono hf).le_aleph0
  rw [Cardinal.mk_range_eq f hi] at hm
  exact Cardinal.aleph0_lt_continuum.not_ge (by simpa using hm)

/-- A closed relation cannot cover the base using only the allowed heights. -/
theorem Part.impossible (h : Part L Y) (hb : Base Y) : False := by
  have : PolishSpace Bits := {}
  have hu := perfect_uncountable (h.preperfect hb).perfect_closure (h.core_nonempty hb).closure
  obtain ⟨x, hx, hy, hd⟩ := hb.meets _ isClosed_closure hu
  have hp : x ∈ plane := closure_minimal (show core L ⊆ plane from
    fun _ h ↦ h.1) plane_closed hx
  have hv := closure_minimal (h.zero_forced hb) (isClosed_height h.closed _) hx
  exact hd (short_of_finite hp fun hf ↦ (at_height.mp (h.valid x hy _ hv)).2 ⟨hp, hf⟩)

end TopologyByExample.MichaelMaps.Restriction
