/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Boxes
public import TopologyByExample.Theorems.LuzinResolution.Spine
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A neighbourhood basis for contracting compact maps

Every point has a basis of open sets in which any map of a compact
domain meeting only countably many exceptional fibres contracts.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

variable {E : Set ℝ}

/-- The centres of our windows have their distinguished coordinate
strictly between the endpoints, even at a fibre endpoint. -/
private theorem choose_center {w ε : ℝ} (hw : |w| ≤ 1) (he : 0 < ε) :
    ∃ c : ℝ, |c| < 1 ∧ |c - w| < ε := by
  let δ := min (ε / 2) (1 / 2)
  have hd : 0 < δ := lt_min (half_pos he) (by norm_num)
  have hd' : δ ≤ 1 / 2 := min_le_right _ _
  have hl : δ < ε := (min_le_left _ _).trans_lt (half_lt_self he)
  refine ⟨(1 - δ) * w, ?_, ?_⟩
  · have h : 0 ≤ 1 - δ := by linarith
    rw [abs_mul, abs_of_nonneg h]
    exact (mul_le_of_le_one_right h hw).trans_lt (sub_lt_self _ hd)
  rw [show (1 - δ) * w - w = -(δ * w) by ring, abs_neg, abs_mul, abs_of_pos hd]
  exact (mul_le_of_le_one_right hd.le hw).trans_lt hl

/-- Near any point of an exceptional fibre use a narrow window. -/
theorem Over.window {p : Space E} {x : E} (hp : Over p x)
    {U : Set (Space E)} (hu : U ∈ 𝓝 p) :
    ∃ W : Window E, p ∈ W.region ∧ W.region ⊆ U := by
  obtain ⟨ε, he, hbox⟩ := hp.box hu
  obtain ⟨c, hc, hclose⟩ := choose_center (abs_z x p) he
  let b := min (ε / 2) 1
  have hb : 0 < b := lt_min (half_pos he) zero_lt_one
  have hb' : b ≤ ε / 2 := min_le_left _ _
  let ρ := min ε (b * (1 - |c|) / 2)
  have hρ : 0 < ρ := lt_min he (half_pos (mul_pos hb (sub_pos.mpr hc)))
  have hρ' : ρ ≤ b * (1 - |c|) / 2 := min_le_right _ _
  have hx : |(x : ℝ)| ≤ 1 := hp.1 ▸ abs_t p
  let W : Window E :=
    ⟨x, z x p, ε, ρ, b, c, hx, hρ, hb, min_le_right _ _, hc, hclose, by linarith⟩
  refine ⟨W, ?_, ?_⟩
  · change |t p - x| < ρ ∧ v p < 2 * b ∧ |z x p - z x p| < ε
    simpa [hp.1, hp.2] using And.intro hρ (And.intro (show 0 < 2 * b by positivity) he)
  rintro q ⟨ht, hv, hz⟩
  exact hbox q (ht.trans_le (min_le_left _ _))
    (hv.trans_le (show 2 * b ≤ ε by linarith)) hz

/-- Arbitrarily small open neighbourhoods have contractible
positive parts. -/
theorem neighbourhoods (p : Space E) {U : Set (Space E)} (hu : U ∈ 𝓝 p) :
    ∃ V ∈ 𝓝 p, IsOpen V ∧ V ⊆ U ∧ ContractibleSpace (above V) := by
  by_cases h : ∃ x, Over p x
  · obtain ⟨x, hx⟩ := h
    obtain ⟨W, hp, hs⟩ := hx.window hu
    exact ⟨_, W.isOpen.mem_nhds hp, W.isOpen, hs, W.contracts⟩
  obtain ⟨ε, he, hb⟩ := ordinary_box (not_exists.mp h) hu
  exact ⟨_, (isOpen_box p ε).mem_nhds (mem_box p he), isOpen_box p ε,
    fun q hq ↦ hb q hq.1 hq.2.1 hq.2.2, box_contracts p he⟩

end TopologyByExample.LuzinResolution
