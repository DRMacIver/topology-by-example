/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesAdditiveSchema
public import Mathlib.Analysis.Calculus.Deriv.Comp

/-!
# Derivatives of the graph equations

For an old motion the vertical scale is precisely the horizontal
derivative. Hence every tangent vector solves the homogeneous
system on the corresponding coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesAdditive

open scoped ContDiff

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {S : Set E} {p v : E}

theorem Tangent.kill (h : Tangent S p v)
    {f : E → ℝ} {d : E →L[ℝ] ℝ} (ha : ContDiffAt ℝ ω f p)
    (hd : HasFDerivAt f d p) (hz : ∀ q ∈ S, f q = 0) :
    d v = 0 := hd.fderiv ▸ h f ha hz

theorem Law.linearize (a : Law) {x y z : E → ℝ}
    (hx : ContDiffAt ℝ ω x p) (hy : ContDiffAt ℝ ω y p) (hz : ContDiffAt ℝ ω z p)
    (hv : Tangent S p v) (he : ∀ q ∈ S, a.test (x q) (y q) (z q) = 0) :
    a.linear (x p) (fderiv ℝ x p v) (fderiv ℝ y p v) (fderiv ℝ z p v) = 0 := by
  have h₁ := (hx.differentiableAt (by simp)).hasFDerivAt
  have h₂ := (hy.differentiableAt (by simp)).hasFDerivAt
  have h₃ := (hz.differentiableAt (by simp)).hasFDerivAt
  cases a with
  | add => exact hv.kill ((hx.add hy).sub hz) ((h₁.add h₂).sub h₃) he
  | pin r =>
    have h := hv.kill (hx.sub contDiffAt_const) (h₁.sub (hasFDerivAt_const r.1 p)) he
    simpa [linear] using h
  | move m =>
    exact hv.kill (hy.sub (m.analytic.contDiffAt.comp p hx))
      (h₂.sub ((m.h.differential (x p)).comp_hasFDerivAt p h₁)) he

namespace Schema

variable {A : Set Law} {n k : ℕ} (p : Schema A n k)

theorem homogeneous {z v : Vec n} (hv : Tangent p.old z v) {r : Fin k} {a : A}
    (ha : p.label r = some a) :
    a.val.linear (z (p.i r)) (v (p.i r)) (v (p.j r)) (v (p.l r)) = 0 := by
  have h := a.val.linearize (contDiffAt_apply ℝ _ (p.i r) z)
    (contDiffAt_apply ℝ _ (p.j r) z) (contDiffAt_apply ℝ _ (p.l r) z)
    hv (fun _ hy ↦ hy r a ha)
  simp only [(hasFDerivAt_apply (𝕜 := ℝ) _ z).fderiv] at h
  exact h

/-- Adding a multiple of a tangent vector preserves all old height equations. -/
theorem shifted {z v : Vec n} {f : ℝ → ℝ} (hf : Models A f) (hz : z ∈ p.old)
    (hv : Tangent p.old z v) {r : Fin k} {a : A} (ha : p.label r = some a)
    (m : Law) (c : ℝ) :
    p.residual m z (fun i ↦ f (z i) + c * v i) r = 0 := by
  have he : p.law m r = a := by simp [law, ha]
  rw [residual, he, Law.residual_shift, hf _ a.property _ _ _ (hz r a ha),
    p.homogeneous hv ha, mul_zero, add_zero]

end Schema

end TopologyByExample.JonesAdditive
