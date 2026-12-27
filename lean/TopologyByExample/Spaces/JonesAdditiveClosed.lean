/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesAdditiveSteps
public import TopologyByExample.Spaces.JonesAdditiveSchema

/-!
# Finite certificates survive convergence

A fixed schema gives a closed obstruction relation on the motion,
the tuple of coordinates and the tuple of coefficients. The horizontal
test and the residual at each choice of heights pass to the limit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesAdditive

namespace Schema

variable {A : Set Law} {n k : ℕ} (p : Schema A n k)
  {m : Motion} {e : ℕ → Motion} {r : ℕ → ℝ} {z : ℕ → Vec n} {y : Vec n}

private theorem test_limit (h : ∀ s, Step (r s) m (e s)) (hr : Tendsto r atTop (𝓝 0))
    (hz : Tendsto z atTop (𝓝 y)) (l : Fin k) :
    Tendsto (fun s ↦ (p.law (.move (e s)) l).test (z s (p.i l)) (z s (p.j l)) (z s (p.l l)))
      atTop (𝓝 ((p.law (.move m) l).test (y (p.i l)) (y (p.j l)) (y (p.l l)))) := by
  have hi := tendsto_pi_nhds.mp hz (p.i l)
  have hj := tendsto_pi_nhds.mp hz (p.j l)
  have hl := tendsto_pi_nhds.mp hz (p.l l)
  unfold law
  cases p.label l with
  | none => exact hj.sub (Step.axis_limit h hr hi)
  | some a =>
    cases a with
    | mk b hb =>
      cases b with
      | add => exact (hi.add hj).sub hl
      | pin _ => exact hi.sub tendsto_const_nhds
      | move u => exact hj.sub ((u.h.continuous.tendsto _).comp hi)

private theorem residual_limit (h : ∀ s, Step (r s) m (e s)) (hr : Tendsto r atTop (𝓝 0))
    (hz : Tendsto z atTop (𝓝 y)) (v : Vec n) (l : Fin k) :
    Tendsto (fun s ↦ p.residual (.move (e s)) (z s) v l)
      atTop (𝓝 (p.residual (.move m) y v l)) := by
  have hi := tendsto_pi_nhds.mp hz (p.i l)
  unfold residual law
  cases p.label l with
  | none =>
    exact (tendsto_const_nhds.sub ((Step.slope_limit h hr hi).mul tendsto_const_nhds)).sub
      (Step.bias_limit h hr hi)
  | some a =>
    cases a with
    | mk b hb =>
      cases b with
      | add | pin _ => exact tendsto_const_nhds
      | move u =>
        have hs := (u.h.continuous_slope.tendsto _).comp hi
        exact (tendsto_const_nhds.sub (hs.mul tendsto_const_nhds)).sub
          ((u.continuous.tendsto _).comp hi)

theorem obstruction_limit (h : ∀ s, Step (r s) m (e s)) (hr : Tendsto r atTop (𝓝 0))
    (hz : Tendsto z atTop (𝓝 y)) {a : ℕ → Vec k} {b : Vec k} (ha : Tendsto a atTop (𝓝 b))
    (ho : ∀ s, p.obstruction (.move (e s)) (z s) (a s)) :
    p.obstruction (.move m) y b := by
  constructor
  · intro l
    refine tendsto_nhds_unique (p.test_limit h hr hz l) ?_
    exact tendsto_const_nhds.congr fun s ↦ ((ho s).1 l).symm
  intro v
  have ht : Tendsto (fun s ↦ ∑ l, a s l * p.residual (.move (e s)) (z s) v l)
      atTop (𝓝 (∑ l, b l * p.residual (.move m) y v l)) :=
    tendsto_finsetSum _ fun l _ ↦ (tendsto_pi_nhds.mp ha l).mul (p.residual_limit h hr hz v l)
  exact tendsto_nhds_unique ht (tendsto_const_nhds.congr fun s ↦ ((ho s).2 v).symm)

end Schema

end TopologyByExample.JonesAdditive
