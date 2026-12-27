/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesAdditiveVelocity

/-!
# Perturbations of finite graph systems

On the incidence set of tuples and parameters solving the horizontal
equations, the differential in each new row relates the velocities
of its two inputs to the perturbation at the first one.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesAdditive

open scoped ContDiff
open Parameters

namespace Schema

variable {A : Set Law} {n k : ℕ} (p : Schema A n k)
  (m : Motion) (q : Variation n) {t : Vec n} {e : Motion}

/-- Joint solutions of the old equations and the new horizontal equations. -/
def incidence : Set (Vec n × Vec n) :=
  {a | a.1 ∈ p.old ∧ ∀ r, p.label r = none →
    a.1 (p.j r) = m.h (a.1 (p.i r)) + q.eval a.2 (a.1 (p.i r))}

theorem mem_incidence (he : ∀ x, e.h x = m.h x + q.eval t x)
    {z : Vec n} (h : p.solves (.move e) z) : (z, t) ∈ p.incidence m q := by
  refine ⟨p.solves_old h, fun r hr ↦ ?_⟩
  simpa [law, hr, Law.test, sub_eq_zero, he] using h r

theorem incidence_old {z v w : Vec n}
    (hv : Tangent (p.incidence m q) (z, t) (v, w)) :
    Tangent p.old z v := by
  let g := ContinuousLinearMap.fst ℝ (Vec n) (Vec n)
  have hh : MapsTo g (p.incidence m q) p.old := fun _ h ↦ h.1
  have hz := hv.map g.contDiff.contDiffAt hh
  rw [g.fderiv] at hz
  exact hz

theorem incidence_new (he : ∀ x, e.h x = m.h x + q.eval t x)
    {z v w : Vec n} (hv : Tangent (p.incidence m q) (z, t) (v, w))
    {r : Fin k} (hr : p.label r = none) :
    v (p.j r) - e.h.slope (z (p.i r)) * v (p.i r) = q.eval w (z (p.i r)) := by
  let i := p.i r
  let j := p.j r
  have ha : ContDiff ℝ ω ((input j : Vec n × Vec n → ℝ) - e.h ∘ input i - q.drift t i) :=
    ((input j).contDiff.sub (e.analytic.comp (input i).contDiff)).sub (q.smooth_drift t i)
  have hd := ((input j).hasFDerivAt.sub
    ((e.h.differential (input i (z, t))).comp_hasFDerivAt (z, t)
      (input i).hasFDerivAt)).sub (q.differential z t i)
  have hz : ∀ a ∈ p.incidence m q,
      ((input j : Vec n × Vec n → ℝ) - e.h ∘ input i - q.drift t i) a = 0 := by
    intro a h
    change a.1 (p.j r) - e.h (a.1 (p.i r)) - q.drift t (p.i r) a = 0
    rw [h.2 r hr, he, q.drift_eq]
    ring
  have ht := hv.kill ha.contDiffAt hd hz
  rw [sub_apply, q.velocity_apply] at ht
  exact sub_eq_zero.mp ht

end Schema

end TopologyByExample.JonesAdditive
