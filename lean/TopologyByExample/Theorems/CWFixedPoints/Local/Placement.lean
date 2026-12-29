/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Local.Box
public import TopologyByExample.Theorems.CWFixedPoints.Local.Prescribe

/-!
# Placing either sign on a path

A small path with distinct endpoints supports both signs of fixed point
index. Use one of the two orientations of the separating coordinate and
extend it from the compact path image.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X : Type} [TopologicalSpace X] [T2Space X] [NormalSpace X]

local notation "V" => Fin m → ℝ

theorem place_path {e : V → X} (he : IsOpenEmbedding e)
    {a : V} {r : ℝ} (hr : 0 < r) (b : C(I, V)) (hb : range b ⊆ ball a r)
    (hne : b 0 ≠ b 1) {w : ℤ} (hw : w = 1 ∨ w = -1) :
    ∃ (M : IntervalModel X) (P : M.Placement m),
      M.weight = w ∧ (∀ t, M.path t = e (b t)) ∧ P.outer ⊆ e '' ball a (4 * r) := by
  obtain ⟨j, u, h₀, h₁, ht, hu⟩ := box_for_path hr b hb hne
  let d : C(V, ℝ) := ⟨fun x ↦ 1 / 2 - (w : ℝ) * u.symm x j, by fun_prop⟩
  have hends : (0 < d (b 0) ∧ d (b 1) < 1) ∨ (d (b 0) < 0 ∧ 1 < d (b 1)) := by
    rcases hw with rfl | rfl <;> norm_num [d, h₀, h₁]
  let M : IntervalModel X := ⟨⟨e ∘ b, he.continuous.comp b.continuous⟩, d.comp b, hends⟩
  obtain ⟨q, hq⟩ := inverse_on_compact he (isCompact_range b.continuous)
  have hc : M.Compatible (d.comp q) := by
    intro t
    change d (q (e (b t))) = d (b t)
    rw [hq _ (mem_range_self _)]
  have hi : M.locus ⊆ (e ∘ u) '' ball 0 1 := by
    rintro _ ⟨t, h, rfl⟩
    change d (b t) = (t : ℝ) at h
    refine ⟨u.symm (b t), mem_ball_zero_iff.mpr ?_, congrArg e (u.apply_symm_apply _)⟩
    rw [pi_norm_lt_iff zero_lt_one]
    intro i
    by_cases h' : i = j
    · subst i
      rw [Real.norm_eq_abs, abs_lt]
      rcases hw with rfl | rfl <;> norm_num [d] at h <;>
        constructor <;> linarith [t.property.1, t.property.2]
    exact ht _ _ h'
  have hm {x : X} (hx : x ∈ (e ∘ u) '' closedBall 0 1)
      {t : I} (he' : x = M.path t) : |u.symm (b t) j| ≤ 1 := by
    obtain ⟨v, hv, rfl⟩ := hx
    have hv' : u v = b t := he.injective he'
    rw [← hv', u.symm_apply_apply, ← Real.norm_eq_abs]
    exact (norm_le_pi_norm _ _).trans (mem_closedBall_zero_iff.mp hv)
  have hp : ∀ x ∈ (e ∘ u) '' closedBall 0 1, M.via (d.comp q) x = x → x ∈ M.locus := by
    intro x hx hx'
    rcases hc.cases hx' with h | ⟨h, -⟩ | ⟨h, -⟩
    · exact h
    · have := hm hx h
      norm_num [h₀] at this
    have := hm hx h
    norm_num [h₁] at this
  refine ⟨M, ⟨e ∘ u, he.comp u.isOpenEmbedding, d.comp q, hc, hi, hp⟩, ?_, fun _ ↦ rfl, ?_⟩
  · change (if d (b 0) < 0 then (-1 : ℤ) else 1) = w
    rcases hw with rfl | rfl <;> norm_num [d, h₀]
  exact fun _ ⟨x, hx, he'⟩ ↦ ⟨u x, hu (mem_image_of_mem _ hx), he'⟩

end TopologyByExample.FixedPointIndex
