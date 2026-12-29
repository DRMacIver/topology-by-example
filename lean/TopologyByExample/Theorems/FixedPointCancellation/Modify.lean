/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Lift
public import TopologyByExample.Theorems.FixedPointCancellation.Margin

/-!
# Applying two changes to a common chart

The first motion has support in the working region. The second
may have larger support but is uniformly small. The composite is
still the end of an isotopy and all its fixed points stay inside.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {X E : Type} [MetricSpace X] [CompactSpace X] [NormedAddCommGroup E]
  [NormedSpace ℝ E] [ProperSpace E] [TietzeExtension.{0, 0} E] {e : E → X}
  {D C : Set E} {H : E ≃ₜ E} {J : Isotopy X}

/-- A comparison supported in the working region, followed by a small
postcomposition, may be carried out in a common chart. -/
theorem Model.modify (a : Model D (J.map 1) e H) (hd : IsCompact D) (hc : IsCompact C) :
    ∃ ε > 0, ∀ K L : E ≃ₜ E, (∀ x ∉ D, K x = x) → (∀ x ∉ C, L x = x) →
      (∀ x, dist (L x) x < ε) →
      ∃ J' : Isotopy X, Model D (J'.map 1) e ((K.symm.trans H).trans L) := by
  obtain ⟨δ, hδ, hu⟩ := a.margin
  obtain ⟨ε, hε, hv⟩ := lift_margin a.chart hc hδ
  refine ⟨ε, hε, fun K L hk hl hdist ↦ ?_⟩
  have hK : Inside K D := ⟨D, Subset.refl _, hd, hk⟩
  have hL : Inside L univ := ⟨C, subset_univ _, hc, hl⟩
  obtain ⟨P, hp, hp'⟩ := hK.symm.global.lift a.chart
  obtain ⟨Q, hq, hq'⟩ := hL.lift a.chart
  have hfix := outside_lift hp hp' (boundary_fix K.symm (fun _ hx ↦ hK.symm.fix hx))
  have hsmall := hv L (Q.map 1) hl hdist hq hq'
  refine ⟨(P.trans J).trans Q, a.chart, (hK.symm.global.trans a.support).trans hL, ?_, ?_⟩
  · intro x hx
    by_contra h
    change Q.map 1 (J.map 1 (P.map 1 x)) = x at hx
    rw [hfix x h] at hx
    have h' := hsmall (J.map 1 x)
    rw [hx, dist_comm] at h'
    exact h'.not_ge (hu x h)
  intro z hz
  change e (L (H (K.symm z))) = Q.map 1 (J.map 1 (P.map 1 (e z)))
  rw [hp, ← a.agree (K.symm z) (hK.symm.maps hz), hq]

end TopologyByExample.FixedPointIndex.Cancellation
