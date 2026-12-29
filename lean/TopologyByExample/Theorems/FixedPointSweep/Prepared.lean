/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Local
import Mathlib.Tactic.Linarith

/-!
# The cylinder motion for prepared grids

Choose a route avoiding the middle pairs and a sufficiently small
positive width. Every fixed point after precomposition is then in a
neighbourhood with finitely many affine rules.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ} {δ : ℝ} {P Q : Tiling m} {R S : Route m δ}
  {A B C D : Panel m} {x y : V m} {z w : E m}
variable {H : E m ≃ₜ E m} {F : Cuts} {a : ℝ}

theorem motion_prepared (hm : 0 < m) (hd : 0 < δ) (hδ : δ < 1 / 1000)
    (hp : P.Fine δ) (hq : (F.tiling m).Fine δ)
    (h : P.grid.Prepared (F.tiling m).grid H) (ha : 0 < a) (hs : Narrow H δ a) :
    ∃ K : E m ≃ₜ E m, (∀ x ∉ cylinder m, K x = x) ∧
      ∀ w ∈ cylinder m, (K.symm.trans H) w = w → LocalRules (K.symm.trans H) w := by
  obtain ⟨R, hr, hv⟩ := position_middle h hm hd
  obtain ⟨t, ht, hready⟩ := choose_width ha H.continuous h hr hv
  obtain ⟨J⟩ := R.launch
  let Q := F.tiling m
  let K := J.motion P Q t
  refine ⟨K, J.motion_out P Q t, fun w hw he ↦ ?_⟩
  let z := K.symm w
  have hmz : J.motion P Q t z = w := K.apply_symm_apply w
  have hz : z ∈ cylinder m := (J.motion_mem P Q t z).mp (hmz.symm ▸ hw)
  have h₀ : H z = w := he
  obtain ⟨hx, hy, hphase⟩ := J.match_phase hd hδ hp hq hs ht hz (h₀.trans hmz.symm)
  rw [hmz] at hy
  have haff := J.match_affine hready hx hy hphase h₀ hmz
  have hw' : 0 < phase t w.2 := hphase.1
  have hback : ‖back R Q t w‖ < 1 / 4 := by
    rw [J.back_eq P hw'.le]
    exact (extend_tiny hd hδ hp t hx.1).trans (by norm_num)
  exact (J.inverse_local hw' hy hback P).after_affine K.symm.continuous haff

end TopologyByExample.FixedPointIndex.Sweep
