/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Frechet.Tube
public import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import TopologyByExample.Theorems.Banach.Frechet.Tolerance
import TopologyByExample.Theorems.Banach.AndersonKadec
import TopologyByExample.Theorems.Banach.Lifting

/-!
# Dense linear maps are near-homeomorphisms

For infinite-dimensional separable Banach spaces the two projections
of a suitably narrow tube are near-homeomorphisms. Compose an inverse
approximation of the first projection with an approximation of the
second to approximate the original map.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.Banach

/-- Control the error as measured after any continuous map. -/
theorem IsNearHomeomorphism.exists_approximation {X Y Z : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [PseudoMetricSpace Z]
    {f : X → Y} (h : IsNearHomeomorphism f) {g : Y → Z} (hg : Continuous g)
    {r : Z → ℝ} (hr : Continuous r) (hp : ∀ y, 0 < r y) :
    ∃ e : X ≃ₜ Y, ∀ x, dist (g (f x)) (g (e x)) < r (g (f x)) :=
  h {p | dist (g p.1) (g p.2) < r (g p.1)}
    (isOpen_lt ((hg.comp continuous_fst).dist (hg.comp continuous_snd))
      ((hr.comp hg).comp continuous_fst)) fun y ↦ by
    change dist (g y) (g y) < r (g y)
    simpa using hp (g y)

open Frechet

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

theorem isNearHomeomorphism_of_denseRange_of_homeomorph
    (e : E ≃ₜ Lines) (f : F ≃ₜ Lines) {T : E →L[ℝ] F} (hd : DenseRange T) :
    IsNearHomeomorphism T := by
  intro U ho hu
  obtain ⟨r, hr, hp, hl, hc⟩ := exists_tolerance ho hu
  have hm (y : F) : id y ∈ closure (T '' univ) := by rw [image_univ]; exact hd y
  obtain ⟨s, hs, ha⟩ := exists_approximate_lift isOpen_univ (convex_univ : Convex ℝ _)
    T continuous_id hm hr hp
  have h₁ : IsNearHomeomorphism (fun p : tube T r ↦ p.val.1) :=
    near_of_radial e f Prod.fst (translate T.continuous) (fun _ ↦ rfl) (radial_fst T hr hp hl)
  have h₂ : IsNearHomeomorphism (fun p : tube T r ↦ p.val.2) :=
    near_of_radial f e Prod.snd ((translate hs).trans (Homeomorph.prodComm _ _))
      (fun _ ↦ rfl) (radial_snd T hr hs fun y ↦ (ha y).2)
  obtain ⟨a, ha'⟩ := h₁.exists_approximation T.continuous hr hp
  obtain ⟨b, hb⟩ := h₂.exists_approximation continuous_id hr hp
  refine ⟨a.symm.trans b, fun x ↦ ?_⟩
  have h := mem_of_three_steps hl hc (show dist (T (a.symm x).val.1) (a.symm x).val.2 <
    r (a.symm x).val.2 from (a.symm x).property) (ha' (a.symm x)) (hb (a.symm x))
  rw [a.apply_symm_apply] at h
  exact h

/-- Every continuous linear map with dense range between two separable
infinite-dimensional real Banach spaces is a near-homeomorphism. -/
theorem isNearHomeomorphism_of_denseRange [SeparableSpace E] [CompleteSpace E]
    [SeparableSpace F] [CompleteSpace F] (hi : ¬ FiniteDimensional ℝ E)
    (hj : ¬ FiniteDimensional ℝ F) {T : E →L[ℝ] F} (hd : DenseRange T) :
    IsNearHomeomorphism T := by
  obtain ⟨e⟩ := homeomorph_realPower hi
  obtain ⟨f⟩ := homeomorph_realPower hj
  exact isNearHomeomorphism_of_denseRange_of_homeomorph e f hd

end TopologyByExample.Banach
