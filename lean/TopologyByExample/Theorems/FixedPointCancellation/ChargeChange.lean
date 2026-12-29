/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Regular
public import TopologyByExample.Theorems.FixedPointChart
public import TopologyByExample.Theorems.LefschetzComparison

/-!
# Preserving one fixed point contribution

Modify the formula on a ball through a segment of linear maps
with no nonzero fixed vectors. The contribution from the centre
is unchanged since the total Lefschetz number is unchanged and
every other fixed point retains its germ.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Metric Topology

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {X E : Type} [MetricSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E]
  {f g : C(X, X)} {e : E → X} {x : E} {A B : E →ₗ[ℝ] E}
variable [FiniteDimensional ℝ E] [TietzeExtension.{0, 0} E]

open Lefschetz

theorem charge_change (I : Index X) (he : IsOpenEmbedding e)
    (hf : ∀ y, ‖y‖ ≤ 1 → f (e y) = e (A y))
    (hl : ∀ t ∈ Icc (0 : ℝ) 1, ∀ y, blend A B t y = y → y = 0) :
    ∃ g : C(X, X), I.eval {e 0} f = I.eval {e 0} g ∧
      ∀ᶠ y in 𝓝 0, g (e y) = e (B y) := by
  let F : C(E, E) := ⟨A, A.continuous_of_finiteDimensional⟩
  let G : C(E, E) := ⟨fun y ↦ blend A B (cutoff y) y, by
    have ha := A.continuous_of_finiteDimensional
    have hb := B.continuous_of_finiteDimensional
    simp only [blend_apply]; fun_prop⟩
  have hb (y) (hy : ‖y‖ = 1) : G y = F y := by
    change blend A B (cutoff y) y = A y
    rw [cutoff_unit hy, blend_start]
  obtain ⟨g, hom, hg, hout⟩ := replace_in_ball he f F G hf hb
  refine ⟨g, ?_, ?_⟩
  · have hsame : I.eval {e 0}ᶜ f = I.eval {e 0}ᶜ g := by
      apply I.congr
      intro q hq
      by_cases h : q ∈ e '' closedBall 0 1
      · obtain ⟨y, hy, rfl⟩ := h
        have hne : y ≠ 0 := fun h ↦ hq (congrArg e h)
        have hy' := mem_closedBall_zero_iff.mp hy
        apply Or.inl
        rw [hf _ hy', hg _ hy']
        refine ⟨he.injective.ne (fun h ↦ hne (hl 0 (by simp) _ ?_)),
          he.injective.ne (fun h ↦ hne (hl _ (cutoff_mem y) _ h))⟩
        rwa [blend_start]
      · have hc := (isCompact_closedBall (0 : E) 1).image he.continuous
        apply Or.inr
        filter_upwards [hc.isClosed.isOpen_compl.eventually_mem h] with p hp
        exact (hout _ (fun h' ↦ hp (image_mono ball_subset_closedBall h'))).symm
    apply add_right_cancel (b := I.eval {e 0}ᶜ g)
    rw [← hsame, I.partition, hsame, I.partition, number_homotopic hom]
  · filter_upwards [closedBall_mem_nhds (0 : E)
      (show (0 : ℝ) < 1 / 2 by norm_num)] with y hy
    have h := mem_closedBall_zero_iff.mp hy
    rw [hg _ (h.trans (by norm_num))]
    change e (blend A B (cutoff y) y) = e (B y)
    rw [cutoff_small h, blend_finish]

end TopologyByExample.FixedPointIndex.Cancellation
