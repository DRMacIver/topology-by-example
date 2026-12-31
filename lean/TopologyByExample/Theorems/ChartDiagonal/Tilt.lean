/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartDiagonal.Box
public import TopologyByExample.Theorems.ChartDiagonal.Distance
import Mathlib.Tactic.Linarith

/-!
# Choosing shear slopes

The shear slope can depend continuously on distance from the missing
point of the collapsed plane. Over a positive ray that distance depends
only on the horizontal coordinate. We retain freedom to translate by
an arbitrary continuous function of the same distance.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDiagonal

open NormalSurface

/-- Shear in the chart height, with zero translation on the new ray. -/
def tilt (f : Chart) (a : ℝ) (g : Point → ℝ) (L : C(Positive, ℝ)) (p : Point) :=
  if 0 < gap a p then g p + offset a L p * f.z p else 0

variable {f : Chart} {a : ℝ} {g : Point → ℝ} {L : C(Positive, ℝ)}

theorem tilt_ray (F : C(Positive, ℝ)) {u : ℝ} (hu : 0 ≤ u) :
    (tilt f a g L + offset a F) ⟨a, u⟩ = 0 := by
  have he : gap a ⟨a, u⟩ = 0 := (gap_ray hu).trans (dist_self _)
  rw [Pi.add_apply, offset_zero he, tilt, he, ite_eq_right (lt_irrefl _), add_zero]

/-- At the chosen slopes the tilted translations have the required
estimates in every annulus. -/
def Controls (f : Chart) (a : ℝ) (g : Point → ℝ) (L : C(Positive, ℝ)) : Prop :=
  ∀ F : C(Positive, ℝ), ∀ n : ℕ, ∀ x u v : ℝ, 0 ≤ u → u ≤ v →
    dist x a ≤ 2 * radius n → f.coord ⟨x, u⟩ ∈ box a n → f.coord ⟨x, v⟩ ∈ box a n →
    (n + 1 : ℝ) * (v - u) - radius n ≤
      (tilt f a g L + offset a F) ⟨x, v⟩ - (tilt f a g L + offset a F) ⟨x, u⟩

-- The point topology varies with the plan used to construct the surface.
set_option linter.concreteInstances false
variable [TopologicalSpace Point]

/-- The new translation differs continuously from the previous one
wherever the distance to the missing point is positive. -/
theorem tilt_change (hc : Continuous collapse) (hz : Continuous f.z)
    (F : C(Positive, ℝ)) :
    ContinuousOn ((tilt f a g L + offset a F) - g) {p | 0 < gap a p} := by
  have h := ((continuous_offset hc a L).mul hz.continuousOn).add (continuous_offset hc a F)
  apply h.congr
  intro p hp
  change 0 < gap a p at hp
  simp only [Pi.sub_apply, Pi.add_apply, Pi.mul_apply, tilt, ite_eq_left hp]
  linarith

theorem exists_controls
    (hf : IsEmbedding (f.coord ∘ (Subtype.val : f.domain → Point)))
    (hg : ∀ p ∈ f.domain, p.x ≠ a → SteepAt g p) :
    ∃ L : C(Positive, ℝ), Controls f a g L := by
  choose C hC using slope hf hg
  obtain ⟨L, hl⟩ := majorant C
  refine ⟨L, fun F n x u v hu huv hd h₁ h₂ ↦ ?_⟩
  let d : Positive := ⟨dist x a, (radius_pos n).trans_le h₁.1.2⟩
  have he (y : ℝ) (hy : 0 ≤ y) :
      (tilt f a g L + offset a F) ⟨x, y⟩ = g ⟨x, y⟩ + L d * f.z ⟨x, y⟩ + F d := by
    have he : gap a ⟨x, y⟩ = d.val := gap_ray hy
    rw [Pi.add_apply, tilt, offset_pos he, offset_pos he, he,
      ite_eq_left (show 0 < d.val from d.property)]
  rw [he v (hu.trans huv), he u hu]
  linarith [hC n (L d) (hl d n hd) x u v hu huv h₁ h₂]

end TopologyByExample.ChartDiagonal
