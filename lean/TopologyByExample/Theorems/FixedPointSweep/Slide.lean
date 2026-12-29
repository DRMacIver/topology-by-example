/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Squeeze
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-!
# A supported slide with uniform progress

Take the minimum of a cutoff and the distance to the nearer
supporting plane in the direction of travel. A sufficiently
small multiple of this field defines a homeomorphism. Until the
midplane is crossed each step travels a uniform positive distance.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ} {O : Set (E m)} {B : Panel m}

theorem slide {i : Fin m} (hi : i ∉ B.axes) {σ : ℝ} (hσ : |σ| = 1) {t : ℝ}
    (ho : IsOpen O) (hs : B.target ×ˢ {t} ⊆ O) :
    ∃ a : ℝ, 0 < a ∧ ∃ u : E m ≃ₜ E m, Squeeze B O u ∧
      ∀ z, z.2 = t → 0 ≤ σ * (u z).1 i → z.1 ∈ B.target →
        σ * (u z).1 i ≤ σ * z.1 i - a := by
  obtain ⟨f, hf, hr, hp, hz, hk⟩ :=
    supported (B.compact_target.prod isCompact_singleton) ho hs
  let g (z : E m) := min (f z) (max 0 (σ * z.1 i + 1 / 4))
  have hg : Continuous g := by unfold g; fun_prop
  have hgr : Rules univ g := hr.minimum ((Rules.const _ (0 : ℝ)).maximum
    (((Rules.identity _).fst.evaluate i |>.mul σ).plus (Rules.const _ (1 / 4))))
  let v : E m := (Pi.single i (-σ), 0)
  obtain ⟨c, hc, hc', u, hu⟩ :=
    small_addition (v := fun z ↦ g z • v) (hg.smul (continuous_const (y := v))) (hgr.scale v)
  have he (z) : u z = z + (c * g z) • v := by rw [hu, smul_smul]
  have hn (z) : 0 ≤ c * g z := mul_nonneg hc.le (le_min (hp _) (le_max_left _ _))
  have eq (z) : σ * (u z).1 i = σ * z.1 i - c * g z := by
    rw [he]
    change σ * (z.1 i + c * g z * (Pi.single i (-σ) : V m) i) = _
    rw [Pi.single_eq_same]
    rcases (abs_eq (by norm_num : (0 : ℝ) ≤ 1)).mp hσ with e | e <;> rw [e] <;> ring
  refine ⟨c * (1 / 4), by positivity, u, ⟨?_, ?_, ?_, ?_⟩, ?_⟩
  · exact ((Rules.identity _).plus ((hgr.mul c).scale v)).congr (fun z _ ↦ he z)
  · intro z
    rw [he]
    change z.2 + c * g z * 0 = _
    rw [mul_zero, add_zero]
  · intro z h
    have e : g z = 0 := by unfold g; rw [hz _ h, min_eq_left (le_max_left _ _)]
    rw [he, e, mul_zero, zero_smul, add_zero]
  · intro z h
    have h₁ : |σ * z.1 i| ≤ 1 / 4 := by
      rw [abs_mul, hσ, one_mul]
      exact abs_le.mpr (mem_cube.mp h.2 i)
    have h₂ : 0 ≤ σ * z.1 i + 1 / 4 := by linarith [(abs_le.mp h₁).1]
    rw [he]
    apply slide_target hi hσ h (hn z)
    have h₃ : g z ≤ σ * z.1 i + 1 / 4 :=
      (min_le_right _ _).trans (max_eq_right h₂).le
    exact (mul_le_mul_of_nonneg_left h₃ hc.le).trans (mul_le_of_le_one_left h₂ hc')
  · intro z ht h h'
    rw [eq] at h ⊢
    refine sub_le_sub_left (mul_le_mul_of_nonneg_left ?_ hc.le) _
    exact le_min ((by norm_num : (1 / 4 : ℝ) ≤ 1).trans (hk _ ⟨h', ht⟩))
      (le_max_of_le_right (by linarith [hn z]))

end TopologyByExample.FixedPointIndex.Sweep
