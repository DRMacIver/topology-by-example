/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Local
public import TopologyByExample.Theorems.FixedPointCancellation.Realize
public import TopologyByExample.Theorems.FixedPointCancellation.Lift

/-!
# Installing regular paths on a manifold

A precomposition supported in the chosen coordinate region does not
disturb the other affine germs. The image of the region stays inside
the chart, as required to continue cancelling pairs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {X E : Type} [MetricSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E]
  {f g : X → X} {e : E → X} {U S : Set E} {x : E} {A B : E →ₗ[ℝ] E}

omit [MetricSpace X] in
theorem Germ.congr (h : Germ f e x A) (he : ∀ᶠ y in 𝓝 x, g (e y) = f (e y)) :
    Germ g e x A := by
  filter_upwards [h, he] with y hy hy'
  exact hy'.trans hy

variable [FiniteDimensional ℝ E] [TietzeExtension.{0, 0} E] {J : Isotopy X}

/-- Carry out a regular change near a single fixed point, preserving the
other fixed germs and the mapped region. -/
theorem Connects.affine (hr : Connects A B) (a : FiniteAffine (J.map 1) e S)
    (hg : Germ (J.map 1) e x A) (ho : IsOpen U) (hx : x ∈ U)
    (hm : MapsTo (J.map 1) (e '' U) (range e)) :
    ∃ J' : Isotopy X, FiniteAffine (J'.map 1) e S ∧ Germ (J'.map 1) e x B ∧
      MapsTo (J'.map 1) (e '' U) (range e) ∧
      ∀ z ∈ S, z ≠ x → ∀ᶠ y in 𝓝 z, J'.map 1 (e y) = J.map 1 (e y) := by
  have : ProperSpace E := FiniteDimensional.proper ℝ E
  obtain ⟨K, hK, hfix, he⟩ := hr.installs.local_change a hg ho hx
  obtain ⟨F, hF, hF'⟩ := hK.global.lift a.chart
  let J' := F.trans J
  have hj (z) : J'.map 1 (e z) = J.map 1 (e (K z)) := congrArg (J.map 1) (hF z)
  have hg' : Germ (J'.map 1) e x B := by
    filter_upwards [he] with z hz
    exact (hj z).trans hz
  have hold (z) (hz : z ∈ S) (hn : z ≠ x) :
      ∀ᶠ y in 𝓝 z, J'.map 1 (e y) = J.map 1 (e y) := by
    have hz' : z ∉ U \ (S \ {x}) := fun h ↦ h.2 ⟨hz, hn⟩
    filter_upwards [hK.germ hz'] with y hy
    rw [hj, hy]
  refine ⟨J', ⟨a.chart, a.finite, fun y ↦ ?_, fun z hz ↦ ?_⟩, hg', ?_, hold⟩
  · rw [← a.fixed]
    by_cases hy : y ∈ range e
    · obtain ⟨z, rfl⟩ := hy
      rw [hj, hfix]
    change J.map 1 (F.map 1 y) = y ↔ _
    rw [hF' y hy]
  · by_cases hn : z = x
    · subst z
      exact ⟨B, hg'⟩
    obtain ⟨L, hL⟩ := a.affine z hz
    exact ⟨L, hL.congr (hold z hz hn)⟩
  rintro _ ⟨z, hz, rfl⟩
  rw [hj]
  exact hm (mem_image_of_mem _ ((hK.mono sdiff_subset).maps hz))

end TopologyByExample.FixedPointIndex.Cancellation
