/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Normalize
public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Removable

/-!
# Postcomposition and the remaining fixed points

A supported cancellation preserves both the affine germs at all other
fixed points and the inclusion of the working region in the chart.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

open Lefschetz

variable {n : ℕ} {X : Type} [MetricSpace X] {J : Isotopy X}
  {e : D n → X} {U S : Set (D n)} {x y : D n}

theorem Removable.erase (h : Removable (J.map 1) (range e) (e x) (e y))
    (a : FiniteAffine (J.map 1) e S) (hm : MapsTo (J.map 1) (e '' U) (range e)) :
    ∃ J' : Isotopy X, FiniteAffine (J'.map 1) e (S \ {x, y}) ∧
      MapsTo (J'.map 1) (e '' U) (range e) := by
  obtain ⟨F, hF, hf, hg⟩ := h
  refine ⟨J.trans F, ⟨a.chart, a.finite.sdiff, fun z ↦ ?_, fun p hp ↦ ?_⟩,
    (Isotopy.mapsTo_supportedIn hF 1).comp hm⟩
  · change F.map 1 (J.map 1 z) = z ↔ _
    rw [hf, a.fixed]
    constructor
    · rintro ⟨⟨p, hp, rfl⟩, hx, hy⟩
      exact ⟨p, ⟨hp, fun h ↦ Or.elim h (fun h' ↦ hx (congrArg e h'))
        (fun h' ↦ hy (congrArg e h'))⟩, rfl⟩
    rintro ⟨p, hp, rfl⟩
    exact ⟨mem_image_of_mem e hp.1, fun h ↦ hp.2 (.inl (a.chart.injective h)),
      fun h ↦ hp.2 (.inr (a.chart.injective h))⟩
  obtain ⟨A, hA⟩ := a.affine p hp.1
  have hfix := (a.at_chart p).mpr hp.1
  have ht : Tendsto (J.map 1 ∘ e) (𝓝 p) (𝓝 (e p)) := by
    simpa only [Function.comp_apply, hfix] using
      ((J.map 1).continuous.comp a.chart.continuous).tendsto p
  exact ⟨A, hA.congr (ht.eventually (hg (e p) hfix
    (fun h ↦ hp.2 (.inl (a.chart.injective h))) (fun h ↦ hp.2 (.inr (a.chart.injective h)))))⟩

/-- Geometric cancellation on a strip with prescribed endpoint models. -/
def StripRemoval (X : Type) [MetricSpace X] (n : ℕ) : Prop :=
  ∀ (f : X ≃ₜ X) (e : ChartStrip.Space n → X) (F : Set (ChartStrip.Space n)),
    Ready f e F → Removable f (range e) (e (0, 0, 0)) (e (1, 0, 0))

theorem StripRemoval.on_axis [CompactSpace X] [CWComplexSpace X]
    (hr : StripRemoval X n) (I : Index X)
    (h : FiniteAffine (J.map 1) e S) (hx : 0 ∈ S) (hy : ((1, 0), 0) ∈ S)
    (ho : IsOpen U) (hm : MapsTo (J.map 1) (e '' U) (range e))
    (hu : ∀ s ∈ Icc (0 : ℝ) 1, ((s, 0), 0) ∈ U)
    (hf : ∀ s ∈ Icc (0 : ℝ) 1, ∀ z ∈ Icc 0 (tent s), ((s, z), 0) ∉ S \ {0, ((1, 0), 0)})
    (h₁ : I.eval {e 0} ⟨J.map 1, (J.map 1).continuous⟩ = -1)
    (h₂ : I.eval {e ((1, 0), 0)} ⟨J.map 1, (J.map 1).continuous⟩ = 1) :
    ∃ J' : Isotopy X, FiniteAffine (J'.map 1) e (S \ {0, ((1, 0), 0)}) ∧
      MapsTo (J'.map 1) (e '' U) (range e) := by
  obtain ⟨J', ha, hm', hg⟩ := h.normalize I hx hy ho hm hu hf h₁ h₂
  have hh := hr _ _ _ hg
  rw [range_comp, (pairAxes n).surjective.range_eq, image_univ] at hh
  exact Removable.erase (x := 0) (y := ((1, 0), 0)) hh ha hm'

end TopologyByExample.FixedPointIndex.Cancellation
