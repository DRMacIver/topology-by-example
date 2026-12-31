/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceAtlas

/-!
# Regular maps into the plane from a smooth surface

Regularity in one chart implies regularity in any compatible chart.
It persists on an open neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

theorem Regular.of_comp {f g : ℂ → ℂ} {x : ℂ} (hg : Regular g (f x))
    (hf : ContinuousAt f x) (h : Regular (g ∘ f) x) : Regular f x := by
  obtain ⟨e, he, rfl, _⟩ := hg.chart
  have hi : Regular e.symm ((e ∘ f) x) := hg.inverse (e.eventually_left_inverse he)
  exact (hi.comp h).congr (EventuallyEq.symm (hf.eventually (e.eventually_left_inverse he)))

namespace Atlas

variable {X : Type*} [TopologicalSpace X]

/-- A regular plane map in some chart of the atlas. -/
def RegularAt (A : Atlas X) (F : X → ℂ) (x : X) : Prop :=
  ∃ e : Chart X, x ∈ A.admits e ∧ Regular (F ∘ e.symm) (e x)

namespace RegularAt

variable {A : Atlas X} {F G : X → ℂ} {e : Chart X} {x : X}

theorem change (h : A.RegularAt F x) (he : x ∈ A.admits e) :
    Regular (F ∘ e.symm) (e x) := by
  obtain ⟨d, hd, hr⟩ := h
  have hf := fits_admitted he hd
  have hg : Regular (F ∘ d.symm) ((d ∘ e.symm) (e x)) := by
    rw [comp_apply, e.left_inv hf.left]
    exact hr
  refine (hg.comp hf.change).congr ?_
  rw [EventuallyEq, e.eventually_nhds _ hf.left]
  filter_upwards [e.eventually_left_inverse hf.left,
    d.eventually_left_inverse hf.right] with y hy hy'
  simp only [comp_apply, hy, hy']

theorem congr (h : A.RegularAt F x) (he : G =ᶠ[𝓝 x] F) : A.RegularAt G x := by
  obtain ⟨e, he', hr⟩ := h
  exact ⟨e, he', hr.congr ((e.tendsto_symm (admits_source he')).eventually he)⟩

theorem eventually (h : A.RegularAt F x) : ∀ᶠ y in 𝓝 x, A.RegularAt F y := by
  obtain ⟨e, he, hr⟩ := h
  filter_upwards [(A.open_admits e).mem_nhds he,
    (e.continuousAt (admits_source he)).eventually hr.eventually] with y hy hy'
  exact ⟨e, hy, hy'⟩

theorem continuousAt (h : A.RegularAt F x) : ContinuousAt F x := by
  obtain ⟨e, he, hr⟩ := h
  have hx := admits_source he
  refine (hr.smooth.continuousAt.comp (e.continuousAt hx)).congr ?_
  filter_upwards [e.eventually_left_inverse hx] with y hy
  exact congrArg F hy

end RegularAt

end Atlas

end TopologyByExample.FixedPointIndex.Surface
