/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Slide
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Removing a prescribed point from the image of the rectangle

Use a free coordinate, sliding away from the sign of the prescribed
point. A fixed finite number of small steps takes even the far end
strictly across the central hyperplane.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ} {O : Set (E m)} {B : Panel m}

theorem shrink (hb : B.dim < m) (w : E m)
    (ho : IsOpen O) (hs : B.target ×ˢ {w.2} ⊆ O) :
    ∃ u : E m ≃ₜ E m, Squeeze B O u ∧ ∀ z, z.1 ∈ B.target → u z ≠ w := by
  obtain ⟨i, hi⟩ : ∃ i, i ∉ B.axes := by
    by_contra! h
    have h' : B.axes = Finset.univ := Finset.eq_univ_of_forall h
    simp only [Panel.dim, h', Finset.card_univ, Fintype.card_fin, lt_self_iff_false] at hb
  obtain ⟨σ, hσ, hw⟩ : ∃ σ : ℝ, |σ| = 1 ∧ 0 ≤ σ * w.1 i := by
    rcases le_total 0 (w.1 i) with h | h
    · exact ⟨1, abs_one, by simpa⟩
    · exact ⟨-1, by simp, by simpa⟩
  obtain ⟨a, ha, u, hu, hstep⟩ := slide hi hσ ho hs
  have iter (n : ℕ) : ∃ v : E m ≃ₜ E m, Squeeze B O v ∧
      ∀ z, z.2 = w.2 → 0 ≤ σ * (v z).1 i → z.1 ∈ B.target →
        σ * (v z).1 i ≤ 1 / 4 - n * a := by
    induction n with
    | zero =>
      refine ⟨_, Squeeze.refl B O, fun z _ _ hz ↦ ?_⟩
      have h : |σ * z.1 i| ≤ 1 / 4 := by
        rw [abs_mul, hσ, one_mul]
        exact abs_le.mpr (mem_cube.mp hz.2 i)
      simpa using (abs_le.mp h).2
    | succ n ih =>
      obtain ⟨v, hv, hv'⟩ := ih
      refine ⟨v.trans u, hv.trans hu, fun z ht h hz ↦ ?_⟩
      rw [Homeomorph.trans_apply] at h ⊢
      have he := hstep (v z) ((hv.level z).trans ht) h (hv.target _ hz)
      have hl := hv' z ht (by linarith) hz
      push_cast
      linarith
  obtain ⟨n, hn⟩ := exists_nat_gt (1 / 4 / a)
  obtain ⟨v, hv, hv'⟩ := iter n
  refine ⟨v, hv, fun z hz e ↦ ?_⟩
  have h := hv' z ((hv.level z).symm.trans (congrArg Prod.snd e)) (by rwa [e]) hz
  rw [e] at h
  linarith [(div_lt_iff₀ ha).mp hn]

end TopologyByExample.FixedPointIndex.Sweep
