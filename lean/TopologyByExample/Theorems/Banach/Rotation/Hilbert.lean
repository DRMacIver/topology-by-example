/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rotation.Representative
public import TopologyByExample.Theorems.Banach.Rotation.Approximate
public import TopologyByExample.Theorems.Banach.Oscillation.Orbit

/-!
# The weak-ball extension theorem for Hilbert spheres

Strong operator neighborhoods involve finitely many vectors. Rotations
fixing their span therefore suffice for uniform approximation by weakly
continuous functions on the ball.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Rotation

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
open scoped Oscillation.Strong

/-- A rotation of the unit sphere. -/
def rotate (g : E ≃ₗᵢ[ℝ] E) (v : Sphere E) : Sphere E :=
  ⟨g v.val, (g.norm_map _).trans v.property⟩

/-- Bounded continuous functions with uniformly small variation under
all rotations in a neighborhood of the identity. -/
def SphereRUC (f : Sphere E → ℝ) : Prop :=
  Continuous f ∧ (∃ C : ℝ, ∀ v, |f v| ≤ C) ∧ ∀ ε : ℝ, 0 < ε →
    ∃ U : Set (E ≃ₗᵢ[ℝ] E), IsOpen U ∧ 1 ∈ U ∧
      ∀ g ∈ U, ∀ v, |f (rotate g v) - f v| < ε

theorem sphereRUC_norm_add (x : E) (b : ℝ) :
    SphereRUC (fun v : Sphere E ↦ ‖x + b • v.val‖) := by
  refine ⟨(continuous_const.add (continuous_const.smul continuous_subtypeVal)).norm,
    ⟨‖x‖ + ‖b‖, fun v ↦ ?_⟩, fun ε hε ↦ ?_⟩
  · rw [abs_of_nonneg (norm_nonneg _)]
    exact (norm_add_le _ _).trans (by rw [norm_smul, v.property, mul_one])
  refine ⟨{g | ‖x - g x‖ < ε}, isOpen_lt
    (continuous_const.sub (Oscillation.Strong.continuous_eval x)).norm continuous_const,
    ?_, fun g hg v ↦ ?_⟩
  · change ‖x - x‖ < ε
    rwa [sub_self, norm_zero]
  change |‖x + b • g v.val‖ - ‖x + b • v.val‖| < ε
  rw [← g.norm_map (x + b • v.val), map_add, map_smul]
  exact (abs_norm_sub_norm_le _ _).trans_lt (by rw [add_sub_add_right_eq_sub]; exact hg)

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]

/-- Hilbert sphere extension, for real spaces of arbitrary dimension. -/
theorem SphereRUC.extendsWeakly {f : Sphere H → ℝ} (hf : SphereRUC f) : ExtendsWeakly f := by
  by_cases hi : FiniteDimensional ℝ H
  · exact extendsWeakly_finite hf.1
  obtain ⟨hc, ⟨C, hb⟩, hu⟩ := hf
  apply extendsWeakly_of_approximation hi hb
  intro ε hε
  obtain ⟨U, ho, h₁, he⟩ := hu ε hε
  obtain ⟨F, δ, hd, hs⟩ := Oscillation.small_on_finite (ho.mem_nhds h₁)
  let K := Submodule.span ℝ (F : Set H)
  obtain ⟨s, hcont, hrot⟩ := exists_sphere_representative hi K
  let : TopologicalSpace (Ball H) := weakBallTopology H
  refine ⟨fun x ↦ f (s x), hc.comp hcont, fun v ↦ ?_⟩
  obtain ⟨g, hg, hv⟩ := hrot v
  have hm : g ∈ U := hs g fun x hx ↦ by
    rwa [hg x (Submodule.subset_span hx), dist_self]
  have h := he g hm v
  rw [show rotate g v = s ⟨v.val, v.property.le⟩ from Subtype.ext hv] at h
  rw [dist_comm, Real.dist_eq]
  exact h.le

theorem sphereTransitive_innerProduct (H : Type*) [NormedAddCommGroup H]
    [InnerProductSpace ℝ H] : SphereTransitive H :=
  fun x y hx hy ↦ ⟨(ℝ ∙ (x - y))ᗮ.reflection, Submodule.reflection_sub (hx.trans hy.symm)⟩

end TopologyByExample.Banach.Rotation
