/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AnnularExtension.Annulus
public import TopologyByExample.Theorems.AnnularExtension.Radial
import TopologyByExample.Theorems.AnnularExtension.Conjugate
import Mathlib.Tactic.Linarith

/-!
# A contraction on the image side of an annular chart

Conjugate the supported change of radius by the given chart and apply
a second radial contraction about the origin. Their regions of effect
overlap enough to contract every radius in the desired ball uniformly.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Metric

namespace TopologyByExample.FixedPointIndex.CollarFill

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {h : OpenPartialHomeomorph E E} {k : E ≃ₜ E}

/-- A homeomorphism which contracts the norm and acts on the collar via
a change of scale followed by a central contraction. -/
structure Shrink (h : OpenPartialHomeomorph E E) (k : E ≃ₜ E) : Prop where
  /-- Uniform contraction all the way to the outer edge of the working region. -/
  contract : ∀ x, ‖x‖ ≤ 91 / 10 → ‖k x‖ ≤ 9 / 10 * ‖x‖
  /-- Formula in the original coordinates on the fundamental shell. -/
  collar : ∀ x, 6 ≤ ‖x‖ → ‖x‖ < 9 → k (h x) = core (h ((2 / 3 : ℝ) • x))

theorem Shrink.zero (hk : Shrink h k) : k 0 = 0 := by
  have h₀ := hk.contract 0 (by norm_num)
  simpa using h₀

/-- The conjugated shell motion followed by the core motion contracts the outer annulus. -/
theorem contract_outer [ProperSpace E] (hh : Small h) {y : E}
    (hy : 19 / 10 ≤ ‖y‖) (hy' : ‖y‖ ≤ 91 / 10)
    (he : ∀ x ∈ h.source, k (h x) = h (shell x)) :
    ‖core (k y)‖ ≤ 9 / 10 * ‖y‖ := by
  obtain ⟨x, hx, hx', rfl⟩ := hh.covers hy hy'
  rw [he _ (hh.mem hx (by linarith))]
  have h₁ := hh.bounds hx (by linarith)
  have h₂ := hh.bounds (shell_gt hx) (by linarith [shell_le x])
  rcases le_total ‖x‖ (22 / 5) with hsmall | hlarge
  · rw [core_norm (by linarith [shell_le x])]
    linarith [shell_le x]
  · exact (core_le _).trans (by linarith [shell_sub hlarge hx'.le])

/-- Construct the contracting homeomorphism used to nest the annular images. -/
theorem Small.exists_shrink [ProperSpace E] (hh : Small h) :
    ∃ k : E ≃ₜ E, Shrink h k := by
  let A : Set E := band 2 (49 / 5)
  have ha (x : E) (hx : x ∈ A) : 1 < ‖x‖ ∧ ‖x‖ < 10 :=
    ⟨by linarith [hx.1], by linarith [hx.2]⟩
  have hs : A ⊆ h.source := fun x hx ↦ hh.mem (ha x hx).1 (ha x hx).2
  have hf (x : E) (hx : x ∉ A) : shell x = x := by
    apply shell_fixed
    by_cases hl : ‖x‖ ≤ 2
    · exact Or.inl hl
    · exact Or.inr (le_of_not_ge fun hu ↦ hx ⟨(not_le.mp hl).le, hu⟩)
  obtain ⟨g, hg, hi⟩ := exists_conjugate (compact_band _ _) hs hf
  refine ⟨g.trans core, ?_, ?_⟩
  · intro y hy
    change ‖core (g y)‖ ≤ _
    rcases le_total (19 / 10) ‖y‖ with hl | hl
    · exact contract_outer hh hl hy hg
    have hn : y ∉ h '' A := by
      rintro ⟨x, hx, rfl⟩
      linarith [(hh.bounds (ha x hx).1 (ha x hx).2).1, hx.1]
    rw [hi y hn, core_norm (by linarith)]
    linarith [norm_nonneg y]
  · intro x hx hx'
    change core (g (h x)) = _
    rw [hg _ (hh.mem (by linarith) (by linarith)), shell_smul hx (by linarith)]

end TopologyByExample.FixedPointIndex.CollarFill
