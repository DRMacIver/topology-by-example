/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointIsotopy
public import TopologyByExample.Theorems.FixedPointChart

/-!
# Extending coordinate isotopies over the ambient space

Extend a parameterised family of homeomorphisms fixing the complement of a
coordinate ball. Pasting the forward and inverse maps separately preserves
joint continuity in all parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {X Z E : Type} [TopologicalSpace X] [T2Space X] [NormalSpace X]
  [TopologicalSpace Z] [NormedAddCommGroup E] [TietzeExtension.{0, 0} E] [ProperSpace E]
  {e : E → X}

private theorem extend_chart_maps (he : IsOpenEmbedding e) (f : Z → E → E)
    (hf : Continuous fun p : Z × E ↦ f p.1 p.2)
    (hs : ∀ z x, x ∉ ball 0 1 → f z x = x) :
    ∃ p : C(Z × X, X), (∀ z x, p (z, e x) = e (f z x)) ∧
      ∀ z x, x ∉ e '' ball 0 1 → p (z, x) = x := by
  have hb (z : Z) (x : E) (hx : ‖x‖ = 1) : e (f z x) = e x :=
    congrArg e (hs z x (fun h ↦ (mem_ball_zero_iff.mp h).ne hx))
  obtain ⟨p, h, h'⟩ := paste he (⟨Prod.snd, continuous_snd⟩ : C(Z × X, X))
    ⟨fun v ↦ e (f v.1 v.2), he.continuous.comp hf⟩ hb
  refine ⟨p, fun z x ↦ ?_, h'⟩
  by_cases hx : x ∈ ball (0 : E) 1
  · exact h z x (mem_ball_zero_iff.mp hx).le
  · rw [hs z x hx]
    exact h' z (e x) (fun h ↦ hx (he.injective.mem_set_image.mp h))

/-- Extend a continuous family of homeomorphisms fixing the complement of the open
unit ball, preserving joint continuity of both evaluations. -/
theorem extend_chart_family (he : IsOpenEmbedding e) (f : Z → E ≃ₜ E)
    (hf : Continuous fun p : Z × E ↦ f p.1 p.2)
    (hg : Continuous fun p : Z × E ↦ (f p.1).symm p.2)
    (hs : ∀ z x, x ∉ ball 0 1 → f z x = x) :
    ∃ H : Z → X ≃ₜ X, (Continuous fun p : Z × X ↦ H p.1 p.2) ∧
      (Continuous fun p : Z × X ↦ (H p.1).symm p.2) ∧
      (∀ z x, H z (e x) = e (f z x)) ∧ ∀ z x, x ∉ e '' ball 0 1 → H z x = x := by
  obtain ⟨p, hp, hp'⟩ := extend_chart_maps he (fun z ↦ f z) hf hs
  obtain ⟨q, hq, hq'⟩ := extend_chart_maps he (fun z ↦ (f z).symm) hg
    (fun z x hx ↦ (f z).symm_apply_eq.mpr (hs z x hx).symm)
  have h (z : Z) (x : X) : q (z, p (z, x)) = x ∧ p (z, q (z, x)) = x := by
    by_cases hx : x ∈ e '' ball 0 1
    · obtain ⟨y, -, rfl⟩ := hx
      rw [hp, hq, hq, hp, (f z).symm_apply_apply, (f z).apply_symm_apply]
      exact ⟨rfl, rfl⟩
    · rw [hp' z x hx, hq' z x hx, hp' z x hx]
      exact ⟨rfl, rfl⟩
  let H (z : Z) : X ≃ₜ X :=
    { toFun := fun x ↦ p (z, x)
      invFun := fun x ↦ q (z, x)
      left_inv := fun x ↦ (h z x).1
      right_inv := fun x ↦ (h z x).2
      continuous_toFun := p.continuous.comp (continuous_const.prodMk continuous_id)
      continuous_invFun := q.continuous.comp (continuous_const.prodMk continuous_id) }
  exact ⟨H, p.continuous, q.continuous, hp, hp'⟩

/-- Extend a homeomorphism supported in the coordinate ball. -/
theorem extend_chart_homeomorph (he : IsOpenEmbedding e) (f : E ≃ₜ E)
    (hs : ∀ x, x ∉ ball 0 1 → f x = x) :
    ∃ F : X ≃ₜ X, (∀ x, F (e x) = e (f x)) ∧ ∀ x, x ∉ e '' ball 0 1 → F x = x := by
  obtain ⟨H, -, -, hH, hH'⟩ := extend_chart_family he (fun _ : Unit ↦ f)
    (f.continuous.comp continuous_snd) (f.symm.continuous.comp continuous_snd) (fun _ ↦ hs)
  exact ⟨H (), hH (), hH' ()⟩

/-- Extend an isotopy supported in the coordinate ball. -/
theorem extend_chart_isotopy (he : IsOpenEmbedding e) (f : Isotopy E)
    (hs : ∀ t x, x ∉ ball 0 1 → f.map t x = x) :
    ∃ F : Isotopy X, (∀ t x, F.map t (e x) = e (f.map t x)) ∧
      ∀ t x, x ∉ e '' ball 0 1 → F.map t x = x := by
  obtain ⟨H, hc, hc', hH, hH'⟩ := extend_chart_family he f.map f.continuous f.continuous_symm hs
  refine ⟨⟨H, fun x ↦ ?_, hc, hc'⟩, hH, hH'⟩
  by_cases hx : x ∈ e '' ball 0 1
  · obtain ⟨y, -, rfl⟩ := hx
    rw [hH, f.start]
  · exact hH' _ x hx

end TopologyByExample.FixedPointIndex
