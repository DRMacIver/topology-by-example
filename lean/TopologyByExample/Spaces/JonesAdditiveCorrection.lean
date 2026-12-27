/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesAdditiveIncidence

/-!
# Correcting residuals by analytic tangents

At a regular parameter tuple every old height function can be
adjusted on a finite list to solve the additional equations of the
chosen schema. At repeated inputs the same residual is corrected.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesAdditive

namespace Schema

variable {A : Set Law} {n k : ℕ} (p : Schema A n k)
  {m e : Motion} {q : Variation n} {t : Vec n} {f : ℝ → ℝ}

/-- All parameter directions lift along the incidence set over this parameter. -/
def Regular (m : Motion) (q : Variation n) (t : Vec n) : Prop :=
  ∀ z, (z, t) ∈ p.incidence m q → ∀ w, ∃ v, Tangent (p.incidence m q) (z, t) (v, w)

private theorem new_row (he : ∀ x, e.h x = m.h x + q.eval t x)
    {z v w : Vec n} (hz : p.solves (.move e) z)
    (hv : Tangent (p.incidence m q) (z, t) (v, w))
    (hw : ∀ i, q.eval w (z i) = e.h.slope (z i) * f (z i) + e.b (z i) - f (e.h (z i)))
    {r : Fin k} (hr : p.label r = none) :
    p.residual (.move e) z (fun i ↦ f (z i) + 1 * v i) r = 0 := by
  have hl : p.law (.move e) r = .move e := by simp [law, hr]
  have hy : z (p.j r) = e.h (z (p.i r)) := by
    simpa [hl, Law.test, sub_eq_zero] using hz r
  have hd := p.incidence_new m q he hv hr
  rw [residual, hl, Law.residual_shift, Law.linear, hd, hw, Law.residual, Law.linear,
    Law.offset, hy]
  ring

/-- Regularity excludes every linear obstruction on a bounded tuple. -/
theorem exclude {N : ℝ} {P : Set ℝ} (hf : Models A f) (hfit : q.Fits P N)
    (hreg : p.Regular m q t) (he : ∀ x, e.h x = m.h x + q.eval t x)
    (hp : ∀ x ∈ P, f (e.h x) = e.h.slope x * f x + e.b x)
    {z : Vec n} (hz : ∀ i, z i ≤ N) (a : Vec k) : ¬p.obstruction (.move e) z a := by
  intro ho
  obtain ⟨w, hw⟩ := hfit z hz
    (fun x ↦ e.h.slope x * f x + e.b x - f (e.h x)) (fun x hx ↦ sub_eq_zero.mpr (hp x hx).symm)
  obtain ⟨v, hv⟩ := hreg _ (p.mem_incidence _ _ he ho.1) w
  apply p.contradiction ho (fun i ↦ f (z i) + 1 * v i)
  intro r
  cases hr : p.label r with
  | none => exact p.new_row he ho.1 hv hw hr
  | some u => exact p.shifted hf (p.solves_old ho.1) (p.incidence_old m q hv) hr _ _

end Schema

end TopologyByExample.JonesAdditive
