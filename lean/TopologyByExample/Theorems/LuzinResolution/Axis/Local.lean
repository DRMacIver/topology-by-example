/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Axis.Cuts
import Mathlib.Topology.Connected.LocallyConnected
import Mathlib.Tactic.Linarith

/-!
# Recovering the sites from the axis

A point admits arbitrarily small connected neighbourhoods
precisely when its position is ordinary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Axis

open Midpoint

/-- Arbitrarily small connected neighbourhoods. -/
def Local {X : Type*} [TopologicalSpace X] (x : X) : Prop :=
  ∀ U ∈ 𝓝 x, ∃ V ∈ 𝓝 x, IsPreconnected V ∧ V ⊆ U

theorem Local.map {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {x : X} (h : Local x) (e : X ≃ₜ Y) : Local (e x) := by
  intro U hu
  obtain ⟨V, hv, hc, hs⟩ := h _ (e.continuous.continuousAt.preimage_mem_nhds hu)
  exact ⟨_, e.isOpenMap.image_mem_nhds hv, hc.image _ e.continuous.continuousOn,
    image_subset_iff.mpr hs⟩

variable {E : Set ℝ}

private theorem small (h : Thin E) (p : Points E) (hp : pos p ∉ E) : Local p := by
  intro U hu
  rw [nhds_subtype] at hu
  obtain ⟨W, hw, hs⟩ := mem_comap.mp hu
  obtain ⟨ε, he, hd⟩ := ordinary_line p.property hp hw
  let J := Ioo (pos p - ε) (pos p + ε)
  have hj : J ∈ 𝓝 (pos p) := Ioo_mem_nhds (sub_lt_self _ he) (lt_add_of_pos_right _ he)
  refine ⟨_, (continuous_pos E).continuousAt.preimage_mem_nhds hj, trace h isPreconnected_Ioo,
    fun q hq ↦ hs (hd q.val q.property ?_)⟩
  change pos p - ε < pos q ∧ pos q < pos p + ε at hq
  change |pos q - pos p| < ε
  rw [abs_lt]
  constructor <;> linarith

private theorem large (p : Points E) (hp : pos p ∈ E) (hi : pos p < 1) :
    ¬Local p := by
  let x : E := ⟨pos p, hp⟩
  let U := {q : Points E | z x q.val < 1}
  have hu : U ∈ 𝓝 p := by
    refine ((continuous_z x).comp continuous_subtypeVal).continuousAt.preimage_mem_nhds
      (Iio_mem_nhds ?_)
    change z x p.val < 1
    rw [p.property.1 x ⟨rfl, level p.property⟩]
    exact zero_lt_one
  intro hl
  obtain ⟨V, hv, hc, hs⟩ := hl U hu
  have hvp := mem_of_mem_nhds hv
  rw [nhds_subtype] at hv
  obtain ⟨W, hw, hs'⟩ := mem_comap.mp hv
  obtain ⟨q, hq, hwq, hq'⟩ := toward isPreconnected_Icc Subset.rfl p.property hw
    (right_mem_Icc.mpr (by norm_num)) hi.ne
  let r : Points E := ⟨q, hq⟩
  have hvr : r ∈ V := hs' hwq
  rw [uIoo_of_lt hi] at hq'
  have hr : pos p < pos r := hq'.1
  obtain ⟨a, ha, hd, hz⟩ := wave_near (pos p) 1 (by simp) (sub_pos.mpr hr)
  have ha' : a < pos r := by linarith [(abs_lt.mp hd).2]
  obtain ⟨s, hvs, he⟩ := (hc.image _ (continuous_pos E).continuousOn).Icc_subset
    (mem_image_of_mem _ hvp) (mem_image_of_mem _ hvr) ⟨ha.le, ha'.le⟩
  have hb : |a| ≤ 1 := he ▸ abs_t s.val
  have hu' : z x s.val < 1 := hs hvs
  rw [show s = atPos E a hb from injective_pos E he] at hu'
  change z x (onAxis E a hb) < 1 at hu'
  rw [wave_on] at hu'
  exact hu'.ne hz

/-- Exactly the sites are obstructions to local connectedness. -/
theorem local_iff (h : Thin E) (hu : Throughout E) (p : Points E) :
    Local p ↔ pos p ∉ E :=
  ⟨fun hl he ↦ large p he (hu.sub he).2 hl, small h p⟩

theorem uncountable (hu : Throughout E) : ¬ E.Countable := by
  intro hc
  exact hu.many _ Subset.rfl isOpen_Ioo (nonempty_Ioo.mpr (by norm_num))
    (hc.mono inter_subset_left)

theorem not_locally_connected (h : Thin E) (hu : Throughout E) :
    ¬LocallyConnectedSpace (Points E) := by
  intro hc
  obtain ⟨x, hx⟩ :=
    Set.ne_empty_iff_nonempty.mp (show E ≠ ∅ from fun he ↦
      uncountable hu (by rw [he]; exact countable_empty))
  exact (local_iff h hu (atPos E x (abs_le.mpr (Ioo_subset_Icc_self (hu.sub hx))))).mp
    (locallyConnectedSpace_iff_connected_subsets.mp hc _) hx

end Axis

end TopologyByExample.LuzinResolution
