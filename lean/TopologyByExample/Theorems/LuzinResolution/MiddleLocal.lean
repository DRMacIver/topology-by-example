/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.MiddleContraction
public import TopologyByExample.Theorems.LuzinResolution.Basis
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import Mathlib.Tactic.Linarith

/-!
# Local contractibility of the midpoint section

Basic boxes at ordinary points and centred windows at the chosen
midpoints are preserved by a small uniform rise.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Midpoint

open scoped unitInterval

variable {E : Set ℝ}

/-- Choose a time so short that every preceding squared time is
below the prescribed height. -/
private theorem short {r : ℝ} (hr : 0 < r) :
    ∃ δ : I, 0 < (δ : ℝ) ∧ ∀ s : I, s ≤ δ → (s : ℝ) ^ 2 < r := by
  let δ : I := ⟨min (r / 2) 1, (lt_min (half_pos hr) zero_lt_one).le, min_le_right _ _⟩
  refine ⟨δ, lt_min (half_pos hr) zero_lt_one, fun s hs ↦ ?_⟩
  have h : (s : ℝ) ≤ r / 2 := le_trans (show (s : ℝ) ≤ δ from hs) (min_le_left _ _)
  rw [sq]
  exact (mul_le_of_le_one_right s.property.1 s.property.2).trans_lt (h.trans_lt (half_lt_self hr))

/-- A box is stable while the new height floor is below its radius. -/
theorem box_trace (p : Space E) {ε : ℝ} (he : 0 < ε) :
    ContractibleSpace ((Subtype.val : Section E → Space E) ⁻¹' box p ε) := by
  obtain ⟨δ, hd, ht⟩ := short he
  apply contracts (box_contracts p he) δ hd
  rintro s hs q ⟨ht', hu, hv⟩
  refine ⟨by rw [(zero E).t_push]; exact ht', by rw [u_zero]; exact hu, ?_⟩
  rw [height, abs_lt]
  obtain ⟨h₁, h₂⟩ := abs_lt.mp hv
  constructor
  · linarith [le_max_left (v q) ((s : ℝ) ^ 2)]
  rw [sub_lt_iff_lt_add]
  exact max_lt (by linarith) (by linarith [ht s hs, nonneg_v p])

/-- A window centred at the midpoint is stable under vertical rise. -/
theorem window_trace (W : Window E) (hw : W.w = 0) :
    ContractibleSpace ((Subtype.val : Section E → Space E) ⁻¹' W.region) := by
  obtain ⟨δ, hd, ht⟩ := short (add_pos W.hb W.hb)
  apply contracts W.contracts δ hd
  rintro s hs q ⟨ht', hv, hz⟩
  refine ⟨by rw [(zero E).t_push]; exact ht', ?_, ?_⟩
  · rw [height]
    exact max_lt hv (by linarith [ht s hs])
  rw [hw, sub_zero] at hz ⊢
  exact (decreases s q W.x).trans_lt hz

/-- The midpoint section has a basis of open contractible sets. -/
theorem local_contractible (E : Set ℝ) : LocalHomotopy.LocalContractible (Section E) := by
  intro p U hu
  rw [nhds_subtype] at hu
  obtain ⟨V, hv, hs⟩ := mem_comap.mp hu
  have found (W : Set (Space E)) (ho : IsOpen W) (hp : p.val ∈ W) (hw : W ⊆ V)
      (hc : ContractibleSpace ((Subtype.val : Section E → Space E) ⁻¹' W)) :
      ∃ D ∈ 𝓝 p, IsOpen D ∧ D ⊆ U ∧ ContractibleSpace D :=
    ⟨_, (ho.preimage continuous_subtypeVal).mem_nhds hp, ho.preimage continuous_subtypeVal,
      (preimage_mono hw).trans hs, hc⟩
  by_cases h : ∃ x, Over p.val x
  · obtain ⟨x, hx⟩ := h
    obtain ⟨ε, he, hbox⟩ := hx.box hv
    let b := min (ε / 2) 1
    have hb : 0 < b := lt_min (half_pos he) zero_lt_one
    have hb' : b ≤ ε / 2 := min_le_left _ _
    have hρ : 0 < b / 2 := half_pos hb
    let W : Window E := ⟨x, 0, ε, b / 2, b, 0, hx.1 ▸ abs_t p.val, hρ, hb,
      min_le_right _ _, by simp, by simpa using he, by rw [abs_zero]; linarith⟩
    refine found _ W.isOpen ?_ ?_ (window_trace W rfl)
    · change |t p.val - x| < b / 2 ∧ v p.val < 2 * b ∧ |z x p.val - 0| < ε
      simp [hx.1, hx.2, p.property x hx, hρ, hb, he]
    rintro q ⟨ht, hv', hz⟩
    change |t q - x| < b / 2 at ht
    change v q < 2 * b at hv'
    rw [p.property x hx] at hbox
    exact hbox q (by linarith) (by linarith) hz
  obtain ⟨ε, he, hb⟩ := ordinary_box (not_exists.mp h) hv
  exact found _ (isOpen_box p.val ε) (mem_box p.val he)
    (fun q hq ↦ hb q hq.1 hq.2.1 hq.2.2) (box_trace p.val he)

end Midpoint

end TopologyByExample.LuzinResolution
