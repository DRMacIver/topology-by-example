/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpFortCuts
import TopologyByExample.Theorems.CozeroComplements

/-!
# Countable detection on the one-point compactification

Use two discrete copies of the countable ordinals, called markers and
tags. Countably many cozero conditions can be combined into one. Apply
this twice. On the domain it lets us prescribe a countable support.
On the function space it lets us detect whether at least one marker
in an initial segment differs from the value at infinity.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set OnePoint

namespace TopologyByExample.OpenProblems.Resolved.CpFort

/-- Two copies of the countable ordinals, with the discrete topology. -/
public abbrev D := WithDiscreteTopology (OmegaOne × Bool)

/-- The one-point compactification of the discrete sum. -/
public abbrev X := OnePoint D

/-- The marker at i when b is false, or the tag at i when b is true. -/
@[expose] public def point (i : OmegaOne) (b : Bool) : X :=
  ((WithTopology.equiv (OmegaOne × Bool) ⊥).symm (i, b) : D)

private theorem point_eq (i j : OmegaOne) (b c : Bool) :
    point i b = point j c ↔ i = j ∧ b = c := by
  simp [point]

private theorem isolated (i : OmegaOne) (b : Bool) : IsOpen ({point i b} : Set X) := by
  simpa only [image_singleton, point] using OnePoint.isOpen_image_coe.mpr
    (isOpen_discrete ({(WithTopology.equiv (OmegaOne × Bool) ⊥).symm (i, b)} : Set D))

private theorem cozero {Z : Type} [TopologicalSpace Z] {U : Set Z} (h : IsCozero U) :
    ∃ f : Z → ℝ, Continuous f ∧ ∀ z, f z ≠ 0 ↔ z ∈ U := by
  obtain ⟨f, hf, he⟩ := h
  refine ⟨f, hf, fun z ↦ ?_⟩
  change z ∈ (f ⁻¹' {0})ᶜ ↔ _
  rw [he, compl_compl]

/-- A function with precisely one active marker and all earlier tags active. -/
public theorem signal (β : OmegaOne) :
    ∃ f : CpSpace X, f.val ∞ = 0 ∧
      (∀ i, f.val (point i false) ≠ 0 ↔ i = β) ∧
      ∀ i, f.val (point i true) ≠ 0 ↔ i < β := by
  classical
  let U := insert (point β false) ((fun i ↦ point i true) '' Iio β)
  have hc : U.Countable := ((OmegaOne.countable_Iio β).image _).insert _
  have hi (x : X) (hx : x ∈ U) : IsOpen ({x} : Set X) := by
    rcases hx with rfl | ⟨i, _, rfl⟩
    · exact isolated _ _
    · exact isolated _ _
  have hu : IsCozero U := by
    have hcl (x : X) (hx : x ∈ U) : IsClopen ({x} : Set X) :=
      ⟨isClosed_singleton, hi x hx⟩
    simpa using isCozero_sUnion (hc.image fun x ↦ ({x} : Set X)) (by
      rintro _ ⟨x, hx, rfl⟩
      refine ⟨({x} : Set X).indicator (fun _ ↦ 1),
        (hcl x hx).continuous_indicator continuous_const, ?_⟩
      ext z
      by_cases h : z = x <;> simp [h])
  obtain ⟨f, hf, he⟩ := cozero hu
  refine ⟨⟨f, hf⟩, ?_, fun i ↦ (he _).trans ?_, fun i ↦ (he _).trans ?_⟩
  · by_contra h
    have hn (i : OmegaOne) (b : Bool) : point i b ≠ ∞ := OnePoint.coe_ne_infty _
    rcases (he ∞).mp h with h | ⟨i, _, hi⟩
    · exact hn _ _ h.symm
    · exact hn _ _ hi
  · simp [U, point_eq]
  · simp [U, point_eq]

/-- For each ordinal i, detect a nonconstant marker at or before i. -/
public theorem detector (i : OmegaOne) :
    ∃ p : CpSpace X → ℝ, Continuous p ∧
      ∀ f : CpSpace X, p f ≠ 0 ↔ ∃ j ≤ i, f.val (point j false) ≠ f.val ∞ := by
  let U (j : OmegaOne) := {f : CpSpace X | f.val (point j false) ≠ f.val ∞}
  have ev (x : X) : Continuous (fun f : CpSpace X ↦ f.val x) :=
    (continuous_apply x).comp continuous_subtypeVal
  have hU (j : OmegaOne) : IsCozero (U j) := by
    refine ⟨_, (ev (point j false)).sub (ev ∞), ?_⟩
    ext f
    simp [U, sub_eq_zero]
  obtain ⟨p, hp, he⟩ := cozero (isCozero_sUnion ((OmegaOne.countable_Iic i).image U)
    (by rintro _ ⟨j, _, rfl⟩; exact hU j))
  refine ⟨p, hp, fun f ↦ (he f).trans ?_⟩
  simp [U]

end TopologyByExample.OpenProblems.Resolved.CpFort
