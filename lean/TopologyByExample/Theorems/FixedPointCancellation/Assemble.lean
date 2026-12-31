/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Move
import TopologyByExample.Theorems.FixedPointGermExtension
import Mathlib.Tactic.Linarith

/-!
# Installing finitely many local models

Whenever each model can be obtained by changing the target homeomorphism
in an arbitrarily small neighbourhood of the given image point, all the
changes can be made together with a uniform displacement bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {X : Type*} [MetricSpace X] [ProperSpace X] {O S : Set X}
  {H : X ≃ₜ X} {A : X → X → X} {ε : ℝ}

/-- Realize a prescribed germ at each of finitely many points. -/
theorem assemble (hs : S.Finite) (ho : IsOpen O) (hO : MapsTo H S O)
    (hfix : ∀ x ∈ S, A x x = H x)
    (hloc : ∀ x ∈ S, ∀ U ∈ 𝓝 (H x), ∃ g : X ≃ₜ X, (∀ y ∉ U, g y = y) ∧
      ∀ᶠ z in 𝓝 x, g (H z) = A x z)
    (hε : 0 < ε) :
    ∃ L : X ≃ₜ X, Inside L O ∧ (∀ y, dist (L y) y < ε) ∧
      ∀ x ∈ S, ∀ᶠ z in 𝓝 x, L (H z) = A x z := by
  induction S, hs using Set.Finite.induction_on generalizing O ε with
  | empty => exact ⟨_, Inside.refl _, fun y ↦ (dist_self y).trans_lt hε, by simp⟩
  | @insert x S hx hs ih =>
    have h₁ : MapsTo H S (O \ {H x}) := by
      intro y hy
      refine ⟨hO (mem_insert_of_mem x hy), fun he ↦ hx ?_⟩
      rwa [← H.injective (show H y = H x from he)]
    obtain ⟨L, hL, hd, he⟩ := ih (ho.sdiff isClosed_singleton) h₁
      (fun y hy ↦ hfix y (mem_insert_of_mem x hy))
      (fun y hy ↦ hloc y (mem_insert_of_mem x hy)) (half_pos hε)
    have h₂ : H x ∈ O \ H '' S := by
      refine ⟨hO (mem_insert _ _), ?_⟩
      rintro ⟨y, hy, he⟩
      exact hx ((H.injective he) ▸ hy)
    have hu := (ho.sdiff (hs.image H).isClosed).mem_nhds h₂
    obtain ⟨r, hr, hU⟩ := nhds_basis_closedBall.mem_iff.mp
      (inter_mem hu (ball_mem_nhds (H x) (by linarith : 0 < ε / 4)))
    obtain ⟨g, hg, hg'⟩ := hloc x (mem_insert _ _) _ (closedBall_mem_nhds _ hr)
    have hc : Inside g (O \ H '' S) :=
      ⟨_, hU.trans inter_subset_left, isCompact_closedBall _ _, hg⟩
    refine ⟨_, (hL.mono sdiff_subset).trans (hc.mono sdiff_subset), fun y ↦ ?_, ?_⟩
    · have hb : Inside g (ball (H x) (ε / 4)) :=
        ⟨_, hU.trans inter_subset_right, isCompact_closedBall _ _, hg⟩
      rw [Homeomorph.trans_apply]
      by_cases hy : L y ∈ ball (H x) (ε / 4)
      · have h := mem_ball.mp (hb.maps hy)
        linarith [mem_ball.mp hy, dist_triangle_right (g (L y)) (L y) (H x),
          dist_triangle (g (L y)) (L y) y, hd y]
      rw [hb.fix hy]
      exact (hd y).trans (half_lt_self hε)
    intro y hy
    rcases mem_insert_iff.mp hy with rfl | hy
    · have hs := hL.germ (show H y ∉ O \ {H y} from fun h ↦ h.2 rfl)
      filter_upwards [hg', H.continuous.continuousAt.eventually hs] with z hz hz'
      rw [Homeomorph.trans_apply, hz', hz]
    · have hs := hc.germ (show H y ∉ O \ H '' S from
        fun h ↦ h.2 (mem_image_of_mem H hy))
      have he' : L (H y) = H y :=
        (he y hy).self_of_nhds.trans (hfix y (mem_insert_of_mem _ hy))
      rw [← he'] at hs
      filter_upwards [he y hy, (L.continuous.comp H.continuous).continuousAt.eventually hs]
        with z hz hz'
      exact hz'.trans hz

/-- Replace a compactly supported map by specified compactly supported
models at finitely many points without changing their values. -/
theorem compact_models {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [ProperSpace E] {H : E ≃ₜ E} (hH : Inside H univ) {S O : Set E}
    (hs : S.Finite) (ho : IsOpen O) (hO : MapsTo H S O)
    {A : E → E → E} (hfix : ∀ x ∈ S, A x x = H x)
    (ha : ∀ x ∈ S, ∃ g : E ≃ₜ E, Inside g univ ∧ ∀ᶠ z in 𝓝 x, g z = A x z)
    (hε : 0 < ε) :
    ∃ L : E ≃ₜ E, Inside L O ∧ (∀ y, dist (L y) y < ε) ∧
      ∀ x ∈ S, ∀ᶠ z in 𝓝 x, L (H z) = A x z := by
  refine assemble hs ho hO hfix (fun x hx U hU ↦ ?_) hε
  obtain ⟨g, hg, hag⟩ := ha x hx
  have hf : (H.symm.trans g) (H x) = H x := by
    rw [Homeomorph.trans_apply, H.symm_apply_apply, hag.self_of_nhds, hfix x hx]
  obtain ⟨K, -, hk, ht⟩ := hH.symm.trans hg
  obtain ⟨l, hl, he⟩ := CanLocalize.of_compact hf hk ht U hU
  refine ⟨l, hl, ?_⟩
  filter_upwards [hag, he.comp_tendsto (H.continuous.tendsto x)] with z hz hz'
  change l (H z) = g (H.symm (H z)) at hz'
  rw [hz', H.symm_apply_apply, hz]

end TopologyByExample.FixedPointIndex.Cancellation
