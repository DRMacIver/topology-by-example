/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Oscillation.LeftCompletion

/-!
# Distortion on an orbit of a linear isometry group

An observable is a bounded left uniformly continuous function, written on
the left completion. Factoring through a given orbit on the original group
amounts to constancy on cosets of the stabilizer. See Kechris, Pestov and
Todorcevic, *Fraïssé limits, Ramsey theory, and topological dynamics of
automorphism groups*, §11(E).

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Oscillation

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Bounded and uniformly continuous in the finite-vector uniformity,
with restriction to the group factoring through evaluation at `x`. -/
def OrbitObservable (x : E) (f : (E →ₗᵢ[ℝ] E) → ℝ) : Prop :=
  (∃ M : ℝ, ∀ T, InLeftCompletion T → |f T| ≤ M) ∧
  (∀ ε : ℝ, 0 < ε → ∃ F : Finset E, ∃ δ : ℝ, 0 < δ ∧
    ∀ T U, InLeftCompletion T → InLeftCompletion U →
      (∀ y ∈ F, dist (T y) (U y) < δ) → |f T - f U| < ε) ∧
  ∀ g h : E ≃ₗᵢ[ℝ] E, g x = h x → f g.toLinearIsometry = f h.toLinearIsometry

/-- A fixed positive oscillation persists on every nonempty right ideal
of the left completion for one observable on the orbit. -/
def OrbitDistortion (x : E) : Prop :=
  ∃ f, OrbitObservable x f ∧ ∃ ε : ℝ, 0 < ε ∧
    ∀ J, RightIdeal J → ∃ T ∈ J, ∃ U ∈ J, ε ≤ |f T - f U|

/-- It suffices to test principal right ideals. -/
theorem orbitDistortion_iff (x : E) :
    OrbitDistortion x ↔ ∃ f, OrbitObservable x f ∧ ∃ ε : ℝ, 0 < ε ∧
      ∀ T, InLeftCompletion T → ∃ A B, InLeftCompletion A ∧ InLeftCompletion B ∧
        ε ≤ |f (T.comp A) - f (T.comp B)| := by
  constructor
  · rintro ⟨f, hf, ε, hε, h⟩
    refine ⟨f, hf, ε, hε, fun T hT ↦ ?_⟩
    obtain ⟨_, ⟨A, ha, rfl⟩, _, ⟨B, hb, rfl⟩, hgap⟩ := h _ hT.rightIdeal
    exact ⟨A, B, ha, hb, hgap⟩
  rintro ⟨f, hf, ε, hε, h⟩
  refine ⟨f, hf, ε, hε, fun J hJ ↦ ?_⟩
  obtain ⟨T, hT, hs⟩ := hJ.contains_multiples
  obtain ⟨A, B, ha, hb, hgap⟩ := h _ hT
  exact ⟨_, hs ⟨A, ha, rfl⟩, _, hs ⟨B, hb, rfl⟩, hgap⟩

/-- A coloring that separates two points from every transformed orbit
witnesses distortion. -/
theorem orbitDistortion_of_coloring {x : E} {f : E → ℝ} (hf : UniformContinuous f)
    (hb : ∃ M : ℝ, ∀ y, ‖y‖ = ‖x‖ → |f y| ≤ M) {ε : ℝ} (hε : 0 < ε)
    (h : ∀ T, InLeftCompletion T → ∃ g k : E ≃ₗᵢ[ℝ] E, ε ≤ |f (T (g x)) - f (T (k x))|) :
    OrbitDistortion x := by
  classical
  obtain ⟨M, hM⟩ := hb
  refine (orbitDistortion_iff x).mpr ⟨fun T ↦ f (T x), ⟨⟨M, fun T _ ↦ hM _ (T.norm_map x)⟩,
    ?_, fun g k he ↦ congrArg f he⟩, ε, hε, fun T hT ↦ ?_⟩
  · intro η hη
    obtain ⟨δ, hδ, hd⟩ := Metric.uniformContinuous_iff.mp hf η hη
    refine ⟨{x}, δ, hδ, fun T U _ _ htu ↦ ?_⟩
    rw [← Real.dist_eq]
    exact hd (htu _ (Finset.mem_singleton_self _))
  obtain ⟨g, k, he⟩ := h T hT
  exact ⟨_, _, inLeftCompletion_equiv g, inLeftCompletion_equiv k, he⟩

end TopologyByExample.Banach.Oscillation
