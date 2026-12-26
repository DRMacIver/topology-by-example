/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Hoehn.Bridge
import Mathlib.Tactic.Linarith

/-!
# Interval parametrizations of successive stages

The reference path is the complete route on the blue arm, rescaled to
the unit interval. The path in the near-coincidence set supplies two
continuous changes of parameter, the first preserving the endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Hoehn

open OdSpace unitInterval

theorem Near.dist_le {ε : ℝ} {x y : T} (h : Near ε x y) (hε : 0 ≤ ε) : dist x y ≤ ε := by
  rcases h with rfl | ⟨d, r, s, hr, hs, rfl, rfl, h⟩
  · rwa [dist_self]
  change dist (leg d r).val (leg d s).val ≤ ε
  apply (dist_pi_le_iff hε).mpr
  intro j
  change dist ((leg d r).val j : ℝ) ((leg d s).val j : ℝ) ≤ ε
  rw [Real.dist_eq, leg_apply d j ⟨zero_le_one.trans hr.1, hr.2⟩,
    leg_apply d j ⟨zero_le_one.trans hs.1, hs.2⟩]
  split
  · rw [abs_le] at h ⊢
    constructor <;> linarith [h.1, h.2]
  · simpa using hε

/-- The full reference path at level `n`. -/
def raw (n : ℕ) : C(I, T) :=
  ⟨fun s ↦ track n blue (total n blue * s.val), by fun_prop⟩

theorem raw_rescale (n : ℕ) (u : I) (s : ℝ) (h : u.val = s / total n blue) :
    raw n u = track n blue s := by
  have hp : 0 < total n blue := by linarith [total_large n blue]
  change track _ _ (total n blue * u.val) = _
  rw [h, mul_div_cancel₀ _ hp.ne']

private theorem rescale_mem {n : ℕ} {s : ℝ} (h : s ∈ Icc 0 (total n blue)) :
    s / total n blue ∈ I := by
  have hp : 0 < total n blue := by linarith [total_large n blue]
  exact ⟨div_nonneg h.1 hp.le, (div_le_one hp).mpr h.2⟩

theorem raw_surjective (n : ℕ) : Surjective (raw n) := by
  intro x
  obtain ⟨s, hs, rfl⟩ := track_onto n blue x
  exact ⟨⟨_, rescale_mem hs⟩, raw_rescale _ _ _ rfl⟩

theorem raw_match (n : ℕ) :
    ∃ a b : C(I, I), a 0 = 0 ∧ a 1 = 1 ∧
      ∀ s, Near (tolerance n) (fold n (raw (n + 1) (a s))) (raw n (b s)) := by
  obtain ⟨p, hp⟩ := bridge_path n
  let a : C(I, I) := ⟨fun s ↦ ⟨_, rescale_mem (hp s).1⟩,
    ((continuous_fst.comp p.continuous).div_const _).subtype_mk _⟩
  let b : C(I, I) := ⟨fun s ↦ ⟨_, rescale_mem (time_mem n blue (hp s).2.1)⟩,
    (((continuous_time n blue).comp (continuous_snd.comp p.continuous)).div_const _).subtype_mk _⟩
  refine ⟨a, b, ?_, ?_, ?_⟩
  · apply Subtype.ext
    change (p 0).1 / total (n + 1) blue = 0
    simp
  · apply Subtype.ext
    change (p 1).1 / total (n + 1) blue = 1
    have h : 0 < total (n + 1) blue := by linarith [total_large (n + 1) blue]
    simp [h.ne']
  · intro s
    rw [raw_rescale _ _ (p s).1 rfl, raw_rescale _ _ (time n blue (p s).2) rfl,
      ← fold_leg n blue (hp s).2.1]
    exact (hp s).2.2

end TopologyByExample.Hoehn
