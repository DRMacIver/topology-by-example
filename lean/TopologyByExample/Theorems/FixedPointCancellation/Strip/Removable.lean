/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSupportedSpace

/-!
# Undoing coordinate changes after pair cancellation

A successful postcomposition transfers back along any change of
coordinates supported in the patch and fixing the chosen endpoints.
The other fixed germs need not be affine in the intermediate chart.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {X : Type} [MetricSpace X] {f g : X ≃ₜ X} {O : Set X} {x y : X}

/-- A supported postcomposition removes just these two points, leaving
the germs at the other fixed points unchanged. -/
def Removable (f : X ≃ₜ X) (O : Set X) (x y : X) : Prop :=
  ∃ F ∈ Isotopy.supportedIn O,
    (∀ z, F.map 1 (f z) = z ↔ f z = z ∧ z ≠ x ∧ z ≠ y) ∧
    ∀ z, f z = z → z ≠ x → z ≠ y → F.map 1 =ᶠ[𝓝 z] id

/-- A homeomorphism read in new coordinates. -/
def readIn (g f : X ≃ₜ X) : X ≃ₜ X := (g.symm.trans f).trans g

theorem readIn_apply (g f : X ≃ₜ X) (z : X) :
    readIn g f (g z) = g (f z) := by
  change g (f (g.symm (g z))) = _
  rw [g.symm_apply_apply]

theorem Removable.post {J : Isotopy X} (h : Removable (f.trans (J.map 1)) O x y)
    (hs : J ∈ Isotopy.supportedIn O) (hf : ∀ z, J.map 1 (f z) = z ↔ f z = z)
    (hg : ∀ z, f z = z → J.map 1 =ᶠ[𝓝 z] id) : Removable f O x y := by
  obtain ⟨F, hF, ha, hb⟩ := h
  refine ⟨J.trans F, Isotopy.trans_mem_supportedIn hs hF, fun z ↦ ?_, fun z hz hx hy ↦ ?_⟩
  · exact (ha z).trans (and_congr_left' (hf z))
  filter_upwards [hg z hz, hb z ((hf z).mpr hz) hx hy] with u hu hu'
  exact (congrArg (F.map 1) hu).trans hu'

theorem Removable.conjugate (h : Removable (readIn g f) O x y)
    (hs : ∀ z ∉ O, g z = z) (hx : g x = x) (hy : g y = y) : Removable f O x y := by
  obtain ⟨F, hF, ha, hb⟩ := h
  refine ⟨F.conjugate g.symm, fun t z hz ↦ ?_, fun z ↦ ?_, fun z hz hx' hy' ↦ ?_⟩
  · change g.symm (F.map t (g z)) = z
    have he : g z ∉ O := by rwa [hs _ hz]
    rw [hF t _ he, g.symm_apply_apply]
  · change g.symm (F.map 1 (g (f z))) = z ↔ _
    rw [g.symm_apply_eq, ← readIn_apply g f, ha, readIn_apply, g.injective.eq_iff]
    have ex : g z = x ↔ z = x := by rw [← hx, g.injective.eq_iff, hx]
    have ey : g z = y ↔ z = y := by rw [← hy, g.injective.eq_iff, hy]
    simp only [ne_eq, ex, ey]
  have h₁ : readIn g f (g z) = g z := by rw [readIn_apply, hz]
  have h₂ : g z ≠ x := fun h ↦ hx' (g.injective (h.trans hx.symm))
  have h₃ : g z ≠ y := fun h ↦ hy' (g.injective (h.trans hy.symm))
  filter_upwards [(g.continuous.tendsto z).eventually (hb _ h₁ h₂ h₃)] with u hu
  exact (congrArg g.symm hu).trans (g.symm_apply_apply u)

end TopologyByExample.FixedPointIndex.Cancellation
